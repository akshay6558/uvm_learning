`ifndef AXI_PREDICTOR_SOLUTIONS_SV
`define AXI_PREDICTOR_SOLUTIONS_SV

// The predictor mimics a simple memory.
// It receives write transactions to update its internal state,
// and it predicts the read responses based on that state.
class axi_predictor extends uvm_subscriber #(axi_seq_item);
  `uvm_component_utils(axi_predictor)

  // SOLUTION 1: Declare an analysis port to broadcast the predicted (expected) transaction.
  uvm_analysis_port #(axi_seq_item) expected_ap;

  // Local memory model
  bit [31:0] local_memory [bit[31:0]];

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // SOLUTION 2: Instantiate the analysis port 'expected_ap'
    expected_ap = new("expected_ap", this);
  endfunction

  // SOLUTION 3: Implement the mandatory 'write' function required by uvm_subscriber.
  function void write(axi_seq_item t);
    // If it is a write transaction
    if (t.write_enable) begin
      local_memory[t.addr] = t.wdata;
    end
    // If it is a read transaction
    else begin
      axi_seq_item expected_tx;
      expected_tx = axi_seq_item::type_id::create("expected_tx");

      // Copy control signals
      expected_tx.copy(t);

      // Predict the response based on memory state
      if (local_memory.exists(t.addr)) begin
        expected_tx.rdata = local_memory[t.addr];
        expected_tx.rresp = 0; // OKAY
      end else begin
        expected_tx.rdata = 'h0;
        expected_tx.rresp = 2; // SLVERR
      end

      // Broadcast the expected transaction
      expected_ap.write(expected_tx);
    end
  endfunction

endclass

`endif
