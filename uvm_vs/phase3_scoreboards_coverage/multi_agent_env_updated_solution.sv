//==============================================================================
// File: multi_agent_env_updated_solution.sv
// Description: Environment with Multiple Agents + Scoreboard + Coverage
//==============================================================================

class multi_agent_env_updated_solution extends uvm_env;
  `uvm_component_utils(multi_agent_env_updated_solution)

  //----------------------------------------------------------------------------
  // Components
  //----------------------------------------------------------------------------
  axi_agent       master_agent;
  axi_slave_agent slave1_agent;

  // TODO 7: Declare instances of your new scoreboard and coverage collector
  // Name them: m_scoreboard and m_coverage
  axi_scoreboard_solution m_scoreboard;
  axi_coverage_solution   m_coverage;

  //----------------------------------------------------------------------------
  // Constructor
  //----------------------------------------------------------------------------
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  //----------------------------------------------------------------------------
  // Build Phase: Create all components
  //----------------------------------------------------------------------------
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // Create agents
    master_agent = axi_agent::type_id::create("master_agent", this);
    slave1_agent = axi_slave_agent::type_id::create("slave1_agent", this);

    // TODO 8: Create the scoreboard and coverage components using type_id::create
    m_scoreboard = axi_scoreboard_solution::type_id::create("m_scoreboard", this);
    m_coverage   = axi_coverage_solution::type_id::create("m_coverage", this);

    `uvm_info(get_type_name(), "Multi-agent environment updated created", UVM_LOW)
  endfunction

  //----------------------------------------------------------------------------
  // Connect Phase: Connect agents to scoreboard and coverage
  //----------------------------------------------------------------------------
  virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    // TODO 9: Connect the master agent's monitor analysis port to:
    // 1. Scoreboard's m_master_fifo export
    // 2. Coverage collector's analysis_export
    master_agent.monitor.item_collected_port.connect(m_scoreboard.m_master_fifo.analysis_export);
    master_agent.monitor.item_collected_port.connect(m_coverage.analysis_export);

    // TODO 10: Connect the slave agent's monitor analysis port to:
    // 1. Scoreboard's m_slave_fifo export
    slave1_agent.monitor.item_collected_port.connect(m_scoreboard.m_slave_fifo.analysis_export);

  endfunction

  //----------------------------------------------------------------------------
  // End of Elaboration: Print topology
  //----------------------------------------------------------------------------
  virtual function void end_of_elaboration_phase(uvm_phase phase);
    super.end_of_elaboration_phase(phase);
    `uvm_info(get_type_name(), "\n" + this.sprint(), UVM_LOW)
  endfunction

endclass
