`ifndef AXI_PREDICTOR_SV
`define AXI_PREDICTOR_SV

// The predictor mimics a simple memory.
// It receives write transactions to update its internal state,
// and it predicts the read responses based on that state.
class axi_predictor extends uvm_subscriber #(axi_seq_item);
  `uvm_component_utils(axi_predictor)

  // TODO 1: Declare an analysis port to broadcast the predicted (expected) transaction.
  // The port should carry objects of type 'axi_seq_item' and be named 'expected_ap'.


  // Local memory model
  bit [31:0] local_memory [bit[31:0]];

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 2: Instantiate the analysis port 'expected_ap'

  endfunction

  // TODO 3: Implement the mandatory 'write' function required by uvm_subscriber.
  // Signature: function void write(axi_seq_item t);
  // Inside the function:
  // - If it is a write transaction (t.write_enable == 1):
  //     Save the written data to the local memory at the given address.
  // - If it is a read transaction:
  //     a. Create a new expected transaction (axi_seq_item) using the factory.
  //     b. Copy the input transaction's properties into the expected one (e.g. expected_tx.copy(t)).
  //     c. If the address exists in local_memory, set expected_tx.rdata to the stored data, and rresp to 0.
  //     d. If the address doesn't exist, set expected_tx.rdata to 0, and rresp to 2 (SLVERR).
  //     e. Write the expected transaction out via 'expected_ap'.

endclass

`endif
