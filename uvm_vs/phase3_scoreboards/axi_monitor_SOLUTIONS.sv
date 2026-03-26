//==============================================================================
// File: axi_monitor_SOLUTIONS.sv
// Description: AXI Monitor - Passively observes AXI interface and broadcasts
//              transactions via TLM analysis port. (SOLUTION)
// Phase 3 Practice: Implementing TLM ports and transaction sampling
//==============================================================================

class axi_monitor_SOLUTIONS extends uvm_monitor;
  `uvm_component_utils(axi_monitor_SOLUTIONS)

  //----------------------------------------------------------------------------
  // Virtual Interface
  //----------------------------------------------------------------------------
  virtual axi_if vif;

  //----------------------------------------------------------------------------
  // TODO 1: Declare the TLM Analysis Port
  // Hint: Use uvm_analysis_port parameterized with axi_seq_item
  // Name it 'ap'
  //----------------------------------------------------------------------------
  // SOLUTION:
  uvm_analysis_port #(axi_seq_item) ap;

  //----------------------------------------------------------------------------
  // Constructor
  //----------------------------------------------------------------------------
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  //----------------------------------------------------------------------------
  // Build Phase: Get virtual interface and create analysis port
  //----------------------------------------------------------------------------
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif))
      `uvm_fatal("NOVIF", "Virtual interface not found in monitor!")

    //--------------------------------------------------------------------------
    // TODO 2: Create the analysis port instance
    // Hint: ap = new("ap", this);
    //--------------------------------------------------------------------------
    // SOLUTION:
    ap = new("ap", this);

  endfunction

  //----------------------------------------------------------------------------
  // Run Phase: Main monitoring loop
  //----------------------------------------------------------------------------
  virtual task run_phase(uvm_phase phase);
    axi_seq_item monitored_txn;

    wait_for_reset();

    forever begin
      // Create a new transaction object for each observed transfer
      monitored_txn = axi_seq_item::type_id::create("monitored_txn");

      // Sample the interface
      sample_transaction(monitored_txn);

      //------------------------------------------------------------------------
      // TODO 3: Broadcast the sampled transaction via the analysis port
      // Hint: call the .write() method on your analysis port, passing monitored_txn
      //------------------------------------------------------------------------
      // SOLUTION:
      ap.write(monitored_txn);

      `uvm_info(get_type_name(), $sformatf("Monitored Txn: %s", monitored_txn.convert2string()), UVM_HIGH)
    end
  endtask

  //----------------------------------------------------------------------------
  // Helper Task: Sample a transaction from the AXI interface
  // (Simplified for Phase 3 focus on TLM)
  //----------------------------------------------------------------------------
  task sample_transaction(axi_seq_item txn);
    // Wait for a valid handshake on either read or write channel
    // Note: In a real AXI monitor, this is much more complex, tracking independent channels.
    // For this learning exercise, we assume a simplified, synchronized capture.

    @(posedge vif.clk);
    while (!(vif.awvalid && vif.awready) && !(vif.arvalid && vif.arready)) begin
      @(posedge vif.clk);
    end

    // Capture Write Transaction
    if (vif.awvalid && vif.awready) begin
      txn.write_enable = 1;
      txn.addr = vif.awaddr;

      // Wait for data channel
      while (!(vif.wvalid && vif.wready)) @(posedge vif.clk);
      txn.data = vif.wdata;

      // Wait for response
      while (!(vif.bvalid && vif.bready)) @(posedge vif.clk);
      txn.bresp = vif.bresp;
    end
    // Capture Read Transaction
    else if (vif.arvalid && vif.arready) begin
      txn.write_enable = 0;
      txn.addr = vif.araddr;

      // Wait for read data/response
      while (!(vif.rvalid && vif.rready)) @(posedge vif.clk);
      txn.data = vif.rdata;
      txn.rresp = vif.rresp;
    end
  endtask

  //----------------------------------------------------------------------------
  // Helper: Wait for reset
  //----------------------------------------------------------------------------
  task wait_for_reset();
    wait(vif.rst_n == 0);
    wait(vif.rst_n == 1);
  endtask

endclass

//==============================================================================
// QUESTIONS FOR LEARNING (SOLUTIONS):
//==============================================================================
// Q1: Why must the monitor create a NEW sequence item (`monitored_txn = axi_seq_item::type_id::create(...)`) inside the forever loop?
//     Answer: If a new object isn't created, the monitor will overwrite the same object in memory. Because TLM passes handles (pointers), all connected components (like scoreboards holding onto the item in a FIFO) would suddenly see their stored item's data change. Creating a new object ensures each transaction is unique and immutable once broadcast.
//
// Q2: What is the difference between an `uvm_analysis_port` and a `uvm_seq_item_pull_port` (used in driver)?
//     Answer: An `uvm_analysis_port` is a broadcast port (1-to-many) that is strictly non-blocking. The sender calls `write()` and immediately continues. A `uvm_seq_item_pull_port` is a blocking request-response port (typically 1-to-1) used for active communication where the driver pulls items (`get_next_item`) and signals completion (`item_done`).
//
// Q3: Can an `uvm_analysis_port` be connected to multiple components (e.g., a scoreboard AND a coverage collector)?
//     Answer: Yes! That is the primary advantage of analysis ports. They support 0, 1, or many connections, allowing multiple passive components to observe the same data stream without interfering with each other.
//==============================================================================
