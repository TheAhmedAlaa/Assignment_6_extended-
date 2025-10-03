package alsu_agent_pkg;
  import uvm_pkg::*;
  import alsu_driver_pkg::*;
  import config_pkgg::*;
  import sequencer_pkg::*;
  import alsu_monitor_pkg::*;
  import alsu_seq_item_pkg::*;
  `include "uvm_macros.svh"
  class alsu_agent extends uvm_agent;
    `uvm_component_utils(alsu_agent)
    alsu_sequencer sqr;
    alsu_driver drv;
    alsu_config_obj cnfg;
    alsu_monitor mon;
    uvm_analysis_port #(alsu_seq_item) agt_ap;
    function new(string name = "alsu_agent", uvm_component parent = null);
      super.new(name, parent);
    endfunction
    function void build_phase(uvm_phase phase);
      super.build_phase(phase);
      agt_ap = new("agt_ap", this);
      if (~uvm_config_db#(alsu_config_obj)::get(this, "", "KEY", cnfg)) begin
        `uvm_fatal("build_phase", "unable to conf");
      end
      if (cnfg.is_active == UVM_ACTIVE) begin
        sqr = alsu_sequencer::type_id::create("sqr", this);
        drv = alsu_driver::type_id::create("drv", this);
        mon = alsu_monitor::type_id::create("mon", this);
      end
    endfunction
    function void connect_phase(uvm_phase phase);
      super.connect_phase(phase);
      drv.alsu_driver_vif = cnfg.alsu_config_vif;
      mon.alsu_monitor_if = cnfg.alsu_config_vif;
      if (cnfg.is_active == UVM_ACTIVE) begin
        drv.seq_item_port.connect(sqr.seq_item_export);
        mon.mon_ap.connect(agt_ap);
      end
    endfunction
  endclass
endpackage
