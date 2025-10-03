package alsu_test_pkg;
  import uvm_pkg::*;
  `include "uvm_macros.svh"
  import alsu_env_pkg::*;
  import config_pkgg::*;
  import seq_rand_pkg::*;
  import pkg_config::*;
  import shift_reg_env_pkg::*;
  class alsu_test extends uvm_test;
    `uvm_component_utils(alsu_test)
    alsu_env alsu_env_comp;  //handling env
    alsu_config_obj alsu_config_obj_test;  //handling config
    shift_reg_config shift_reg_config_obj_test;  //handling config
    seq_rand randd;
    shift_reg_env shift_env;
    function new(string name = "alsu_test", uvm_component parent = null);
      super.new(name, parent);
    endfunction
    function void build_phase(uvm_phase phase);
      super.build_phase(phase);
      alsu_env_comp =
          alsu_env::type_id::create("alsu_env_comp", this);  //here we create the component 
      shift_env = shift_reg_env::type_id::create("shift_env", this);
      alsu_config_obj_test = alsu_config_obj::type_id::create("alsu_config_comp", this);
      shift_reg_config_obj_test =
          shift_reg_config::type_id::create("shift_reg_config_obj_test", this);
      randd = seq_rand::type_id::create("randd");
      if (~uvm_config_db#(virtual alsuif)::get(
              this, "", "KEY", alsu_config_obj_test.alsu_config_vif
          ))
        `uvm_fatal("build_phase", "Test -Unable to get into virtual interface");
      if (~uvm_config_db#(virtual shift_reg_if)::get(
              this, "", "KEY", shift_reg_config_obj_test.shift_regif
          ))
        `uvm_fatal("build_phase", "Test -Unable to get into virtual interface");
      uvm_config_db#(alsu_config_obj)::set(this, "*", "KEY", alsu_config_obj_test);
      uvm_config_db#(shift_reg_config)::set(this, "*", "KEY", shift_reg_config_obj_test);
      shift_reg_config_obj_test.is_active = UVM_PASSIVE;
      alsu_config_obj_test.is_active = UVM_ACTIVE;
    endfunction  //new()
    task run_phase(uvm_phase phase);
      super.run_phase(phase);
      phase.raise_objection(this);
      `uvm_info("run_phase", "rannd_begin", UVM_LOW);
      randd.start(alsu_env_comp.agent.sqr);
      `uvm_info("run_phase", "rannd_end", UVM_LOW);
      phase.drop_objection(this);
    endtask
  endclass  //alsu_test
endpackage
