package seq_rand_pkg;
  import uvm_pkg::*;
  import parameters_pkg::*;
  `include "uvm_macros.svh"
  import alsu_seq_item_pkg::*;
  class seq_rand extends uvm_sequence #(alsu_seq_item);
    `uvm_object_utils(seq_rand);
    alsu_seq_item seq_item;
    function new(string name = "seq_rand");
      super.new(name);
    endfunction
    task body;
      seq_item = alsu_seq_item::type_id::create("seq_item_rand");
      repeat (10000) begin
        start_item(seq_item);
        assert (seq_item.randomize());
        finish_item(seq_item);
      end
      repeat (1000) begin
        seq_item.constraint_mode(0);
        seq_item.array_rand.constraint_mode(1);
        start_item(seq_item);
        assert (seq_item.randomize());
        for (int j = 0; j < 6; j++) begin
          seq_item.opcode = seq_item.array[j];
        end
        finish_item(seq_item);
      end
      seq_item = alsu_seq_item::type_id::create("seq_item");
      start_item(seq_item);
      assert (seq_item.randomize());
      seq_item.rst = 0;
      seq_item.bypass_A = 0;
      seq_item.bypass_B = 0;
      seq_item.opcode = OR;
      finish_item(seq_item);
      start_item(seq_item);
      assert (seq_item.randomize());
      seq_item.rst = 0;
      seq_item.bypass_A = 0;
      seq_item.bypass_B = 0;
      seq_item.opcode = XOR;
      finish_item(seq_item);
      start_item(seq_item);
      assert (seq_item.randomize());
      seq_item.rst = 0;
      seq_item.bypass_A = 0;
      seq_item.bypass_B = 0;
      seq_item.opcode = ADD;
      finish_item(seq_item);
      start_item(seq_item);
      assert (seq_item.randomize());
      seq_item.rst = 0;
      seq_item.bypass_A = 0;
      seq_item.bypass_B = 0;
      seq_item.opcode = MULT;
      finish_item(seq_item);
      start_item(seq_item);
      assert (seq_item.randomize());
      seq_item.rst = 0;
      seq_item.bypass_A = 0;
      seq_item.bypass_B = 0;
      seq_item.opcode = SHIFT;
      finish_item(seq_item);
      start_item(seq_item);
      assert (seq_item.randomize());
      seq_item.rst = 0;
      seq_item.bypass_A = 0;
      seq_item.bypass_B = 0;
      seq_item.opcode = ROTATE;
      finish_item(seq_item);
      start_item(seq_item);
      assert (seq_item.randomize());
      seq_item.rst = 0;
      seq_item.bypass_A = 0;
      seq_item.bypass_B = 0;
      seq_item.opcode = ADD;
      finish_item(seq_item);
      #10;
    endtask
  endclass  //seq_rand
endpackage
