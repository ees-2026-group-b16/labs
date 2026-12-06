set_global_assignment -entity "intel_fpga_pll" -library "lib_intel_fpga_pll" -name IP_TOOL_NAME "altera_pll"
set_global_assignment -entity "intel_fpga_pll" -library "lib_intel_fpga_pll" -name IP_TOOL_VERSION "18.1"
set_global_assignment -entity "intel_fpga_pll" -library "lib_intel_fpga_pll" -name IP_TOOL_ENV "mwpim"
set_global_assignment -library "lib_intel_fpga_pll" -name SPD_FILE [file join $::quartus(sip_path) "intel_fpga_pll.spd"]

set_global_assignment -library "lib_intel_fpga_pll" -name MISC_FILE [file join $::quartus(sip_path) "intel_fpga_pll_sim/intel_fpga_pll.vo"]
