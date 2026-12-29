vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xilinx_vip
vlib modelsim_lib/msim/axi_infrastructure_v1_1_0
vlib modelsim_lib/msim/xil_defaultlib
vlib modelsim_lib/msim/axi_vip_v1_1_22

vmap xilinx_vip modelsim_lib/msim/xilinx_vip
vmap axi_infrastructure_v1_1_0 modelsim_lib/msim/axi_infrastructure_v1_1_0
vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib
vmap axi_vip_v1_1_22 modelsim_lib/msim/axi_vip_v1_1_22

vlog -work xilinx_vip  -incr -mfcu  -sv -L axi_vip_v1_1_22 -L xilinx_vip "+incdir+F:/Program/Vivado/2025.2/Vivado/data/xilinx_vip/include" \
"F:/Program/Vivado/2025.2/Vivado/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"F:/Program/Vivado/2025.2/Vivado/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"F:/Program/Vivado/2025.2/Vivado/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"F:/Program/Vivado/2025.2/Vivado/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"F:/Program/Vivado/2025.2/Vivado/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"F:/Program/Vivado/2025.2/Vivado/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"F:/Program/Vivado/2025.2/Vivado/data/xilinx_vip/hdl/axi_vip_if.sv" \
"F:/Program/Vivado/2025.2/Vivado/data/xilinx_vip/hdl/clk_vip_if.sv" \
"F:/Program/Vivado/2025.2/Vivado/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work axi_infrastructure_v1_1_0  -incr -mfcu  "+incdir+../../../../edit_i2cm_ip_v1_0.gen/sim_1/bd/vip_design/ipshared/ec67/hdl" "+incdir+../../../../../../../../Program/Vivado/2025.2/Vivado/data/rsb/busdef" "+incdir+F:/Program/Vivado/2025.2/Vivado/data/xilinx_vip/include" \
"../../../../edit_i2cm_ip_v1_0.gen/sim_1/bd/vip_design/ipshared/ec67/hdl/axi_infrastructure_v1_1_vl_rfs.v" \

vlog -work xil_defaultlib  -incr -mfcu  -sv -L axi_vip_v1_1_22 -L xilinx_vip "+incdir+../../../../edit_i2cm_ip_v1_0.gen/sim_1/bd/vip_design/ipshared/ec67/hdl" "+incdir+../../../../../../../../Program/Vivado/2025.2/Vivado/data/rsb/busdef" "+incdir+F:/Program/Vivado/2025.2/Vivado/data/xilinx_vip/include" \
"../../../bd/vip_design/ip/vip_design_axi_vip_0_0/sim/vip_design_axi_vip_0_0_pkg.sv" \

vlog -work axi_vip_v1_1_22  -incr -mfcu  -sv -L axi_vip_v1_1_22 -L xilinx_vip "+incdir+../../../../edit_i2cm_ip_v1_0.gen/sim_1/bd/vip_design/ipshared/ec67/hdl" "+incdir+../../../../../../../../Program/Vivado/2025.2/Vivado/data/rsb/busdef" "+incdir+F:/Program/Vivado/2025.2/Vivado/data/xilinx_vip/include" \
"../../../../edit_i2cm_ip_v1_0.gen/sim_1/bd/vip_design/ipshared/b16a/hdl/axi_vip_v1_1_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr -mfcu  -sv -L axi_vip_v1_1_22 -L xilinx_vip "+incdir+../../../../edit_i2cm_ip_v1_0.gen/sim_1/bd/vip_design/ipshared/ec67/hdl" "+incdir+../../../../../../../../Program/Vivado/2025.2/Vivado/data/rsb/busdef" "+incdir+F:/Program/Vivado/2025.2/Vivado/data/xilinx_vip/include" \
"../../../bd/vip_design/ip/vip_design_axi_vip_0_0/sim/vip_design_axi_vip_0_0.sv" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../../edit_i2cm_ip_v1_0.gen/sim_1/bd/vip_design/ipshared/ec67/hdl" "+incdir+../../../../../../../../Program/Vivado/2025.2/Vivado/data/rsb/busdef" "+incdir+F:/Program/Vivado/2025.2/Vivado/data/xilinx_vip/include" \
"../../../bd/vip_design/ip/vip_design_i2cm_ip_0_1/sim/vip_design_i2cm_ip_0_1.v" \
"../../../bd/vip_design/sim/vip_design.v" \

vlog -work xil_defaultlib \
"glbl.v"

