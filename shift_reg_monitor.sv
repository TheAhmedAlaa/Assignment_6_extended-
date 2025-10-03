package monitor_pkg;
  import uvm_pkg::*;
  import pkg_config::*;
  import seq_pkg::*;
  import pkg_driver::*;
  `include "uvm_macros.svh"
  class shift_reg_monitor extends uvm_monitor;
    `uvm_component_utils(shift_reg_monitor);
    virtual shift_reg_if shift_regif;
    shift_reg_sequence_item shift_item;
    uvm_analysis_port #(shift_reg_sequence_item) mon_ap;
    function new(string name = "shift_monitor", uvm_component parent = null);
      super.new(name, parent);
    endfunction
    function void build_phase(uvm_phase phase);
      super.build_phase(phase);
      mon_ap = new("mon_ap", this);
    endfunction
    task run_phase(uvm_phase phase);
      super.run_phase(phase);
      forever begin
        shift_item = shift_reg_sequence_item::type_id::create("shift_item");
        #2;
        shift_item.serial_in = shift_regif.serial_in;
        shift_item.direction = shift_regif.direction;
        shift_item.mode = shift_regif.mode;
        shift_item.datain = shift_regif.datain;
        shift_item.dataout = shift_regif.dataout;
        mon_ap.write(shift_item);
        `uvm_info("run_phase", shift_item.convert2string(), UVM_HIGH);
      end

    endtask  //run_phase


  endclass
endpackage
