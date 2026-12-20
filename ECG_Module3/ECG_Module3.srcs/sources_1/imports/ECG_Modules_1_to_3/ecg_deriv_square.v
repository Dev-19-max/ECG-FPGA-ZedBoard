`timescale 1ns/1ps
// Module 2: five point derivative and squaring unit
//
//   d[n]  = (2*x[n] + x[n-1] - x[n-3] - 2*x[n-4]) >>> 3
//   out[n] = d[n] * d[n]          (unsigned 32 bit, one DSP48 multiply)
//
// Input  : signed 16 bit bandpass output from module 1
// Output : unsigned 32 bit squared derivative
// Pipeline: 2 stages, one sample per clock when not stalled.
// Same global stall scheme as module 1.
module ecg_deriv_square (
    input  wire                aclk,
    input  wire                aresetn,      // active low, synchronous

    input  wire signed [15:0]  s_axis_tdata,
    input  wire                s_axis_tvalid,
    output wire                s_axis_tready,
    input  wire                s_axis_tlast,

    output wire        [31:0]  m_axis_tdata,
    output wire                m_axis_tvalid,
    input  wire                m_axis_tready,
    output wire                m_axis_tlast
);

    reg v1, v2, last1, last2;
    wire adv = ~v2 | m_axis_tready;
    assign s_axis_tready = adv;

    // ------------------------------------------------------------------
    // Stage 1: five point derivative. Only shifts and adds, no multiplier.
    // x1..x4 hold the previous four samples.
    // 6 * 32768 needs 19 signed bits, after >>> 3 the result fits 16 bits.
    // ------------------------------------------------------------------
    reg signed [15:0] x1, x2, x3, x4;
    reg signed [15:0] d_r;

    wire signed [18:0] sum_d = (s_axis_tdata <<< 1) + x1 - x3 - (x4 <<< 1);
    wire signed [18:0] sum_d_shift = sum_d >>> 3;

    always @(posedge aclk) begin
        if (!aresetn) begin
            v1 <= 1'b0;
            last1 <= 1'b0;
            x1 <= 0; x2 <= 0; x3 <= 0; x4 <= 0;
            d_r <= 0;
        end else if (adv) begin
            v1 <= s_axis_tvalid;
            last1 <= s_axis_tlast;
            if (s_axis_tvalid) begin
                x1 <= s_axis_tdata;
                x2 <= x1;
                x3 <= x2;
                x4 <= x3;
                d_r <= sum_d_shift[15:0];
            end
        end
    end

    // ------------------------------------------------------------------
    // Stage 2: square. A registered 16 by 16 multiply maps onto one DSP48E1.
    // The result is never negative and never exceeds 2^30.
    // ------------------------------------------------------------------
    (* use_dsp = "yes" *) reg signed [31:0] sq_r;
    reg signed [31:0] sq_full;

    always @(posedge aclk) begin
        if (!aresetn) begin
            v2 <= 1'b0;
            last2 <= 1'b0;
            sq_r <= 0;
        end else if (adv) begin
            v2 <= v1;
            last2 <= last1;
            if (v1) sq_r <= d_r * d_r;
        end
    end

    assign m_axis_tdata  = sq_r;
    assign m_axis_tvalid = v2;
    assign m_axis_tlast  = last2;

endmodule
