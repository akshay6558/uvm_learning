//==============================================================================
// File: axi_scoreboard.sv
// Description: Basic Memory Scoreboard for AXI Transactions
// Author: [Your Name]
// Date: [Current Date]
//==============================================================================
//
// LEARNING OBJECTIVES:
// 1. Extend uvm_scoreboard.
// 2. Implement uvm_analysis_imp macros for multiple inputs.
// 3. Create a memory model to predict expected behavior.
// 4. Compare actual vs expected data.
//
//==============================================================================

// Define the imp macros for master and slave ports
`uvm_analysis_imp_decl(_master)
`uvm_analysis_imp_decl(_slave)

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  //----------------------------------------------------------------------------
  // TODO 1: Declare Analysis Implementation Ports
  // We need two ports: one for the master agent's monitor, one for the slave's.
  // Use the macros defined above.
  //----------------------------------------------------------------------------
  // YOUR CODE HERE: Declare master_export and slave_export



  //----------------------------------------------------------------------------
  // Memory Model (Predictor state)
  //----------------------------------------------------------------------------
  bit [31:0] memory [bit[31:0]];

  // Statistics
  int matches = 0;
  int mismatches = 0;

  //----------------------------------------------------------------------------
  // Constructor
  //----------------------------------------------------------------------------
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  //----------------------------------------------------------------------------
  // Build Phase
  //----------------------------------------------------------------------------
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 2: Instantiate the analysis implementation ports
    // YOUR CODE HERE


  endfunction

  //----------------------------------------------------------------------------
  // TODO 3: Implement write_master function
  // This receives transactions driven BY the master TO the DUT.
  // If it's a WRITE, update our memory model.
  //----------------------------------------------------------------------------
  virtual function void write_master(axi_seq_item item);
    // YOUR CODE HERE
    // if write_enable, memory[item.addr] = item.data;


  endfunction

  //----------------------------------------------------------------------------
  // TODO 4: Implement write_slave function
  // This receives the response FROM the slave.
  // If it's a READ response, check if the data matches our memory model.
  //----------------------------------------------------------------------------
  virtual function void write_slave(axi_seq_item item);
    // YOUR CODE HERE
    // if it's a READ response (!item.write_enable):
    //   check if memory exists for that address.
    //   if yes, compare item.rdata to memory[item.addr].
    //     if match, increment matches.
    //     if mismatch, increment mismatches and print error.



  endfunction

  //----------------------------------------------------------------------------
  // Report Phase
  //----------------------------------------------------------------------------
  virtual function void report_phase(uvm_phase phase);
    `uvm_info(get_type_name(),
              $sformatf("\n--- Scoreboard Summary ---\nMatches: %0d\nMismatches: %0d\n--------------------------",
                        matches, mismatches),
              UVM_LOW)
  endfunction

endclass

//==============================================================================
// QUESTIONS FOR LEARNING:
//==============================================================================
// Q1: Why do we use two separate analysis implementations (_master, _slave)?
//     Answer:
//
// Q2: What would happen if we checked read data in write_master instead?
//     Answer:
//==============================================================================
