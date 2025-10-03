package seq_pkg;
  import uvm_pkg::*;
  import pkg_config::*;
  `include "uvm_macros.svh"
  typedef enum {
    SHIFT,
    ROTATE
  } mode_e;
  typedef enum {
    RIGHT,
    LEFT
  } direction_e;
  class shift_reg_sequence_item extends uvm_sequence_item;
    `uvm_object_utils(shift_reg_sequence_item)
    rand logic serial_in, direction, mode;
    rand logic [5:0] datain;
    logic [5:0] dataout;
    function new(string name = "shift_req_seq_item");
      super.new(name);
    endfunction
    function string convert2string();
      return $sformatf(
          "serial_in=0b%0b,direction=0b%0b,mode=0b%0b,datain=0b%0b,dataout=0b%0b",
          super.convert2string(),
          serial_in,
          direction,
          mode,
          datain,
          dataout
      );
    endfunction
    function string convert2string_stimulus();
      return $sformatf(
          "serial_in=0b%0b,direction=0b%0b,mode=0b%0b,datain=0b%0b,dataout=0b%0b",
          serial_in,
          direction,
          mode,
          datain,
          dataout
      );
    endfunction
  endclass
  class shift_reg_sequence_rand extends uvm_sequence #(shift_reg_sequence_item);
    `uvm_object_utils(shift_reg_sequence_rand);
    shift_reg_sequence_item rand_seq_item;
    function new(string name = "Shift_reg_seq_rand");
      super.new(name);
    endfunction
    task body;
      rand_seq_item = shift_reg_sequence_item::type_id::create("rand_seq_item");
      repeat (1000) begin
        start_item(rand_seq_item);
        assert (rand_seq_item.randomize());
        finish_item(rand_seq_item);
      end
    endtask
  endclass
  class shift_reg_sequencer extends uvm_sequencer #(shift_reg_sequence_item);
    `uvm_component_utils(shift_reg_sequencer)
    function new(string name = "shift_reg_sequencer", uvm_component parent = null);
      super.new(name, parent);
    endfunction

  endclass
endpackage
