class multi_agent_env extends uvm_env;
  `uvm_component_utils(multi_agent_env)

  axi_master_agent master_agent;
  axi_slave_agent  slave_agent1;
  axi_scoreboard   scoreboard;

  // Configuration objects
  axi_agent_config master_cfg;
  axi_agent_config slave_cfg;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    master_agent = axi_master_agent::type_id::create("master_agent", this);
    slave_agent1 = axi_slave_agent::type_id::create("slave_agent1", this);
    scoreboard   = axi_scoreboard::type_id::create("scoreboard", this);

    master_cfg = axi_agent_config::type_id::create("master_cfg");
    slave_cfg  = axi_agent_config::type_id::create("slave_cfg");

    // SOLUTION 5: Configure the slave agent to be ACTIVE
    slave_cfg.is_active = UVM_ACTIVE;
    master_cfg.is_active = UVM_ACTIVE; // Master usually active

    // SOLUTION 6: Pass the configuration objects to the respective agents using config_db
    uvm_config_db#(axi_agent_config)::set(this, "master_agent", "agent_cfg", master_cfg);
    uvm_config_db#(axi_agent_config)::set(this, "slave_agent1", "agent_cfg", slave_cfg);

  endfunction

  virtual function void connect_phase(uvm_phase phase);
      super.connect_phase(phase);

      // Connect agent monitors to scoreboard analysis exports
      master_agent.monitor.item_collected_port.connect(scoreboard.master_export);
      slave_agent1.monitor.item_collected_port.connect(scoreboard.slave_export);
  endfunction

endclass
