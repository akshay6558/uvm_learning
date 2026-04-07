//==============================================================================
// File: axi_scoreboard.sv
// Description: Practice file for AXI Scoreboard implementation
//==============================================================================

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  //----------------------------------------------------------------------------
  // TODO 1: Declare Analysis Exports/FIFOs
  // We need to receive transactions from the master (expected) and slave (actual)
  // Declare uvm_tlm_analysis_fifo for both
  //----------------------------------------------------------------------------
  // YOUR CODE HERE


  // Reference memory model
  bit [31:0] ref_memory [bit[31:0]];

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    //----------------------------------------------------------------------------
    // TODO 2: Instantiate the FIFOs
    //----------------------------------------------------------------------------
    // YOUR CODE HERE

  endfunction

  virtual task run_phase(uvm_phase phase);
    axi_seq_item exp_item, act_item;

    `uvm_info(get_type_name(), "Scoreboard started", UVM_LOW)

    forever begin
      //----------------------------------------------------------------------------
      // TODO 3: Get items from FIFOs
      // Wait for items to be available in BOTH FIFOs
      //----------------------------------------------------------------------------
      // YOUR CODE HERE



      //----------------------------------------------------------------------------
      // TODO 4: Comparison Logic
      // 1. If it's a write, update ref_memory
      // 2. If it's a read, compare read data with ref_memory
      // 3. Print success/error messages
      //----------------------------------------------------------------------------
      // YOUR CODE HERE



    end
  endtask

  //----------------------------------------------------------------------------
  // Optional: Extract Phase for reporting final stats
  //----------------------------------------------------------------------------
  virtual function void extract_phase(uvm_phase phase);
    super.extract_phase(phase);
    // Print final summary
  endfunction

endclass
