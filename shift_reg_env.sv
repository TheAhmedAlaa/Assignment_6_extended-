////////////////////////////////////////////////////////////////////////////////
// Author: Kareem Waseem
// Course: Digital Verification using SV & UVM
//
// Description: UVM Example
// 
////////////////////////////////////////////////////////////////////////////////
package shift_reg_env_pkg;
  import uvm_pkg::*;
  import pkg_config::*;
  import pkg_driver::*;
  import pkg_score_::*;
  import agent_pkg::*;
  import cvg_pkg__::*;
  `include "uvm_macros.svh"
  class shift_reg_env extends uvm_env;
    // Example 1
    // Do the essentials (factory register & Constructor)
    `uvm_component_utils(shift_reg_env)
    shift_reg_agent agent;
    shift_reg_scoreboard sb;
    shift_reg_coverage cov;
    function new(string name = "shift_reg_test", uvm_component parent = null);
      super.new(name, parent);
    endfunction
    // Example 2
    // Build the driver in the build phase
    function void build_phase(uvm_phase phase);
      super.build_phase(phase);
      sb = shift_reg_scoreboard::type_id::create("sb", this);
      cov = shift_reg_coverage::type_id::create("cov", this);
      agent = shift_reg_agent::type_id::create("agent", this);
    endfunction : build_phase
    function void connect_phase(uvm_phase phase);
      super.connect_phase(phase);
      agent.agt_ap.connect(sb.sb_export);
      agent.agt_ap.connect(cov.cov_export);

    endfunction
  endclass

endpackage
