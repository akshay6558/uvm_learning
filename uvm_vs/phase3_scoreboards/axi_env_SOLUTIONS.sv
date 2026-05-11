class axi_env extends uvm_env;
  `uvm_component_utils(axi_env)

  axi_agent      agent;
  axi_scoreboard scoreboard;
  axi_predictor  predictor;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    agent      = axi_agent::type_id::create("agent", this);
    scoreboard = axi_scoreboard::type_id::create("scoreboard", this);
    predictor  = axi_predictor::type_id::create("predictor", this);
  endfunction

  virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    // TODO 1: Connect the monitor's port to the predictor's export
    agent.monitor.item_collected_port.connect(predictor.monitor_export);

    // TODO 2: Connect the monitor's port to the scoreboard's ACTUAL fifo export
    agent.monitor.item_collected_port.connect(scoreboard.act_fifo.analysis_export);

    // TODO 3: Connect the predictor's port to the scoreboard's EXPECTED fifo export
    predictor.pred_port.connect(scoreboard.exp_fifo.analysis_export);

  endfunction
endclass
