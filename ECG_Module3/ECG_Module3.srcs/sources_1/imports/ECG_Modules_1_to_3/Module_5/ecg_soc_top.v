`timescale 1ns/1ps
module ecg_soc_top(
    input wire aclk, aresetn,
    input wire signed [15:0] s_axis_tdata,
    input wire s_axis_tvalid,
    output wire s_axis_tready,
    input wire s_axis_tlast,
    output wire [31:0] m_axis_tdata,
    output wire m_axis_tvalid,
    input wire m_axis_tready,
    output wire m_axis_tlast
);
    wire signed [15:0] bp;
    wire [31:0] sq, mwi, det_data, beat_count, thr1, width_qrs;
    wire bp_v,bp_r,bp_l,sq_v,sq_r,sq_l,mwi_v,mwi_r,mwi_l;
    wire det_v,det_r,det_l,peak;
    ecg_bandpass u_bp(.aclk(aclk),.aresetn(aresetn),
      .s_axis_tdata(s_axis_tdata),.s_axis_tvalid(s_axis_tvalid),.s_axis_tready(s_axis_tready),.s_axis_tlast(s_axis_tlast),
      .m_axis_tdata(bp),.m_axis_tvalid(bp_v),.m_axis_tready(bp_r),.m_axis_tlast(bp_l));
    ecg_deriv_square u_sq(.aclk(aclk),.aresetn(aresetn),
      .s_axis_tdata(bp),.s_axis_tvalid(bp_v),.s_axis_tready(bp_r),.s_axis_tlast(bp_l),
      .m_axis_tdata(sq),.m_axis_tvalid(sq_v),.m_axis_tready(sq_r),.m_axis_tlast(sq_l));
    ecg_mwi u_mwi(.aclk(aclk),.aresetn(aresetn),
      .s_axis_tdata(sq),.s_axis_tvalid(sq_v),.s_axis_tready(sq_r),.s_axis_tlast(sq_l),
      .m_axis_tdata(mwi),.m_axis_tvalid(mwi_v),.m_axis_tready(mwi_r),.m_axis_tlast(mwi_l));
    ecg_peak_detector u_det(.aclk(aclk),.aresetn(aresetn),
      .s_axis_tdata(mwi),.s_axis_tvalid(mwi_v),.s_axis_tready(mwi_r),.s_axis_tlast(mwi_l),
      .m_axis_tdata(det_data),.m_axis_r_peak(peak),.m_axis_beat_count(beat_count),
      .m_axis_thr1(thr1),.m_axis_qrs_width(width_qrs),
      .m_axis_tvalid(det_v),.m_axis_tready(det_r),.m_axis_tlast(det_l));
    ecg_classifier u_cls(.aclk(aclk),.aresetn(aresetn),
      .s_axis_tdata(det_data),.s_axis_r_peak(peak),.s_axis_qrs_width(width_qrs),
      .s_axis_tvalid(det_v),.s_axis_tready(det_r),.s_axis_tlast(det_l),
      .m_axis_tdata(m_axis_tdata),.m_axis_tvalid(m_axis_tvalid),
      .m_axis_tready(m_axis_tready),.m_axis_tlast(m_axis_tlast));
endmodule
