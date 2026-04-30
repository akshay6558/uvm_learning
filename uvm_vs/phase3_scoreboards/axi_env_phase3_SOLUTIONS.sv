class axi_env_phase3 extends uvm_env;
  `uvm_component_utils(axi_env_phase3)

  axi_master_agent master_agent;
  axi_scoreboard   scoreboard;
  axi_subscriber   subscriber;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    master_agent = axi_master_agent::type_id::create("master_agent", this);
    scoreboard   = axi_scoreboard::type_id::create("scoreboard", this);
    subscriber   = axi_subscriber::type_id::create("subscriber", this);
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    // SOLUTION 1: Connect the master agent's monitor analysis port to the scoreboard's item_export
    master_agent.monitor.item_port.connect(scoreboard.item_export);

    // SOLUTION 2: Connect the master agent's monitor analysis port to the subscriber's analysis_export
    master_agent.monitor.item_port.connect(subscriber.analysis_export);
  endfunction
endclass
