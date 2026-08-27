##Nexys4


## Nexys A7

set_property -dict { PACKAGE_PIN L16   IOSTANDARD LVCMOS33 } [get_ports { selecao[1] }];
set_property -dict { PACKAGE_PIN J15   IOSTANDARD LVCMOS33 } [get_ports { selecao[0] }];

set_property -dict { PACKAGE_PIN E3   IOSTANDARD LVCMOS33 } 		[get_ports { clk_in }];
create_clock -add -name clock_master -period 10.00 -waveform {0 5} 	[get_ports {clk_in}];



set_property -dict { PACKAGE_PIN H17   IOSTANDARD LVCMOS33 } [get_ports { clk_out }];
