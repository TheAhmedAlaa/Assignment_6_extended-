package alsu_env_pkg;
  import uvm_pkg::*;
  import alsu_driver_pkg::*;
  import config_pkgg::*;
  import sequencer_pkg::*;
  import alsu_monitor_pkg::*;
  import alsu_seq_item_pkg::*;
  import alsu_agent_pkg::*;
  import sb_pkg::*;
  import cvg_pkg::*;
  `include "uvm_macros.svh"
  class alsu_env extends uvm_env;
    `uvm_component_utils(alsu_env)
    alsu_agent agent;
    //alsu_sb sb;
    alsu_cover_gp cgp;
    alsu_seq_item seq_item;
    function new(string name = "alsu_env", uvm_component parent = null);
      super.new(name, parent);
    endfunction  //new()
    function void build_phase(uvm_phase phase);
      super.build_phase(phase);
      agent = alsu_agent::type_id::create("agent", this);
     // sb = alsu_sb::type_id::create("sb", this);
      cgp = alsu_cover_gp::type_id::create("cgp", this);
    endfunction
    function void connect_phase(uvm_phase phase);
      super.connect_phase(phase);
      //agent.agt_ap.connect(sb.sb_export);  // in env we connect sb to agent 
      agent.agt_ap.connect(cgp.cgp_export);  // we also need to connect cover_group to agent 
    endfunction
  endclass  //alsu_env extends uvm_env
endpackage
