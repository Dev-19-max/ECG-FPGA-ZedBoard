`timescale 1ns/1ps
module ecg_classifier #(
    parameter [31:0] PVC_WIDTH = 32'd16
)(
    input wire aclk, aresetn,
    input wire [31:0] s_axis_tdata,
    input wire s_axis_r_peak,
    input wire [31:0] s_axis_qrs_width,
    input wire s_axis_tvalid,
    output wire s_axis_tready,
    input wire s_axis_tlast,
    output reg [31:0] m_axis_tdata,
    output reg m_axis_tvalid,
    input wire m_axis_tready,
    output reg m_axis_tlast
);
    reg [31:0] rr_count, rr_hist [0:7];
    reg [34:0] rr_sum;
    reg have_beat;
    reg [1:0] class_r, pending_class;
    reg [8:0] bpm_r;
    reg busy;
    reg [3:0] steps;
    reg [14:0] dividend, quotient;
    reg [32:0] remainder_r;
    reg [31:0] divisor;
    reg [19:0] pending_mwi;
    reg pending_last;
    wire [31:0] rr_now = !have_beat ? 32'd288 :
                        rr_count == 32'hffffffff ? rr_count : rr_count+1;
    wire [34:0] sum_next = rr_sum - {3'b0,rr_hist[7]} + {3'b0,rr_now};
    wire [31:0] avg_next = sum_next[34:3];
    wire [34:0] rr_times5 = ({3'b0,rr_now} << 2) + {3'b0,rr_now};
    wire [34:0] avg_times4 = {3'b0,avg_next} << 2;
    wire [1:0] class_next = rr_times5 < avg_times4 && s_axis_qrs_width > PVC_WIDTH ? 2'd3 :
                            avg_next > 360 ? 2'd1 : avg_next < 216 ? 2'd2 : 2'd0;
    wire [19:0] clipped = |s_axis_tdata[31:20] ? 20'hfffff : s_axis_tdata[19:0];
    wire [32:0] trial = {remainder_r[31:0],dividend[14]};
    wire subtract = trial >= {1'b0,divisor};
    wire [14:0] quotient_next = {quotient[13:0],subtract};
    assign s_axis_tready = !busy && (!m_axis_tvalid || m_axis_tready);
    integer i;
    always @(posedge aclk) begin
        if (!aresetn) begin
            rr_count<=0; rr_sum<=35'd2304; have_beat<=0;
            for (i=0;i<8;i=i+1) rr_hist[i]<=288;
            class_r<=0; pending_class<=0; bpm_r<=75;
            busy<=0; steps<=0; dividend<=0; quotient<=0;
            remainder_r<=0; divisor<=1; pending_mwi<=0; pending_last<=0;
            m_axis_tdata<=0; m_axis_tvalid<=0; m_axis_tlast<=0;
        end else begin
            if (m_axis_tvalid && m_axis_tready) m_axis_tvalid<=0;
            if (busy) begin
                remainder_r <= subtract ? trial-{1'b0,divisor} : trial;
                dividend <= {dividend[13:0],1'b0};
                quotient <= quotient_next;
                if (steps == 14) begin
                    busy<=0;
                    bpm_r<=|quotient_next[14:9] ? 9'd511 : quotient_next[8:0];
                    class_r<=pending_class;
                    m_axis_tdata<={1'b1,pending_class,(|quotient_next[14:9] ? 9'd511 : quotient_next[8:0]),pending_mwi};
                    m_axis_tvalid<=1; m_axis_tlast<=pending_last;
                end else steps<=steps+1;
            end else if (s_axis_tvalid && s_axis_tready) begin
                if (s_axis_r_peak) begin
                    rr_count<=0; have_beat<=1;
                    rr_sum<=sum_next;
                    rr_hist[0]<=rr_now;
                    for (i=1;i<8;i=i+1) rr_hist[i]<=rr_hist[i-1];
                    busy<=1; steps<=0; dividend<=15'd21600; quotient<=0;
                    remainder_r<=0; divisor<=avg_next == 0 ? 1 : avg_next;
                    pending_class<=class_next; pending_mwi<=clipped; pending_last<=s_axis_tlast;
                end else begin
                    if (rr_count != 32'hffffffff) rr_count<=rr_count+1;
                    m_axis_tdata<={1'b0,class_r,bpm_r,clipped};
                    m_axis_tvalid<=1; m_axis_tlast<=s_axis_tlast;
                end
            end
        end
    end
endmodule
