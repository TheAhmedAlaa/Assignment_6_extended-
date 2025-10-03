package alsu_monitor_pkg;
  import uvm_pkg::*;
  `include "uvm_macros.svh"
  import parameters_pkg::*;
  import alsu_seq_item_pkg::*;
  class alsu_monitor extends uvm_monitor;
    `uvm_component_utils(alsu_monitor);
    virtual alsuif alsu_monitor_if;
    alsu_seq_item seq_item;
    uvm_analysis_port #(alsu_seq_item) mon_ap;
    function new(string name = "alsu_monitor", uvm_component parent = null);
      super.new(name, parent);
    endfunction
    function void build_phase(uvm_phase phase);
      super.build_phase(phase);
      mon_ap = new("mon_ap", this);
    endfunction
    task run_phase(uvm_phase phase);
      super.run_phase(phase);
      forever begin
        seq_item = alsu_seq_item::type_id::create("seq_item_alsu");
        @(negedge alsu_monitor_if.clk);
        seq_item.cin       = alsu_monitor_if.cin;
        seq_item.rst       = alsu_monitor_if.rst;
        seq_item.red_op_A  = alsu_monitor_if.red_op_A;
        seq_item.red_op_B  = alsu_monitor_if.red_op_B;
        seq_item.bypass_A  = alsu_monitor_if.bypass_A;
        seq_item.bypass_B  = alsu_monitor_if.bypass_B;
        seq_item.direction = alsu_monitor_if.direction;
        seq_item.serial_in = alsu_monitor_if.serial_in;
        seq_item.opcode    = alsu_monitor_if.opcode;
        seq_item.A         = alsu_monitor_if.A;
        seq_item.B         = alsu_monitor_if.B;
        seq_item.leds      = alsu_monitor_if.leds;
        seq_item.out       = alsu_monitor_if.out;
        mon_ap.write(seq_item);
        `uvm_info("run_phase", seq_item.convert2string(), UVM_HIGH);
      end
    endtask
  endclass

endpackage
