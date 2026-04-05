project_new example1 -overwrite

set_global_assignment -name FAMILY MAX10
set_global_assignment -name DEVICE 10M50DAF484C7G 

set_global_assignment -name BDF_FILE example1.bdf
set_global_assignment -name VERILOG_FILE ../verilog/cronometru.v
set_global_assignment -name VERILOG_FILE ../verilog/clk_div.v
set_global_assignment -name VERILOG_FILE ../verilog/bin2bcd.v
set_global_assignment -name VERILOG_FILE ../verilog/hex.v
set_global_assignment -name VERILOG_FILE ../verilog/hex_mng.v
set_global_assignment -name VERILOG_FILE ../verilog/tim_mng.v
set_global_assignment -name VERILOG_FILE ../verilog/testbench.v

set_global_assignment -name SDC_FILE example1.sdc



set_global_assignment -name TOP_LEVEL_ENTITY cronometru
set_location_assignment -to CLOCK_50 PIN_AH10



set_location_assignment PIN_P11 -to CLOCK_50

set_location_assignment PIN_D17 -to rst;

set_location_assignment PIN_B8 -to KEY0



set_location_assignment PIN_C10 -to SW[0]
set_location_assignment PIN_C11 -to SW[1]
set_location_assignment PIN_D12 -to SW[2]


set_location_assignment PIN_F21  -to HEX0[0]
set_location_assignment PIN_E22  -to HEX0[1]
set_location_assignment PIN_E21  -to HEX0[2]
set_location_assignment PIN_C19  -to HEX0[3]
set_location_assignment PIN_C20 -to HEX0[4]
set_location_assignment PIN_D19 -to HEX0[5]
set_location_assignment PIN_E17 -to HEX0[6]

set_location_assignment PIN_B20 -to HEX1[0]
set_location_assignment PIN_A20 -to HEX1[1]
set_location_assignment PIN_B19 -to HEX1[2]
set_location_assignment PIN_A21 -to HEX1[3]
set_location_assignment PIN_B21 -to HEX1[4]
set_location_assignment PIN_C22 -to HEX1[5]
set_location_assignment PIN_B22 -to HEX1[6]

set_location_assignment PIN_C18 -to HEX2[0]
set_location_assignment PIN_D18 -to HEX2[1]
set_location_assignment PIN_E18 -to HEX2[2]
set_location_assignment PIN_B16 -to HEX2[3]
set_location_assignment PIN_A17 -to HEX2[4]
set_location_assignment PIN_A18 -to HEX2[5]
set_location_assignment PIN_B17 -to HEX2[6]

set_location_assignment PIN_C14 -to HEX3[0]
set_location_assignment PIN_E15 -to HEX3[1]
set_location_assignment PIN_C15 -to HEX3[2]
set_location_assignment PIN_C16 -to HEX3[3]
set_location_assignment PIN_E16 -to HEX3[4]
set_location_assignment PIN_D17 -to HEX3[5]
set_location_assignment PIN_C17 -to HEX3[6]



load_package flow
execute_flow -compile

project_close
