//==============================================================================
// MODULE: AXI Scoreboard (Practice)
//==============================================================================
// DESCRIPTION:
// Practice file for implementing a UVM scoreboard.
// The scoreboard receives transactions from monitors and verifies data integrity.
//==============================================================================

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  //----------------------------------------------------------------------------
  // TODO 1: Declare Analysis Exports / FIFOs
  // Declare a uvm_tlm_analysis_fifo to receive transactions from the monitor.
  // Parameterize it with axi_seq_item. Name it 'item_collected_export'.
  //----------------------------------------------------------------------------
  // YOUR CODE HERE


  // Reference memory model (simple associative array)
  bit [31:0] ref_mem [int];

  //----------------------------------------------------------------------------
  // Constructor
  //----------------------------------------------------------------------------
  function new(string name = "axi_scoreboard", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  //----------------------------------------------------------------------------
  // TODO 2: Build Phase
  // Instantiate the TLM analysis FIFO.
  //----------------------------------------------------------------------------
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // YOUR CODE HERE


  endfunction

  //----------------------------------------------------------------------------
  // TODO 3: Run Phase
  // 1. Create a forever loop.
  // 2. Use the 'get' method of the FIFO to retrieve the next transaction.
  // 3. If it's a WRITE transaction, update 'ref_mem' with the data.
  // 4. If it's a READ transaction, compare the read data against 'ref_mem'.
  //    Report UVM_ERROR on mismatch, UVM_INFO on match.
  //----------------------------------------------------------------------------
  virtual task run_phase(uvm_phase phase);
    axi_seq_item item;

    forever begin
      // YOUR CODE HERE
      // 1. Get transaction from FIFO
      // 2. Check if write or read
      // 3. Update memory model OR compare data


    end
  endtask

endclass
