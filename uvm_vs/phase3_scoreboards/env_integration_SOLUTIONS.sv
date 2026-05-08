//==============================================================================
// File: env_integration_SOLUTIONS.sv
// Description: SOLUTION - Environment Connections
//==============================================================================

class multi_agent_env extends uvm_env;
  `uvm_component_utils(multi_agent_env)

  axi_agent      master_agent;
  axi_slave_agent slave_agent; // Assuming we have a slave agent
  axi_scoreboard scoreboard;
  axi_subscriber subscriber;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    master_agent = axi_agent::type_id::create("master_agent", this);
    slave_agent  = axi_slave_agent::type_id::create("slave_agent", this);
    scoreboard   = axi_scoreboard::type_id::create("scoreboard", this);
    subscriber   = axi_subscriber::type_id::create("subscriber", this);
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    //--------------------------------------------------------------------------
    // TODO 7: Connect monitor to scoreboard export
    //--------------------------------------------------------------------------
    master_agent.monitor.item_port.connect(scoreboard.master_export);
    slave_agent.monitor.item_port.connect(scoreboard.slave_export);

    //--------------------------------------------------------------------------
    // TODO 8: Connect monitor to subscriber
    //--------------------------------------------------------------------------
    master_agent.monitor.item_port.connect(subscriber.analysis_export);

  endfunction
endclass
