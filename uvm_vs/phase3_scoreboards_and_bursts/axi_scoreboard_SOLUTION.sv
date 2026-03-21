//==============================================================================
// File: axi_scoreboard_SOLUTION.sv
// Description: SOLUTION - Basic Memory Scoreboard
// Author: [Your Name]
// Date: [Current Date]
//==============================================================================

// Define the imp macros for master and slave ports
`uvm_analysis_imp_decl(_master)
`uvm_analysis_imp_decl(_slave)

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  //----------------------------------------------------------------------------
  // SOLUTION 1: Declare Analysis Implementation Ports
  //----------------------------------------------------------------------------
  uvm_analysis_imp_master#(axi_seq_item, axi_scoreboard) master_export;
  uvm_analysis_imp_slave#(axi_seq_item, axi_scoreboard) slave_export;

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

    // SOLUTION 2: Instantiate the analysis implementation ports
    master_export = new("master_export", this);
    slave_export  = new("slave_export", this);
  endfunction

  //----------------------------------------------------------------------------
  // SOLUTION 3: Implement write_master function
  // Predict memory state based on writes
  //----------------------------------------------------------------------------
  virtual function void write_master(axi_seq_item item);
    if (item.write_enable == 1) begin
      `uvm_info("SCOREBOARD", $sformatf("Predicting Write: addr=0x%0h, data=0x%0h", item.addr, item.data), UVM_HIGH)
      memory[item.addr] = item.data;
    end
  endfunction

  //----------------------------------------------------------------------------
  // SOLUTION 4: Implement write_slave function
  // Compare read responses against memory model
  //----------------------------------------------------------------------------
  virtual function void write_slave(axi_seq_item item);
    if (item.write_enable == 0) begin // It's a read response
      // First, check if the memory location was written to
      if (memory.exists(item.addr)) begin
        if (memory[item.addr] === item.rdata) begin
          matches++;
          `uvm_info("SCOREBOARD", $sformatf("Match! Addr: 0x%0h, Data: 0x%0h", item.addr, item.rdata), UVM_LOW)
        end else begin
          mismatches++;
          `uvm_error("SCOREBOARD", $sformatf("Mismatch! Addr: 0x%0h. Expected: 0x%0h, Got: 0x%0h",
                                             item.addr, memory[item.addr], item.rdata))
        end
      end else begin
        // If memory doesn't exist, it wasn't written. Assuming uninitialized memory reads as 0
        if (item.rdata === 32'h0) begin
           matches++;
           `uvm_info("SCOREBOARD", $sformatf("Match! Uninitialized Addr: 0x%0h, Data: 0", item.addr), UVM_LOW)
        end else begin
           mismatches++;
           `uvm_error("SCOREBOARD", $sformatf("Mismatch! Uninitialized Addr: 0x%0h. Expected: 0x0, Got: 0x%0h",
                                             item.addr, item.rdata))
        end
      end
    end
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
// QUESTIONS FOR LEARNING (ANSWERS):
//==============================================================================
// Q1: Why do we use two separate analysis implementations (_master, _slave)?
//     Answer: Because the master and slave monitors provide different types of
//             information at different times. The master tells us the *intent*
//             (write request), while the slave tells us the *result* (read response).
//             Separate imps let us handle these streams independently in `write_master` and `write_slave`.
//
// Q2: What would happen if we checked read data in write_master instead?
//     Answer: The master monitor observes the request (address phase). The read data
//             hasn't been provided by the slave yet! We must wait for the read response
//             (which the slave monitor observes) to check the data.
//==============================================================================
