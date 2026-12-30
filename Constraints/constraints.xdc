## Clock - 100 MHz
set_property PACKAGE_PIN F14 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -period 10.000 -name sys_clk [get_ports clk]

## Reset
set_property PACKAGE_PIN J2 [get_ports reset]
set_property IOSTANDARD LVCMOS33 [get_ports reset]

## RFID Tag Valid
set_property PACKAGE_PIN R1 [get_ports tag_valid]
set_property IOSTANDARD LVCMOS33 [get_ports tag_valid]

## RFID Tag ID (8-bit)
set_property PACKAGE_PIN K1 [get_ports {tag_id[7]}]
set_property PACKAGE_PIN K2 [get_ports {tag_id[6]}]
set_property PACKAGE_PIN L1 [get_ports {tag_id[5]}]
set_property PACKAGE_PIN M1 [get_ports {tag_id[4]}]
set_property PACKAGE_PIN M2 [get_ports {tag_id[3]}]
set_property PACKAGE_PIN N1 [get_ports {tag_id[2]}]
set_property PACKAGE_PIN N2 [get_ports {tag_id[1]}]
set_property PACKAGE_PIN P1 [get_ports {tag_id[0]}]

set_property IOSTANDARD LVCMOS33 [get_ports {tag_id[*]}]

## Unlock LED
set_property PACKAGE_PIN G2 [get_ports unlock]
set_property IOSTANDARD LVCMOS33 [get_ports unlock]

## Denied LED
set_property PACKAGE_PIN G1 [get_ports denied]
set_property IOSTANDARD LVCMOS33 [get_ports denied]

## State LEDs (3-bit)
set_property PACKAGE_PIN A4 [get_ports {state_led[2]}]
set_property PACKAGE_PIN B4 [get_ports {state_led[1]}]
set_property PACKAGE_PIN A3 [get_ports {state_led[0]}]

set_property IOSTANDARD LVCMOS33 [get_ports {state_led[*]}]
