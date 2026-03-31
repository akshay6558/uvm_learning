// Phase 3: UVM Advanced Components
// Topic: config_db Solution

class env_config;
  int num_agents = 2;
  bit is_active = 1;
endclass

class my_agent extends uvm_agent;
  `uvm_component_utils(my_agent)

  // Configuration object handle
  env_config cfg;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 1: Attempt to get the 'env_config' object from the uvm_config_db.
    //         The field name should be "agent_cfg".
    //         If it fails, issue a fatal error.
    if (!uvm_config_db#(env_config)::get(this, "", "agent_cfg", cfg)) begin
      `uvm_fatal("NO_CFG", "Agent configuration object not found in config_db")
    end
  endfunction
endclass

class my_env extends uvm_env;
  `uvm_component_utils(my_env)

  env_config cfg;
  my_agent agent;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // Create the configuration object
    cfg = new();
    cfg.is_active = 0; // Customize for this environment

    // TODO 2: Set the 'cfg' object into the uvm_config_db so the agent can retrieve it.
    //         Make sure the instance name matches the agent's expected path ("agent_cfg").
    uvm_config_db#(env_config)::set(this, "agent", "agent_cfg", cfg);

    // Create the agent
    agent = my_agent::type_id::create("agent", this);
  endfunction
endclass
