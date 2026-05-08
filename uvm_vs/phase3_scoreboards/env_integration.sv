//==============================================================================
// File: env_integration.sv
// Description: Environment - Connects monitor to scoreboard and subscriber
// Author: [Your Name]
// Date: January 20, 2026
//==============================================================================

class multi_agent_env extends uvm_env;
  `uvm_component_utils(multi_agent_env)

  axi_agent      master_agent;
  axi_scoreboard scoreboard;
  axi_subscriber subscriber;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    master_agent = axi_agent::type_id::create("master_agent", this);
    scoreboard   = axi_scoreboard::type_id::create("scoreboard", this);
    subscriber   = axi_subscriber::type_id::create("subscriber", this);
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    //--------------------------------------------------------------------------
    // TODO 7: Connect master_agent's monitor to scoreboard's export
    // Hint: master_agent.monitor.item_port.connect(...)
    //--------------------------------------------------------------------------

    // YOUR CODE HERE


    //--------------------------------------------------------------------------
    // TODO 8: Connect master_agent's monitor to subscriber's analysis_export
    // Hint: The subscriber base class provides an export named 'analysis_export'
    //--------------------------------------------------------------------------

    // YOUR CODE HERE


  endfunction
endclass
