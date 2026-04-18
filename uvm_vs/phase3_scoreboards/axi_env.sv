class axi_env extends uvm_env;
  `uvm_component_utils(axi_env)

  axi_agent        master_agent;
  axi_slave_agent  slave_agent;
  axi_scoreboard   scoreboard; // New!

  function new(string name = "axi_env", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    master_agent = axi_agent::type_id::create("master_agent", this);
    slave_agent  = axi_slave_agent::type_id::create("slave_agent", this);

    // Instantiate the scoreboard
    scoreboard   = axi_scoreboard::type_id::create("scoreboard", this);
  endfunction

  virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    // Connect monitor analysis ports to scoreboard TLM FIFOs
    // Syntax: source_port.connect(destination_export)

    master_agent.monitor.item_collected_port.connect(scoreboard.master_fifo.analysis_export);
    slave_agent.monitor.item_collected_port.connect(scoreboard.slave_fifo.analysis_export);

    // NOTE: The scoreboard uses a uvm_tlm_analysis_fifo, which has a built-in analysis_export.
    // The monitor has a uvm_analysis_port.
  endfunction

endclass
