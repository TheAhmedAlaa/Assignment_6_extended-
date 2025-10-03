import uvm_pkg::*;
`include "uvm_macros.svh"
import alsu_test_pkg::*;
import config_pkgg::*;
import parameters_pkg::*;
import pkg_config::*;
module top ();
  bit clk;
  initial begin
    clk = 0;
    forever begin
      #10 clk = ~clk;
    end
  end
  alsuif alsuif_ (clk);  //we said that clk is input to the interface
  //now we drive the interface to DUT we didn't use MODPORT as ALSU is .v file not .sv
  ALSU DUT (
      alsuif_.A,
      alsuif_.B,
      alsuif_.cin,
      alsuif_.serial_in,
      alsuif_.red_op_A,
      alsuif_.red_op_B,
      alsuif_.opcode,
      alsuif_.bypass_A,
      alsuif_.bypass_B,
      clk,
      alsuif_.rst,
      alsuif_.direction,
      alsuif_.leds,
      alsuif_.out
  );
  shift_reg_if shift_reg ();
  assign shift_reg.serial_in = DUT.serial_in_reg;
  assign shift_reg.direction = DUT.direction_reg;
  assign shift_reg.mode = DUT.shift_mode;
  assign shift_reg.datain = DUT.shift_datain;
  assign shift_reg.dataout = DUT.out_shift_reg;
  initial begin
    uvm_config_db#(virtual alsuif)::set(null, "uvm_test_top", "KEY", alsuif_);
    uvm_config_db#(virtual shift_reg_if)::set(null, "uvm_test_top", "KEY", shift_reg);
    run_test("alsu_test");  //here we are saying to run the UVM enviroment  
  end
  bind ALSU alsu_SVA sva_instance (
      alsuif_.A,
      alsuif_.B,
      alsuif_.cin,
      alsuif_.serial_in,
      alsuif_.red_op_A,
      alsuif_.red_op_B,
      alsuif_.opcode,
      alsuif_.bypass_A,
      alsuif_.bypass_B,
      clk,
      alsuif_.rst,
      alsuif_.direction,
      alsuif_.leds,
      alsuif_.out
  );
endmodule
