class axi_env extends uvm_env;
  `uvm_component_utils(axi_env)

  // TODO 1: Declare handles for the agent and the scoreboard
  // axi_agent agent;
  // axi_scoreboard scoreboard;

  function new(string name = "axi_env", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 2: Create the agent and scoreboard components
    // agent = axi_agent::type_id::create("agent", this);
    // scoreboard = axi_scoreboard::type_id::create("scoreboard", this);
  endfunction

  virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    // TODO 3: Connect the monitor's analysis port to the scoreboard's export
    // agent.monitor.ap.connect(scoreboard.master_export);
  endfunction

endclass
