`timescale 1ns/1ps
// Module 3: moving window integrator
//
//   out[n] = (x[n] + x[n-1] + ... + x[n-53]) >> 6
//
// 54 samples is 150 ms at 360 Hz, about the width of one QRS complex.
// Input  : unsigned 32 bit squared derivative from module 2
// Output : unsigned 32 bit, zero extended (the real result needs 30 bits)
// Implementation: running sum (one add, one subtract per sample) and a
// 54 deep shift register. 54 by 32 bits is about 1,700 flip flops.
// 1 stage, one sample per clock when not stalled.
module ecg_mwi #(
    parameter N     = 54,
    parameter SHIFT = 6
)(
    input  wire         aclk,
    input  wire         aresetn,      // active low, synchronous

    input  wire [31:0]  s_axis_tdata,
    input  wire         s_axis_tvalid,
    output wire         s_axis_tready,
    input  wire         s_axis_tlast,

    output wire [31:0]  m_axis_tdata,
    output wire         m_axis_tvalid,
    input  wire         m_axis_tready,
    output wire         m_axis_tlast
);

    // 54 * 2^30 < 2^36, so 36 bits cannot overflow
    localparam SUM_W = 36;

    reg v1, last1;
    wire adv = ~v1 | m_axis_tready;
    assign s_axis_tready = adv;

    reg [31:0]        sr [0:N-1];     // sr[i] holds x[n-1-i]
    reg [SUM_W-1:0]   sum;
    reg [31:0]        out_r;

    wire [SUM_W-1:0]  sum_new = sum + s_axis_tdata - sr[N-1];

    integer i;
    always @(posedge aclk) begin
        if (!aresetn) begin
            v1 <= 1'b0;
            last1 <= 1'b0;
            sum <= 0;
            out_r <= 0;
            for (i = 0; i < N; i = i + 1) sr[i] <= 0;
        end else if (adv) begin
            v1 <= s_axis_tvalid;
            last1 <= s_axis_tlast;
            if (s_axis_tvalid) begin
                sum <= sum_new;
                out_r <= sum_new >> SHIFT;
                sr[0] <= s_axis_tdata;
                for (i = 1; i < N; i = i + 1) sr[i] <= sr[i-1];
            end
        end
    end

    assign m_axis_tdata  = out_r;
    assign m_axis_tvalid = v1;
    assign m_axis_tlast  = last1;

endmodule
