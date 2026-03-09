class analysis_env extends uvm_env;
  `uvm_component_utils(analysis_env)

  // Declare Agent handles
  axi_master_agent master_agent;
  axi_slave_agent slave_agent;

  // Declare Analysis Component handles
  axi_scoreboard scoreboard;
  axi_coverage coverage;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // Create Agents
    master_agent = axi_master_agent::type_id::create("master_agent", this);
    slave_agent  = axi_slave_agent::type_id::create("slave_agent", this);

    // Create Scoreboard and Coverage components
    scoreboard = axi_scoreboard::type_id::create("scoreboard", this);
    coverage   = axi_coverage::type_id::create("coverage", this);
  endfunction

  virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    // TODO 1: Connect Master Agent's Monitor Analysis Port to Scoreboard's expected_fifo export
    // master_agent.monitor.ap.connect(scoreboard.expected_fifo.analysis_export);

    // TODO 2: Connect Slave Agent's Monitor Analysis Port to Scoreboard's actual_fifo export
    // slave_agent.monitor.ap.connect(scoreboard.actual_fifo.analysis_export);

    // TODO 3: Connect Master Agent's Monitor Analysis Port to Coverage's analysis_export
    // master_agent.monitor.ap.connect(coverage.analysis_export);
  endfunction

endclass
