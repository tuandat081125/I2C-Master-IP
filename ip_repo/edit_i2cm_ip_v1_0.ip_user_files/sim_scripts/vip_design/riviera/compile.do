transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib riviera/xilinx_vip
vlib riviera/axi_infrastructure_v1_1_0
vlib riviera/xil_defaultlib
vlib riviera/axi_vip_v1_1_22

vmap xilinx_vip riviera/xilinx_vip
vmap axi_infrastructure_v1_1_0 riviera/axi_infrastructure_v1_1_0
vmap xil_defaultlib riviera/xil_defaultlib
vmap axi_vip_v1_1_22 riviera/axi_vip_v1_1_22

vlog -work xilinx_vip  -incr "+incdir+F:/Program/Vivado/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l axi_infrastructure_v1_1_0 -l xil_defaultlib -l axi_vip_v1_1_22 \
"F:/Program/Vivado/2025.2/Vivado/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"F:/Program/Vivado/2025.2/Vivado/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"F:/Program/Vivado/2025.2/Vivado/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"F:/Program/Vivado/2025.2/Vivado/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"F:/Program/Vivado/2025.2/Vivado/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"F:/Program/Vivado/2025.2/Vivado/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"F:/Program/Vivado/2025.2/Vivado/data/xilinx_vip/hdl/axi_vip_if.sv" \
"F:/Program/Vivado/2025.2/Vivado/data/xilinx_vip/hdl/clk_vip_if.sv" \
"F:/Program/Vivado/2025.2/Vivado/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work axi_infrastructure_v1_1_0  -incr -v2k5 "+incdir+../../../../edit_i2cm_ip_v1_0.gen/sim_1/bd/vip_design/ipshared/ec67/hdl" "+incdir+../../../../../../../../Program/Vivado/2025.2/Vivado/data/rsb/busdef" "+incdir+F:/Program/Vivado/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l axi_infrastructure_v1_1_0 -l xil_defaultlib -l axi_vip_v1_1_22 \
"../../../../edit_i2cm_ip_v1_0.gen/sim_1/bd/vip_design/ipshared/ec67/hdl/axi_infrastructure_v1_1_vl_rfs.v" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../edit_i2cm_ip_v1_0.gen/sim_1/bd/vip_design/ipshared/ec67/hdl" "+incdir+../../../../../../../../Program/Vivado/2025.2/Vivado/data/rsb/busdef" "+incdir+F:/Program/Vivado/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l axi_infrastructure_v1_1_0 -l xil_defaultlib -l axi_vip_v1_1_22 \
"../../../bd/vip_design/ip/vip_design_axi_vip_0_0/sim/vip_design_axi_vip_0_0_pkg.sv" \

vlog -work axi_vip_v1_1_22  -incr "+incdir+../../../../edit_i2cm_ip_v1_0.gen/sim_1/bd/vip_design/ipshared/ec67/hdl" "+incdir+../../../../../../../../Program/Vivado/2025.2/Vivado/data/rsb/busdef" "+incdir+F:/Program/Vivado/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l axi_infrastructure_v1_1_0 -l xil_defaultlib -l axi_vip_v1_1_22 \
"../../../../edit_i2cm_ip_v1_0.gen/sim_1/bd/vip_design/ipshared/b16a/hdl/axi_vip_v1_1_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../edit_i2cm_ip_v1_0.gen/sim_1/bd/vip_design/ipshared/ec67/hdl" "+incdir+../../../../../../../../Program/Vivado/2025.2/Vivado/data/rsb/busdef" "+incdir+F:/Program/Vivado/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l axi_infrastructure_v1_1_0 -l xil_defaultlib -l axi_vip_v1_1_22 \
"../../../bd/vip_design/ip/vip_design_axi_vip_0_0/sim/vip_design_axi_vip_0_0.sv" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../edit_i2cm_ip_v1_0.gen/sim_1/bd/vip_design/ipshared/ec67/hdl" "+incdir+../../../../../../../../Program/Vivado/2025.2/Vivado/data/rsb/busdef" "+incdir+F:/Program/Vivado/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l axi_infrastructure_v1_1_0 -l xil_defaultlib -l axi_vip_v1_1_22 \
"../../../bd/vip_design/ip/vip_design_i2cm_ip_0_1/sim/vip_design_i2cm_ip_0_1.v" \
"../../../bd/vip_design/sim/vip_design.v" \

vlog -work xil_defaultlib \
"glbl.v"

