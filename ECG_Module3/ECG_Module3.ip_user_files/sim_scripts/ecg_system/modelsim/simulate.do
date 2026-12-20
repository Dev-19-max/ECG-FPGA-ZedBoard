onbreak {quit -f}
onerror {quit -f}

vsim -voptargs="+acc"  -L xil_defaultlib -L xilinx_vip -L xpm -L axi_infrastructure_v1_2_0 -L axi_vip_v1_1_24 -L processing_system7_vip_v1_0_26 -L axi_datamover_v5_1_39 -L axi_sg_v4_1_21 -L axi_dma_v7_1_39 -L sc_util_v1_1_0 -L proc_sys_reset_v5_0_18 -L sc_ultralite_v1_0_2 -L sc_mmu_v1_0_17 -L sc_transaction_regulator_v1_0_13 -L sc_si_converter_v1_0_17 -L sc_node_v1_0_20 -L sc_switchboard_v1_0_10 -L sc_axi2sc_v1_0_12 -L sc_sc2axi_v1_0_12 -L sc_exit_v1_0_20 -L axi_infrastructure_v1_1_0 -L axi_register_slice_v2_1_38 -L generic_baseblocks_v2_1_2 -L fifo_generator_v13_2_16 -L axi_data_fifo_v2_1_38 -L axi_crossbar_v2_1_41 -L axi_protocol_converter_v2_1_39 -L axi_clock_converter_v2_1_37 -L blk_mem_gen_v8_4_14 -L axi_dwidth_converter_v2_1_39 -L xilinx_vip -L unisims_ver -L unimacro_ver -L secureip -lib xil_defaultlib xil_defaultlib.ecg_system xil_defaultlib.glbl

set NumericStdNoWarnings 1
set StdArithNoWarnings 1

do {wave.do}

view wave
view structure
view signals

do {ecg_system.udo}

run 1000ns

quit -force
