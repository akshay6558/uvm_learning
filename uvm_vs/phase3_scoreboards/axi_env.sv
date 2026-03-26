//==============================================================================
// File: axi_env.sv
// Description: Environment - Connects the Monitor and Scoreboard
// Phase 3 Practice: Connecting TLM Ports to Exports in connect_phase
//==============================================================================

class axi_env extends uvm_env;
  `uvm_component_utils(axi_env)

  //----------------------------------------------------------------------------
  // Components
  //----------------------------------------------------------------------------
  axi_monitor    monitor;       // Provides the actual data
  axi_scoreboard scoreboard;    // Receives and checks the data

  // Note: For simplicity, we are pretending there is another component
  // called a 'predictor' or 'reference_model' providing expected data.
  // We'll declare its analysis port here to simulate it.
  uvm_analysis_port #(axi_seq_item) predictor_ap;

  //----------------------------------------------------------------------------
  // Constructor
  //----------------------------------------------------------------------------
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  //----------------------------------------------------------------------------
  // Build Phase: Create components
  //----------------------------------------------------------------------------
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // Create the monitor and scoreboard using the UVM factory
    monitor = axi_monitor::type_id::create("monitor", this);
    scoreboard = axi_scoreboard::type_id::create("scoreboard", this);

    // Create the simulated predictor analysis port
    predictor_ap = new("predictor_ap", this);
  endfunction

  //----------------------------------------------------------------------------
  // Connect Phase: Connect TLM Ports to Exports
  //----------------------------------------------------------------------------
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    //--------------------------------------------------------------------------
    // TODO 1: Connect the monitor's analysis port to the scoreboard's actual_fifo export
    // Hint: <sender_instance>.<port_name>.connect(<receiver_instance>.<fifo_name>.analysis_export)
    //--------------------------------------------------------------------------
    // YOUR CODE HERE


    //--------------------------------------------------------------------------
    // TODO 2: Connect the simulated predictor's analysis port to the scoreboard's expected_fifo export
    // Hint: predictor_ap.connect( ... )
    //--------------------------------------------------------------------------
    // YOUR CODE HERE

  endfunction

endclass

//==============================================================================
// QUESTIONS FOR LEARNING:
//==============================================================================
// Q1: Why do we make TLM connections in `connect_phase` and not `build_phase`?
//     Answer:
//
// Q2: When connecting `monitor.ap` to `scoreboard.actual_fifo.analysis_export`, the scoreboard receives a transaction. When does the scoreboard's `actual_fifo` actually get created?
//     Answer:
//==============================================================================
