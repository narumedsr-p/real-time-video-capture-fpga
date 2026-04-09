vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xpm
vlib modelsim_lib/msim/xil_defaultlib
vlib modelsim_lib/msim/blk_mem_gen_v8_4_11
vlib modelsim_lib/msim/xlconstant_v1_1_10

vmap xpm modelsim_lib/msim/xpm
vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib
vmap blk_mem_gen_v8_4_11 modelsim_lib/msim/blk_mem_gen_v8_4_11
vmap xlconstant_v1_1_10 modelsim_lib/msim/xlconstant_v1_1_10

vlog -work xpm  -incr -mfcu  -sv "+incdir+../../../../project_1.gen/sources_1/bd/ov7670_top/ipshared/a9be" "+incdir+../../../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" \
"C:/Xilinx/2025.1/Vivado/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"C:/Xilinx/2025.1/Vivado/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm  -93  \
"C:/Xilinx/2025.1/Vivado/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../../project_1.gen/sources_1/bd/ov7670_top/ipshared/a9be" "+incdir+../../../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" \
"../../../bd/ov7670_top/ip/ov7670_top_clk_wiz_0_0/ov7670_top_clk_wiz_0_0_clk_wiz.v" \
"../../../bd/ov7670_top/ip/ov7670_top_clk_wiz_0_0/ov7670_top_clk_wiz_0_0.v" \

vlog -work blk_mem_gen_v8_4_11  -incr -mfcu  "+incdir+../../../../project_1.gen/sources_1/bd/ov7670_top/ipshared/a9be" "+incdir+../../../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" \
"../../../../project_1.gen/sources_1/bd/ov7670_top/ipshared/a32c/simulation/blk_mem_gen_v8_4.v" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../../project_1.gen/sources_1/bd/ov7670_top/ipshared/a9be" "+incdir+../../../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" \
"../../../bd/ov7670_top/ip/ov7670_top_blk_mem_gen_0_0/sim/ov7670_top_blk_mem_gen_0_0.v" \
"../../../bd/ov7670_top/ip/ov7670_top_vga_controller_0_0/sim/ov7670_top_vga_controller_0_0.v" \
"../../../bd/ov7670_top/ip/ov7670_top_ov7670_capture_0_0/sim/ov7670_top_ov7670_capture_0_0.v" \
"../../../bd/ov7670_top/ip/ov7670_top_image_filter_0_0/sim/ov7670_top_image_filter_0_0.v" \

vlog -work xlconstant_v1_1_10  -incr -mfcu  "+incdir+../../../../project_1.gen/sources_1/bd/ov7670_top/ipshared/a9be" "+incdir+../../../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" \
"../../../../project_1.srcs/sources_1/bd/ov7670_top/ipshared/a165/hdl/xlconstant_v1_1_vl_rfs.v" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../../project_1.gen/sources_1/bd/ov7670_top/ipshared/a9be" "+incdir+../../../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" \
"../../../bd/ov7670_top/ip/ov7670_top_xlconstant_0_0/sim/ov7670_top_xlconstant_0_0.v" \
"../../../bd/ov7670_top/ip/ov7670_top_xlconstant_1_0/sim/ov7670_top_xlconstant_1_0.v" \
"../../../bd/ov7670_top/ip/ov7670_top_camera_configure_0_0/sim/ov7670_top_camera_configure_0_0.v" \
"../../../bd/ov7670_top/sim/ov7670_top.v" \

vlog -work xil_defaultlib \
"glbl.v"

