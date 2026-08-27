# Prof. Marlon Moraes
# marlon.moraes@pucrs.br

# comando para executar script.tcl
# vivado -mode batch -source my_script.tcl

# DEVICE				# Board	
# xc3s100etq144-4		# Basys 
# xc3s100ecp132-4		# Basys2
# xc3s500efg320-4		# Nexys2
# xc7A100Tcsg324-1		# Nexys4
# XC7A100TCSG324-1		# Nexys A7
# xc7z010clg400-3		# Zybo

set PROJETO divisor_clock_multiplexado
set DEVICE XC7A100TCSG324-1

# Create a new project
create_project -force $PROJETO ./$PROJETO -part $DEVICE

# Add source files
add_files ./divisor_clock.sv
add_files ./$PROJETO.sv
add_files -fileset constrs_1 ./$PROJETO.xdc

# Synthesize the design
synth_design -top $PROJETO

# Implement the design
opt_design
place_design
route_design

# Generate bitstream
write_bitstream -force -file ./$PROJETO.bit

# Close the project
close_project