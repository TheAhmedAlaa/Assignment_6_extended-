package cvg_pkg;
  import config_pkgg::*;
  import alsu_seq_item_pkg::*;
  import uvm_pkg::*;
  import alsu_agent_pkg::*;
  import parameters_pkg::*;
  `include "uvm_macros.svh"
  class alsu_cover_gp extends uvm_component;
    `uvm_component_utils(alsu_cover_gp);
    uvm_analysis_export #(alsu_seq_item) cgp_export;
    uvm_tlm_analysis_fifo #(alsu_seq_item) cgp_fifo;
    alsu_seq_item seq_item;
    //cover groups 
    covergroup cvr_gp;
      A_cp: coverpoint seq_item.A {
        bins A_data_zero = {0};
        bins A_data_max = {MAXPOS};
        bins A_data_min = {MAXNEG};
        bins A_data_default = default;
        bins A_data_walkingones[] = {3'b001, 3'b010, 3'b100} iff (seq_item.red_op_A);
      }

      B_cp: coverpoint seq_item.B {
        bins B_data_zero = {0};
        bins B_data_max = {MAXPOS};
        bins B_data_min = {MAXNEG};
        bins B_data_default = default;
        bins B_data_walkingones[] = {3'b001, 3'b010, 3'b100} iff (~seq_item.red_op_A && seq_item.red_op_B);
      }
      ALSU_cv: coverpoint seq_item.opcode {
        bins Bins_shift[] = {SHIFT, ROTATE};
        bins Bins_arith[] = {ADD, MULT};
        bins Bit_wise[] = {OR, XOR};
        bins add[] = {ADD};
        bins Bins_transition = (OR => XOR => ADD => MULT => SHIFT => ROTATE);
        illegal_bins Bins_invalid = {INVALID_6, INVALID_7};
        bins shift[] = {SHIFT};
        bins non_reduction[] = {SHIFT, ROTATE, ADD, MULT, INVALID_6, INVALID_7};
      }
      Cin_cv: coverpoint seq_item.cin {bins cin_0 = {0}; bins cin_1 = {1};}
      reduction_A_cv: coverpoint seq_item.red_op_A {bins red_op_A_1 = {1};}
      reduction_B_cv: coverpoint seq_item.red_op_B {bins red_op_B_1 = {1};}
      direction_cv: coverpoint seq_item.direction {bins direction_0 = {0}; bins direction_1 = {1};}
      serial_in_cv: coverpoint seq_item.serial_in {bins serial_in_0 = {0}; bins serial_in_1 = {1};}
      cross A_cp, B_cp, ALSU_cv{
        bins MAX_MAX = binsof(ALSU_cv.Bins_arith) && binsof(A_cp.A_data_max) && binsof(B_cp.B_data_max);
        bins MAX_ZERO = binsof(ALSU_cv.Bins_arith) && binsof(A_cp.A_data_max) && binsof(B_cp.B_data_zero);
        bins MAX_MIN = binsof(ALSU_cv.Bins_arith) && binsof(A_cp.A_data_max) && binsof(B_cp.B_data_min);
        bins ZERO_MAX = binsof(ALSU_cv.Bins_arith) && binsof(A_cp.A_data_zero) && binsof(B_cp.B_data_max);
        bins ZERO_ZERO = binsof(ALSU_cv.Bins_arith) && binsof(A_cp.A_data_zero) && binsof(B_cp.B_data_zero);
        bins ZERO_MIN = binsof(ALSU_cv.Bins_arith) && binsof(A_cp.A_data_zero) && binsof(B_cp.B_data_min);
        bins MIN_MAX = binsof(ALSU_cv.Bins_arith) && binsof(A_cp.A_data_min) && binsof(B_cp.B_data_max);
        bins MIN_ZERO = binsof(ALSU_cv.Bins_arith) && binsof(A_cp.A_data_min) && binsof(B_cp.B_data_zero);
        bins MIN_MIN = binsof(ALSU_cv.Bins_arith) && binsof(A_cp.A_data_min) && binsof(B_cp.B_data_min);
        option.cross_auto_bin_max = 0;
      }
      cross ALSU_cv, Cin_cv{
        bins secound_zero = binsof (Cin_cv.cin_0) && binsof (ALSU_cv.add);
        bins secound_one = binsof (Cin_cv.cin_1) && binsof (ALSU_cv.add);
        option.cross_auto_bin_max = 0;
      }
      cross direction_cv, ALSU_cv{
        bins third_zero = binsof (direction_cv.direction_0) && binsof (ALSU_cv.Bins_shift);
        bins third_one = binsof (direction_cv.direction_1) && binsof (ALSU_cv.Bins_shift);
        option.cross_auto_bin_max = 0;
      }
      cross serial_in_cv, ALSU_cv{
        bins fourth_zero = binsof (ALSU_cv.shift) && binsof (serial_in_cv.serial_in_0);
        bins fourth_one = binsof (ALSU_cv.shift) && binsof (serial_in_cv.serial_in_1);
        option.cross_auto_bin_max = 0;
      }
      cross ALSU_cv, A_cp, B_cp{
        bins fifth_zero = binsof (ALSU_cv.Bit_wise) && binsof(
            A_cp.A_data_walkingones[3'b001]
        ) && binsof (B_cp.B_data_zero) ;
        bins fifth_first = binsof (ALSU_cv.Bit_wise) && binsof(
            A_cp.A_data_walkingones[3'b010]
        ) && binsof (B_cp.B_data_zero) ;
        bins fifth_secound = binsof (ALSU_cv.Bit_wise) && binsof(
            A_cp.A_data_walkingones[3'b100]
        ) && binsof (B_cp.B_data_zero) ;
        bins sixth_zero = binsof (ALSU_cv.Bit_wise) && binsof(
            B_cp.B_data_walkingones[3'b001]
        ) && binsof (A_cp.A_data_zero) ;
        bins sixth_one = binsof (ALSU_cv.Bit_wise) && binsof(
            B_cp.B_data_walkingones[3'b010]
        ) && binsof (A_cp.A_data_zero) ;
        bins sixth_two = binsof (ALSU_cv.Bit_wise) && binsof(
            B_cp.B_data_walkingones[3'b100]
        ) && binsof (A_cp.A_data_zero) ;
        option.cross_auto_bin_max = 0;
      }
      cross ALSU_cv, reduction_A_cv, reduction_B_cv{
        bins invalid_reduction_A = binsof(ALSU_cv.non_reduction) && binsof(reduction_A_cv.red_op_A_1);
        bins invalid_reduction_B = binsof(ALSU_cv.non_reduction) && binsof(reduction_B_cv.red_op_B_1);
        option.cross_auto_bin_max = 0;
      }
    endgroup : cvr_gp
    function new(string name = "cgp", uvm_component parent = null);
      super.new(name, parent);
      cvr_gp = new();
    endfunction
    function void build_phase(uvm_phase phase);
      super.build_phase(phase);
      cgp_export = new("cgp_export", this);
      cgp_fifo   = new("cgp_fifo", this);
    endfunction
    function void connect_phase(uvm_phase phase);
      super.connect_phase(phase);
      cgp_export.connect(cgp_fifo.analysis_export);
    endfunction
    task run_phase(uvm_phase phase);
      super.run_phase(phase);
      forever begin
        cgp_fifo.get(seq_item);
        if (~(seq_item.rst || seq_item.bypass_A || seq_item.bypass_B)) begin
          cvr_gp.sample();
        end
      end
    endtask
  endclass

endpackage
