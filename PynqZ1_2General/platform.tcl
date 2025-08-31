# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct E:\VitisWorkspace\PynqZ1Demo\PynqZ1_2General\platform.tcl
# 
# OR launch xsct and run below command.
# source E:\VitisWorkspace\PynqZ1Demo\PynqZ1_2General\platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {PynqZ1_2General}\
-hw {E:\VitisWorkspace\PynqZ1_2General.xsa}\
-out {E:/VitisWorkspace/PynqZ1Demo}

platform write
domain create -name {freertos10_xilinx_ps7_cortexa9_0} -display-name {freertos10_xilinx_ps7_cortexa9_0} -os {freertos10_xilinx} -proc {ps7_cortexa9_0} -runtime {cpp} -arch {32-bit} -support-app {freertos_hello_world}
platform generate -domains 
platform active {PynqZ1_2General}
domain active {zynq_fsbl}
domain active {freertos10_xilinx_ps7_cortexa9_0}
platform generate -quick
platform generate
bsp reload
bsp setlib -name lwip211 -ver 1.8
bsp write
bsp reload
catch {bsp regenerate}
bsp reload
bsp config api_mode "SOCKET_API"
bsp write
bsp reload
catch {bsp regenerate}
platform generate
platform config -updatehw {E:/VitisWorkspace/ProcecSysWrap_wrapper.xsa}
platform generate -domains 
bsp reload
bsp config use_axieth_on_zynq "0"
bsp config use_emaclite_on_zynq "0"
bsp write
bsp reload
catch {bsp regenerate}
platform generate -domains freertos10_xilinx_ps7_cortexa9_0 
platform clean
platform generate
