package pkg_driver;
  import uvm_pkg::*;
  import seq_pkg::*;
  import pkg_config::*;
  `include "uvm_macros.svh"

  class shift_reg_driver extends uvm_driver #(shift_reg_sequence_item);
    `uvm_component_utils(shift_reg_driver)
    shift_reg_sequence_item seq_item;
    shift_reg_config cfg;
    virtual shift_reg_if shift_regif;
    function new(string name = "shift_reg_driver", uvm_component parent = null);
      super.new(name, parent);
    endfunction
    task run_phase(uvm_phase phase);
      forever begin
        super.run_phase(phase);
        seq_item = shift_reg_sequence_item::type_id::create("seq_item");
        seq_item_port.get_next_item(seq_item);
        shift_regif.serial_in = seq_item.serial_in;
        shift_regif.direction = seq_item.direction;
        shift_regif.mode = seq_item.mode;
        shift_regif.datain = seq_item.datain;
        #2;
        seq_item_port.item_done();
        `uvm_info("run_phase", seq_item.convert2string_stimulus(), UVM_HIGH);
      end
    endtask
  endclass
endpackage
