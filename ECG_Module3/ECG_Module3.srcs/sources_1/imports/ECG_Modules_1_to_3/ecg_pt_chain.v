`timescale 1ns/1ps
// Pan Tompkins front end: modules 1, 2 and 3 chained on one AXI Stream.
//
//   s_axis (16 bit signed ECG, centered)
//     -> ecg_bandpass      (5 to 15 Hz)
//     -> ecg_deriv_square  (5 point derivative, then square)
//     -> ecg_mwi           (54 sample moving window integrator)
//     -> m_axis (32 bit unsigned integrated energy)
//
// Backpressure ripples back through the chain, so a stalled output
// stalls the DMA without losing samples.
module ecg_pt_chain (
    input  wire                aclk,
    input  wire                aresetn,

    input  wire signed [15:0]  s_axis_tdata,
    input  wire                s_axis_tvalid,
    output wire                s_axis_tready,
    input  wire                s_axis_tlast,

    output wire        [31:0]  m_axis_tdata,
    output wire                m_axis_tvalid,
    input  wire                m_axis_tready,
    output wire                m_axis_tlast
);

    wire signed [15:0] bp_data;
    wire               bp_valid, bp_ready, bp_last;

    wire        [31:0] sq_data;
    wire               sq_valid, sq_ready, sq_last;

    ecg_bandpass #(.IN_W(16)) u_bp (
        .aclk(aclk), .aresetn(aresetn),
        .s_axis_tdata(s_axis_tdata), .s_axis_tvalid(s_axis_tvalid),
        .s_axis_tready(s_axis_tready), .s_axis_tlast(s_axis_tlast),
        .m_axis_tdata(bp_data), .m_axis_tvalid(bp_valid),
        .m_axis_tready(bp_ready), .m_axis_tlast(bp_last)
    );

    ecg_deriv_square u_ds (
        .aclk(aclk), .aresetn(aresetn),
        .s_axis_tdata(bp_data), .s_axis_tvalid(bp_valid),
        .s_axis_tready(bp_ready), .s_axis_tlast(bp_last),
        .m_axis_tdata(sq_data), .m_axis_tvalid(sq_valid),
        .m_axis_tready(sq_ready), .m_axis_tlast(sq_last)
    );

    ecg_mwi u_mwi (
        .aclk(aclk), .aresetn(aresetn),
        .s_axis_tdata(sq_data), .s_axis_tvalid(sq_valid),
        .s_axis_tready(sq_ready), .s_axis_tlast(sq_last),
        .m_axis_tdata(m_axis_tdata), .m_axis_tvalid(m_axis_tvalid),
        .m_axis_tready(m_axis_tready), .m_axis_tlast(m_axis_tlast)
    );

endmodule
