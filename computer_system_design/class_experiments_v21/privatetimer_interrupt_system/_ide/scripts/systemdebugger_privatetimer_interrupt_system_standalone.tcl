# Usage with Vitis IDE:
# In Vitis IDE create a Single Application Debug launch configuration,
# change the debug type to 'Attach to running target' and provide this 
# tcl script in 'Execute Script' option.
# Path of this script: C:\Users\esca\Desktop\computer_system_design\class_experiments_v21\privatetimer_interrupt_system\_ide\scripts\systemdebugger_privatetimer_interrupt_system_standalone.tcl
# 
# 
# Usage with xsct:
# To debug using xsct, launch xsct and run below command
# source C:\Users\esca\Desktop\computer_system_design\class_experiments_v21\privatetimer_interrupt_system\_ide\scripts\systemdebugger_privatetimer_interrupt_system_standalone.tcl
# 
connect -url tcp:127.0.0.1:3121
targets -set -nocase -filter {name =~"APU*"}
rst -system
after 3000
targets -set -filter {jtag_cable_name =~ "Digilent Zed 210248A49B94" && level==0 && jtag_device_ctx=="jsn-Zed-210248A49B94-23727093-0"}
fpga -file C:/Users/esca/Desktop/computer_system_design/class_experiments_v21/privatetimer_interrupt/_ide/bitstream/SoC_wrapper.bit
targets -set -nocase -filter {name =~"APU*"}
loadhw -hw C:/Users/esca/Desktop/computer_system_design/class_experiments_v21/csd_platform/export/csd_platform/hw/SoC_wrapper.xsa -mem-ranges [list {0x40000000 0xbfffffff}] -regs
configparams force-mem-access 1
targets -set -nocase -filter {name =~"APU*"}
source C:/Users/esca/Desktop/computer_system_design/class_experiments_v21/privatetimer_interrupt/_ide/psinit/ps7_init.tcl
ps7_init
ps7_post_config
targets -set -nocase -filter {name =~ "*A9*#0"}
dow C:/Users/esca/Desktop/computer_system_design/class_experiments_v21/privatetimer_interrupt/Debug/privatetimer_interrupt.elf
configparams force-mem-access 0
bpadd -addr &main
