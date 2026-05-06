vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xpm
vlib modelsim_lib/msim/xil_defaultlib
vlib modelsim_lib/msim/blk_mem_gen_v8_4_12
vlib modelsim_lib/msim/xlconstant_v1_1_10

vmap xpm modelsim_lib/msim/xpm
vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib
vmap blk_mem_gen_v8_4_12 modelsim_lib/msim/blk_mem_gen_v8_4_12
vmap xlconstant_v1_1_10 modelsim_lib/msim/xlconstant_v1_1_10

vlog -work xpm  -incr -mfcu  -sv "+incdir+../../../../real-time-video-capture-fpga.gen/sources_1/bd/ov7670_top/ipshared/a415" "+incdir+../../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" \
"C:/AMDDesignTools/2025.2/Vivado/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"C:/AMDDesignTools/2025.2/Vivado/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm  -93  \
"C:/AMDDesignTools/2025.2/Vivado/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../../real-time-video-capture-fpga.gen/sources_1/bd/ov7670_top/ipshared/a415" "+incdir+../../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" \
"../../../bd/ov7670_top/ip/ov7670_top_clk_wiz_0_1/ov7670_top_clk_wiz_0_1_clk_wiz.v" \
"../../../bd/ov7670_top/ip/ov7670_top_clk_wiz_0_1/ov7670_top_clk_wiz_0_1.v" \
"../../../bd/ov7670_top/ip/ov7670_top_ov7670_config_0_0/sim/ov7670_top_ov7670_config_0_0.v" \

vlog -work blk_mem_gen_v8_4_12  -incr -mfcu  "+incdir+../../../../real-time-video-capture-fpga.gen/sources_1/bd/ov7670_top/ipshared/a415" "+incdir+../../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" \
"../../../../real-time-video-capture-fpga.gen/sources_1/bd/ov7670_top/ipshared/42f3/simulation/blk_mem_gen_v8_4.v" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../../real-time-video-capture-fpga.gen/sources_1/bd/ov7670_top/ipshared/a415" "+incdir+../../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" \
"../../../bd/ov7670_top/ip/ov7670_top_blk_mem_gen_0_2/sim/ov7670_top_blk_mem_gen_0_2.v" \
"../../../bd/ov7670_top/ip/ov7670_top_vga_controller_0_0/sim/ov7670_top_vga_controller_0_0.v" \
"../../../bd/ov7670_top/ip/ov7670_top_ov7670_capture_0_0/sim/ov7670_top_ov7670_capture_0_0.v" \
"../../../bd/ov7670_top/ip/ov7670_top_image_filter_0_0/sim/ov7670_top_image_filter_0_0.v" \

vlog -work xlconstant_v1_1_10  -incr -mfcu  "+incdir+../../../../real-time-video-capture-fpga.gen/sources_1/bd/ov7670_top/ipshared/a415" "+incdir+../../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" \
"../../../../real-time-video-capture-fpga.gen/sources_1/bd/ov7670_top/ipshared/a165/hdl/xlconstant_v1_1_vl_rfs.v" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../../real-time-video-capture-fpga.gen/sources_1/bd/ov7670_top/ipshared/a415" "+incdir+../../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" \
"../../../bd/ov7670_top/ip/ov7670_top_xlconstant_0_0/sim/ov7670_top_xlconstant_0_0.v" \
"../../../bd/ov7670_top/ip/ov7670_top_xlconstant_1_0/sim/ov7670_top_xlconstant_1_0.v" \
"../../../bd/ov7670_top/sim/ov7670_top.v" \

vlog -work xil_defaultlib \
"glbl.v"

