import parameters_pkg::*;
interface alsuif (
    clk
);
  input clk;
  logic cin, rst, red_op_A, red_op_B, bypass_A, bypass_B, direction, serial_in;
  opcode_typedef opcode;
  logic signed [2:0] A, B;
  reg [15:0] leds;
  reg signed [5:0] out;
endinterface
