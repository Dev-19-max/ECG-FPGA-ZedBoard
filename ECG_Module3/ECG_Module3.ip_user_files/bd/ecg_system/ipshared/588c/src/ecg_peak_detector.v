`timescale 1ns/1ps
module ecg_peak_detector(
    input wire aclk, aresetn,
    input wire [31:0] s_axis_tdata,
    input wire s_axis_tvalid,
    output wire s_axis_tready,
    input wire s_axis_tlast,
    output reg [31:0] m_axis_tdata,
    output reg m_axis_r_peak,
    output reg [31:0] m_axis_beat_count,
    output reg [31:0] m_axis_thr1,
    output reg [31:0] m_axis_qrs_width,
    output reg m_axis_tvalid,
    input wire m_axis_tready,
    output reg m_axis_tlast
);
    localparam LEARN=2'd0, SEARCH=2'd1, REFRACTORY=2'd2;
    reg [1:0] state;
    reg [31:0] learn_count, learn_max, spki, npki;
    reg [31:0] prev1, prev2, width_run, elapsed, rr_avg, beats;
    reg [31:0] candidate, candidate_width;
    reg have_beat;
    wire advance = !m_axis_tvalid || m_axis_tready;
    assign s_axis_tready = advance;
    wire signed [33:0] threshold_delta = $signed({1'b0,spki}) - $signed({1'b0,npki});
    wire signed [33:0] threshold_wide = $signed({1'b0,npki}) + (threshold_delta >>> 2);
    wire [31:0] threshold = threshold_wide[31:0];
    wire peak = prev1 > prev2 && prev1 >= s_axis_tdata;
    wire [31:0] next_elapsed = elapsed < 65535 ? elapsed+1 : elapsed;
    wire [31:0] timeout = rr_avg + (rr_avg >> 1) + (rr_avg >> 3) + (rr_avg >> 5);
    function [31:0] update8;
        input [31:0] oldval, sampleval;
        reg signed [33:0] delta, resultval;
        begin
            delta = $signed({1'b0,sampleval}) - $signed({1'b0,oldval});
            resultval = $signed({1'b0,oldval}) + (delta >>> 3);
            update8 = resultval[31:0];
        end
    endfunction
    always @(posedge aclk) begin
        if (!aresetn) begin
            state<=LEARN; learn_count<=0; learn_max<=0; spki<=0; npki<=0;
            prev1<=0; prev2<=0; width_run<=0; elapsed<=0; rr_avg<=288;
            beats<=0; candidate<=0; candidate_width<=0; have_beat<=0;
            m_axis_tdata<=0; m_axis_r_peak<=0; m_axis_beat_count<=0;
            m_axis_thr1<=0; m_axis_qrs_width<=0; m_axis_tvalid<=0; m_axis_tlast<=0;
        end else if (advance) begin
            m_axis_tvalid <= s_axis_tvalid;
            m_axis_tlast <= s_axis_tlast;
            if (s_axis_tvalid) begin
                m_axis_tdata<=s_axis_tdata; m_axis_r_peak<=0;
                m_axis_thr1<=threshold; m_axis_qrs_width<=0;
                m_axis_beat_count<=beats;
                prev2<=prev1; prev1<=s_axis_tdata;
                if (s_axis_tdata > threshold)
                    width_run <= width_run < 65535 ? width_run+1 : width_run;
                else width_run<=0;
                if (state == LEARN) begin
                    if (s_axis_tdata > learn_max) learn_max<=s_axis_tdata;
                    if (learn_count == 719) begin
                        spki <= (s_axis_tdata > learn_max ? s_axis_tdata : learn_max) >> 1;
                        npki <= (s_axis_tdata > learn_max ? s_axis_tdata : learn_max) >> 3;
                        state<=SEARCH; elapsed<=73;
                    end else learn_count<=learn_count+1;
                end else begin
                    elapsed<=next_elapsed;
                    if (state == REFRACTORY && next_elapsed > 72) state<=SEARCH;
                    if (state == SEARCH && peak && next_elapsed > 72 && prev1 > threshold) begin
                        spki<=update8(spki,prev1);
                        if (have_beat) rr_avg<=rr_avg - (rr_avg >> 3) + (next_elapsed >> 3);
                        have_beat<=1; elapsed<=0; state<=REFRACTORY;
                        beats<=beats+1; m_axis_beat_count<=beats+1;
                        m_axis_r_peak<=1; m_axis_qrs_width<=width_run;
                        candidate<=0; candidate_width<=0;
                    end else begin
                        if (peak) begin
                            npki<=update8(npki,prev1);
                            if (state == SEARCH && next_elapsed > 72 &&
                                prev1 > (threshold >> 1) && prev1 > candidate) begin
                                candidate<=prev1; candidate_width<=width_run;
                            end
                        end
                        if (state == SEARCH && next_elapsed > timeout && candidate != 0) begin
                            spki<=update8(spki,candidate);
                            if (have_beat) rr_avg<=rr_avg - (rr_avg >> 3) + (next_elapsed >> 3);
                            have_beat<=1; elapsed<=0; state<=REFRACTORY;
                            beats<=beats+1; m_axis_beat_count<=beats+1;
                            m_axis_r_peak<=1; m_axis_qrs_width<=candidate_width;
                            candidate<=0; candidate_width<=0;
                        end
                    end
                end
            end
        end
    end
endmodule
