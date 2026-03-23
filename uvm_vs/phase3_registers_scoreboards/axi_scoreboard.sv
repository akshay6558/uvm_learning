//==============================================================================
// File: axi_scoreboard.sv
// Description: UVM Scoreboard for verifying memory accesses
// Author: [Your Name]
// Date: Current Day
//==============================================================================

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  //----------------------------------------------------------------------------
  // TLM Ports and FIFOs
  //----------------------------------------------------------------------------

  // TODO 1: Declare the analysis exports
  // Hint: uvm_analysis_export #(axi_seq_item) master_export;


  // TODO 2: Declare the analysis FIFOs
  // Hint: uvm_tlm_analysis_fifo #(axi_seq_item) master_fifo;


  //----------------------------------------------------------------------------
  // Predictor Memory (Associative Array)
  //----------------------------------------------------------------------------

  // TODO 3: Declare the associative array to act as the reference model
  // Hint: bit [31:0] ref_mem [int];


  //----------------------------------------------------------------------------
  // Component setup
  //----------------------------------------------------------------------------

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 4: Instantiate the exports and FIFOs
    // Hint: master_export = new("master_export", this);
    //       master_fifo = new("master_fifo", this);

  endfunction

  virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    // TODO 5: Connect exports to FIFOs
    // Hint: master_export.connect(master_fifo.analysis_export);

  endfunction

  //----------------------------------------------------------------------------
  // Main Checking Loop
  //----------------------------------------------------------------------------

  virtual task run_phase(uvm_phase phase);
    axi_seq_item item;

    super.run_phase(phase);

    forever begin
      // TODO 6: Get the item from the FIFO
      // Hint: master_fifo.get(item);


      // TODO 7: Implement predictor and comparator logic
      // - If write_enable == 1: store data in ref_mem at item.addr
      // - If write_enable == 0: check if ref_mem has the addr.
      //     - If yes, compare ref_mem[item.addr] with item.rdata
      //     - If mismatch, use `uvm_error`
      //     - If match, use `uvm_info`

      // YOUR CODE HERE


    end
  endtask

endclass