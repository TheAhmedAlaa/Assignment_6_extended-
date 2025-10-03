/*package sb_pkg;
  import config_pkgg::*;
  import alsu_seq_item_pkg::*;
  import uvm_pkg::*;
  import alsu_agent_pkg::*;
  import parameters_pkg::*;
  import seq_rand_pkg::*;
  `include "uvm_macros.svh"
  class alsu_sb extends uvm_scoreboard;
    `uvm_component_utils(alsu_sb);
    uvm_analysis_export #(alsu_seq_item) sb_export;
    uvm_tlm_analysis_fifo #(alsu_seq_item) sb_fifo;
    alsu_seq_item seq_item;
    reg [15:0] leds_ref;
    reg signed [5:0] out_ref;
    int error_count = 0;
    int correct_count = 0;
    opcode_typedef opcode_reg;
    bit signed [2:0] A_reg, B_reg;
    bit signed [1:0] cin_reg;
    logic [50:0] correct_counter, false_counter;
    logic red_op_A_reg, red_op_B_reg, bypass_A_reg, bypass_B_reg, direction_reg, serial_in_reg;
    function new(string name = "scoreboard", uvm_component parent = null);
      super.new(name, parent);
    endfunction
    function void build_phase(uvm_phase phase);
      super.build_phase(phase);
      sb_export = new("sb_export", this);
      sb_fifo   = new("sb_fifo", this);
    endfunction
    function void connect_phase(uvm_phase phase);
      super.connect_phase(phase);
      sb_export.connect(sb_fifo.analysis_export);
    endfunction
    task run_phase(uvm_phase phase);
      super.run_phase(phase);
      forever begin
        sb_fifo.get(seq_item);
        golden_model(seq_item);
        if (seq_item.leds != leds_ref || seq_item.out != out_ref) begin
          `uvm_error("run_phase", $sformatf(
                     "comparason failed,DUT_transaction=%s refrence out=0b%0b refrence leds=0b%0b",
                     seq_item.convert2string(),
                     out_ref,
                     leds_ref
                     ));
          error_count = error_count + 1;
        end else begin
          correct_count = correct_count + 1;
        end
      end
    endtask
    task golden_model(input alsu_seq_item seq_item);
      if (seq_item.rst) begin
        cin_reg = 0;
        red_op_B_reg = 0;
        red_op_A_reg = 0;
        bypass_B_reg = 0;
        bypass_A_reg = 0;
        direction_reg = 0;
        serial_in_reg = 0;
        A_reg = 0;
        B_reg = 0;
        out_ref = 0;
        leds_ref = 0;
        opcode_reg = OR;
      end else begin
        cin_reg = seq_item.cin;
        red_op_A_reg = seq_item.red_op_A;
        red_op_B_reg = seq_item.red_op_B;
        bypass_A_reg = seq_item.bypass_A;
        bypass_B_reg = seq_item.bypass_B;
        direction_reg = seq_item.direction;
        serial_in_reg = seq_item.serial_in;
        opcode_reg = seq_item.opcode;
        A_reg = seq_item.A;
        B_reg = seq_item.B;
        //bypass handling 
        if ( ((red_op_A_reg | red_op_B_reg) && !((opcode_reg == OR) || (opcode_reg == XOR)))
     || (opcode_reg == INVALID_6) || (opcode_reg == INVALID_7) ) begin
          leds_ref = ~leds_ref;
          if (bypass_A_reg && bypass_B_reg && INPUT_PRIORITY == "A") begin
            out_ref = A_reg;
          end else if (bypass_A_reg && bypass_B_reg) begin
            out_ref = B_reg;
          end else if (bypass_A_reg) begin
            out_ref = A_reg;
          end else if (bypass_B_reg) begin
            out_ref = B_reg;
          end else out_ref = 0;
        end else begin
          if (bypass_A_reg && bypass_B_reg && INPUT_PRIORITY == "A") begin
            out_ref = A_reg;
          end else if (bypass_A_reg && bypass_B_reg) begin
            out_ref = B_reg;
          end else if (bypass_A_reg) begin
            out_ref = A_reg;
          end else if (bypass_B_reg) begin
            out_ref = B_reg;
          end else begin
            leds_ref = 0;
            //end of bypass handling
            begin  //Now if no bypass so this opcode operations occure 
                   //first the invalid case if 2. red_op_A or red_op_B are set to high and the opcode is not OR or XOR operation
              case (opcode_reg)
                OR: begin
                  if (red_op_A_reg && red_op_B_reg && INPUT_PRIORITY == "A") begin
                    out_ref = |A_reg;
                  end else if (red_op_A_reg && red_op_B_reg) begin
                    out_ref = |B_reg;
                  end else if (red_op_A_reg) begin
                    out_ref = |A_reg;
                  end else if (red_op_B_reg) begin
                    out_ref = |B_reg;
                  end else out_ref = A_reg | B_reg;
                end
                XOR: begin
                  if (red_op_A_reg && red_op_B_reg && INPUT_PRIORITY == "A") begin
                    out_ref = ^A_reg;
                  end else if (red_op_A_reg && red_op_B_reg) begin
                    out_ref = ^B_reg;
                  end else if (red_op_A_reg) begin
                    out_ref = ^A_reg;
                  end else if (red_op_B_reg) begin
                    out_ref = ^B_reg;
                  end else out_ref = A_reg ^ B_reg;
                end
                ADD: begin

                  if (FULL_ADDER == "ON") begin
                    out_ref = A_reg + B_reg + cin_reg;
                  end else out_ref = A_reg + B_reg;
                end
                MULT: begin
                  out_ref = A_reg * B_reg;
                end
                SHIFT: begin
                  if (direction_reg) begin
                    out_ref = {out_ref[4:0], serial_in_reg};
                  end else out_ref = {serial_in_reg, out_ref[5:1]};
                end
                ROTATE: begin
                  if (direction_reg) begin
                    out_ref = {out_ref[4:0], out_ref[5]};
                  end else out_ref = {out_ref[0], out_ref[5:1]};
                end
              endcase
            end
          end
        end
      end
    endtask
    function void report_phase(uvm_phase phase);
      super.report_phase(phase);
      `uvm_info("report_phase", $sformatf("Total correct:%d", correct_count), UVM_MEDIUM);
      `uvm_info("report_phase", $sformatf("Total false:%d", error_count), UVM_MEDIUM);
    endfunction
  endclass
endpackage
*/