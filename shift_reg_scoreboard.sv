package pkg_score_;
  import uvm_pkg::*;
  import pkg_config::*;
  import seq_pkg::*;
  `include "uvm_macros.svh"
  class shift_reg_scoreboard extends uvm_scoreboard;
    `uvm_component_utils(shift_reg_scoreboard);
    uvm_analysis_export #(shift_reg_sequence_item) sb_export;  //exporting from the DUT
    uvm_tlm_analysis_fifo #(shift_reg_sequence_item) sb_fifo;
    shift_reg_sequence_item seq_item;
    logic [5:0] out_ref;
    int error_count = 0;
    int correct_count = 0;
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
        if (seq_item.dataout != out_ref) begin
          `uvm_error("run_phase", $sformatf(
                     "comparason failed,DUT_transaction=%s refrence out=0b%0b",
                     seq_item.convert2string(),
                     out_ref
                     ));
          error_count = error_count + 1;
        end else begin
          correct_count = correct_count + 1;
        end
      end
    endtask
    task golden_model(input shift_reg_sequence_item seq_item);
      if (seq_item.mode)  // rotate
        if (seq_item.direction)  // left
          out_ref = {seq_item.datain[4:0], seq_item.datain[5]};
        else out_ref = {seq_item.datain[0], seq_item.datain[5:1]};
      else  // shift
      if (seq_item.direction)  // left
        out_ref = {seq_item.datain[4:0], seq_item.serial_in};
      else out_ref = {seq_item.serial_in, seq_item.datain[5:1]};
    endtask
  endclass
endpackage
