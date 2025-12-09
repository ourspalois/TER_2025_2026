# Set part (pick whatever FPGA you target, e.g. Artix-7)
set_part xc7a35tcsg324-1

# Read RTL
read_verilog ../multiplier.sv
# or: read_verilog [glob ./rtl/*.sv]

# Read constraints
read_xdc constraints.xdc

# Synthesize
synth_design -top Multiplier

# Optional: write synthesized netlist
write_edif -force mlp_top_synth.edf
write_checkpoint -force mlp_top_synth.dcp

# Reports
report_timing_summary   -file timing_summary.rpt
report_utilization      -file utilization.rpt
report_timing -sort_by group -max_paths 10 -file timing_paths.rpt

exit
