`ifndef AXI_ENV_SOLUTION_SV
`define AXI_ENV_SOLUTION_SV

class axi_env extends uvm_env;
  `uvm_component_utils(axi_env)

  // Sub-components
  axi_agent master_agent;
  axi_slave_agent slave_agent;
  axi_scoreboard scoreboard;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // Instantiate agents and scoreboard
    master_agent = axi_agent::type_id::create("master_agent", this);
    slave_agent  = axi_slave_agent::type_id::create("slave_agent", this);
    scoreboard   = axi_scoreboard::type_id::create("scoreboard", this);
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    // TODO 1: Connect the master agent's monitor analysis port
    // to the scoreboard's master export
    // -------------------------------------------------------------------------
    master_agent.monitor.item_collected_port.connect(scoreboard.master_export);
    // -------------------------------------------------------------------------

    // TODO 2: Connect the slave agent's monitor analysis port
    // to the scoreboard's slave export
    // -------------------------------------------------------------------------
    slave_agent.monitor.item_collected_port.connect(scoreboard.slave_export);
    // -------------------------------------------------------------------------
  endfunction
endclass

`endif
