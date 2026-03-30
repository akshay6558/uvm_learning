//==============================================================================
// File: axi_scoreboard.sv
// Description: AXI Scoreboard - Compares actual vs expected data
// Author: [Your Name]
// Phase: 3 (Scoreboards and Monitors)
//==============================================================================

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  //----------------------------------------------------------------------------
  // TODO 1: Declare TLM Analysis FIFOs
  // Hint: uvm_tlm_analysis_fifo #(transaction_type) fifo_name;
  // Declare two FIFOs: one for master (expected writes) and one for slave (actual reads)
  // Use axi_seq_item as the transaction type.
  //----------------------------------------------------------------------------
  // YOUR CODE HERE (master_fifo and slave_fifo)

  //----------------------------------------------------------------------------
  // TODO 2: Declare the Reference Model
  // Hint: A simple associative array representing memory.
  // Example: bit [31:0] ref_mem [int];
  //----------------------------------------------------------------------------
  // YOUR CODE HERE

  //----------------------------------------------------------------------------
  // Constructor
  //----------------------------------------------------------------------------
  function new(string name = "axi_scoreboard", uvm_component parent);
    super.new(name, parent);
  endfunction

  //----------------------------------------------------------------------------
  // Build Phase
  //----------------------------------------------------------------------------
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    //----------------------------------------------------------------------------
    // TODO 3: Create the FIFOs
    // Hint: fifo_name = new("fifo_name", this);
    //----------------------------------------------------------------------------
    // YOUR CODE HERE (create master_fifo and slave_fifo)

  endfunction

  //----------------------------------------------------------------------------
  // Run Phase - Main Checking Logic
  //----------------------------------------------------------------------------
  virtual task run_phase(uvm_phase phase);
    axi_seq_item expected_tr;
    axi_seq_item actual_tr;

    // Run two infinite loops in parallel to process incoming transactions
    fork
      // Process 1: Handle Expected Data (Master Writes)
      forever begin
        //----------------------------------------------------------------------------
        // TODO 4: Get transaction from the master FIFO
        // Hint: master_fifo.get(expected_tr);
        //----------------------------------------------------------------------------
        // YOUR CODE HERE

        // Update the reference model if it's a write
        // if (expected_tr.write_enable) begin
        //   ref_mem[expected_tr.addr] = expected_tr.data;
        //   `uvm_info(get_type_name(), $sformatf("Stored Expected: Addr=0x%0h, Data=0x%0h", expected_tr.addr, expected_tr.data), UVM_HIGH)
        // end
      end

      // Process 2: Handle Actual Data (Slave Reads) and Compare
      forever begin
        //----------------------------------------------------------------------------
        // TODO 5: Get transaction from the slave FIFO
        // Hint: slave_fifo.get(actual_tr);
        //----------------------------------------------------------------------------
        // YOUR CODE HERE

        // Compare if it's a read response
        // if (!actual_tr.write_enable) begin
        //   if (ref_mem.exists(actual_tr.addr)) begin
        //     //----------------------------------------------------------------------------
        //     // TODO 6: Compare expected vs actual data
        //     // Hint: if (ref_mem[actual_tr.addr] == actual_tr.data) ... else ...
        //     // Use `uvm_info for match, `uvm_error for mismatch
        //     //----------------------------------------------------------------------------
        //     // YOUR CODE HERE
        //   end else begin
        //      `uvm_warning(get_type_name(), $sformatf("Read from uninitialized address 0x%0h", actual_tr.addr))
        //   end
        // end
      end
    join
  endtask
endclass
