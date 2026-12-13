remove_design -all
set search_path {../lib}
set target_library {lsi_10k.db}
set link_library "* lsi_10k.db"

analyze -format verilog ../rtl/top.v 

elaborate top_module

link 

check_design

current_design top_module

compile_ultra

write_file -f verilog -hier -output top_module_netlist.v


 

