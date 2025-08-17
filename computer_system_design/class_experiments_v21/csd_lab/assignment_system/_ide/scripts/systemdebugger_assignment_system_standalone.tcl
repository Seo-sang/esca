# Usage with Vitis IDE:
# In Vitis IDE create a Single Application Debug launch configuration,
# change the debug type to 'Attach to running target' and provide this 
# tcl script in 'Execute Script' option.
# Path of this script: C:\sanghyeon\computer_system_design\class_experiments_v21\csd_lab\assignment_system\_ide\scripts\systemdebugger_assignment_system_standalone.tcl
# 
# 
# Usage with xsct:
# To debug using xsct, launch xsct and run below command
# source C:\sanghyeon\computer_system_design\class_experiments_v21\csd_lab\assignment_system\_ide\scripts\systemdebugger_assignment_system_standalone.tcl
# 
connect -url tcp:127.0.0.1:3121
targets -set -nocase -filter {name =~"APU*"}
rst -system
after 3000
targets -set -filter {jtag_cable_name =~ "Digilent Zed 210248764019" && level==0 && jtag_device_ctx=="jsn-Zed-210248764019-23727093-0"}
fpga -file C:/sanghyeon/computer_system_design/class_experiments_v21/csd_lab/assignment/_ide/bitstream/SoC_wrapper.bit
targets -set -nocase -filter {name =~"APU*"}
loadhw -hw C:/sanghyeon/computer_system_design/class_experiments_v21/csd_lab/assign/export/assign/hw/SoC_wrapper.xsa -mem-ranges [list {0x40000000 0xbfffffff}] -regs
configparams force-mem-access 1
targets -set -nocase -filter {name =~"APU*"}
source C:/sanghyeon/computer_system_design/class_experiments_v21/csd_lab/assignment/_ide/psinit/ps7_init.tcl
ps7_init
ps7_post_config
targets -set -nocase -filter {name =~ "*A9*#0"}
dow C:/sanghyeon/computer_system_design/class_experiments_v21/csd_lab/assignment/Debug/assignment.elf
configparams force-mem-access 0
targets -set -nocase -filter {name =~ "*A9*#0"}
con
