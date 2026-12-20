`timescale 1ns/1ps
// Module 1: cascaded integer lowpass and highpass FIR (about 5 to 15 Hz at 360 Hz sampling)
//
//   lowpass  : two 24 sample running sums in series, then >>> 9
//   highpass : lp delayed by 32 samples minus (64 sample running sum of lp >>> 6)
//   output   : saturated to signed 16 bit
//
// Interface: AXI Stream in and out, one sample per transfer.
// Pipeline: 3 stages, one sample per clock when not stalled.
// Backpressure: a single global stall. All stages advance together only when
// the output register is empty or the downstream accepts.
module ecg_bandpass #(
    parameter IN_W = 16                 // input sample width (MIT-BIH centered data needs 12)
)(
    input  wire                     aclk,
    input  wire                     aresetn,      // active low, synchronous

    input  wire signed [IN_W-1:0]   s_axis_tdata,
    input  wire                     s_axis_tvalid,
    output wire                     s_axis_tready,
    input  wire                     s_axis_tlast,

    output wire signed [15:0]       m_axis_tdata,
    output wire                     m_axis_tvalid,
    input  wire                     m_axis_tready,
    output wire                     m_axis_tlast
);

    // Widths chosen so nothing can overflow
    localparam S1_W = IN_W + 5;         // sum of 24 samples
    localparam S2_W = S1_W + 5;         // sum of 24 of those
    localparam LP_W = S2_W - 9;         // after >>> 9  (= IN_W + 1)
    localparam S3_W = LP_W + 6;         // sum of 64 lowpass samples
    localparam HP_W = LP_W + 1;         // delayed minus average

    // ------------------------------------------------------------------
    // Global stall control
    // ------------------------------------------------------------------
    reg  v1, v2, v3;
    reg  last1, last2, last3;
    wire adv = ~v3 | m_axis_tready;
    assign s_axis_tready = adv;

    integer i;

    // ------------------------------------------------------------------
    // Stage 1: 24 sample running sum of the input
    // ------------------------------------------------------------------
    reg signed [IN_W-1:0] sr1 [0:23];
    reg signed [S1_W-1:0] sum1;
    reg signed [S1_W-1:0] s1_r;
    wire signed [S1_W-1:0] sum1_new = sum1 + s_axis_tdata - sr1[23];

    always @(posedge aclk) begin
        if (!aresetn) begin
            v1 <= 1'b0;
            last1 <= 1'b0;
            sum1 <= 0;
            s1_r <= 0;
            for (i = 0; i < 24; i = i + 1) sr1[i] <= 0;
        end else if (adv) begin
            v1 <= s_axis_tvalid;
            last1 <= s_axis_tlast;
            if (s_axis_tvalid) begin
                sum1 <= sum1_new;
                s1_r <= sum1_new;
                sr1[0] <= s_axis_tdata;
                for (i = 1; i < 24; i = i + 1) sr1[i] <= sr1[i-1];
            end
        end
    end

    // ------------------------------------------------------------------
    // Stage 2: second 24 sample running sum, then >>> 9 gives lowpass output
    // ------------------------------------------------------------------
    reg signed [S1_W-1:0] sr2 [0:23];
    reg signed [S2_W-1:0] sum2;
    reg signed [LP_W-1:0] lp_r;
    wire signed [S2_W-1:0] sum2_new = sum2 + s1_r - sr2[23];
    wire signed [S2_W-1:0] sum2_shift = sum2_new >>> 9;

    always @(posedge aclk) begin
        if (!aresetn) begin
            v2 <= 1'b0;
            last2 <= 1'b0;
            sum2 <= 0;
            lp_r <= 0;
            for (i = 0; i < 24; i = i + 1) sr2[i] <= 0;
        end else if (adv) begin
            v2 <= v1;
            last2 <= last1;
            if (v1) begin
                sum2 <= sum2_new;
                lp_r <= sum2_shift[LP_W-1:0];
                sr2[0] <= s1_r;
                for (i = 1; i < 24; i = i + 1) sr2[i] <= sr2[i-1];
            end
        end
    end

    // ------------------------------------------------------------------
    // Stage 3: highpass. One 64 deep history of lp serves both the
    // 32 sample delay tap (index 31) and the 64 sample running sum (index 63).
    // ------------------------------------------------------------------
    reg signed [LP_W-1:0] sr3 [0:63];
    reg signed [S3_W-1:0] sum3;
    reg signed [15:0]     hp_r;
    wire signed [S3_W-1:0] sum3_new  = sum3 + lp_r - sr3[63];
    wire signed [S3_W-1:0] avg3      = sum3_new >>> 6;
    wire signed [HP_W-1:0] hp_new    = sr3[31] - avg3;

    wire signed [15:0] hp_sat =
        (hp_new >  32767) ? 16'sh7FFF :
        (hp_new < -32768) ? 16'sh8000 :
                            hp_new[15:0];

    always @(posedge aclk) begin
        if (!aresetn) begin
            v3 <= 1'b0;
            last3 <= 1'b0;
            sum3 <= 0;
            hp_r <= 0;
            for (i = 0; i < 64; i = i + 1) sr3[i] <= 0;
        end else if (adv) begin
            v3 <= v2;
            last3 <= last2;
            if (v2) begin
                sum3 <= sum3_new;
                hp_r <= hp_sat;
                sr3[0] <= lp_r;
                for (i = 1; i < 64; i = i + 1) sr3[i] <= sr3[i-1];
            end
        end
    end

    assign m_axis_tdata  = hp_r;
    assign m_axis_tvalid = v3;
    assign m_axis_tlast  = last3;

endmodule
