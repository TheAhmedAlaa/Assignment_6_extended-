package alsu_seq_item_pkg;
  import uvm_pkg::*;
  import parameters_pkg::*;
  `include "uvm_macros.svh"
  class alsu_seq_item extends uvm_sequence_item;
    `uvm_object_utils(alsu_seq_item)  //factory 
    rand bit signed [2:0] A, B;  //we want to random
    rand opcode_typedef opcode;
    rand opcode_typedef array[6];
    reg [15:0] leds;
    reg signed [5:0] out;
    rand
    logic
        cin,
        serial_in,
        direction,
        red_op_A,
        red_op_B,
        bypass_A,
        bypass_B,
        rst;  //we want to random 
    function new(string name = "alsu_seq_item");
      super.new(name);
    endfunction
    constraint cons {  //constraints begain 
      rst dist {
        0 := 95,
        1 := 5
      };  //rst has 95% of it to work
      opcode dist {
        OR := 15,
        XOR := 15,
        ADD := 15,
        MULT := 15,
        SHIFT := 15,
        ROTATE := 15,
        INVALID_6 := 5,
        INVALID_7 := 5
      };
      bypass_A dist {
        0 := 95,
        1 := 5
      };
      bypass_B dist {
        0 := 95,
        1 := 5
      };
      if (opcode == ADD || opcode == MULT) {
        A dist {
          MAXPOS := 45,
          MAXNEG := 45,
          ZERO   := 30
        };
        B dist {
          MAXPOS := 45,
          MAXNEG := 45,
          ZERO   := 30
        };
      }  //if opcode is add or mult so it will achive these random values of a,b
      if ((opcode == OR || opcode == XOR) && red_op_A) {
        A dist {
          1 := 10,
          2 := 10,
          4 := 10
        };
        B == 0;
      }
      if ((opcode == OR || opcode == XOR) && red_op_B) {
        B dist {
          1 := 10,
          2 := 10,
          4 := 10
        };
        A == 0;
      }
    }
    constraint array_rand {
      foreach (array[i]) array[i] inside {OR, XOR, ADD, MULT, SHIFT, ROTATE};
      foreach (array[i]) foreach (array[j]) if (i != j) array[i] != array[j];
    }  //end of constraints 
    function string convert2string();
      return $sformatf(
          "%s A=%0d, B=%0d, opcode=%s, cin=0b%0b, serial_in=0b%0b, direction=0b%0b, red_op_A=0b%0b, red_op_B=0b%0b, bypass_A=0b%0b, bypass_B=0b%0b, rst=0b%0b",
          super.convert2string(),
          A,
          B,
          opcode.name(),  //show enum as string
          cin,
          serial_in,
          direction,
          red_op_A,
          red_op_B,
          bypass_A,
          bypass_B,
          rst
      );
    endfunction
    function string convert2string_stimulus();
      return $sformatf(
          "A=%0d, B=%0d, opcode=%s, cin=0b%0b, serial_in=0b%0b, direction=0b%0b, red_op_A=0b%0b, red_op_B=0b%0b, bypass_A=0b%0b, bypass_B=0b%0b, rst=0b%0b",
          A,
          B,
          opcode.name(),
          cin,
          serial_in,
          direction,
          red_op_A,
          red_op_B,
          bypass_A,
          bypass_B,
          rst
      );
    endfunction
  endclass
endpackage
