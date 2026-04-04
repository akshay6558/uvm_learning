# Checkpoint 7: TLM & Predictors - SOLUTIONS

## Conceptual Questions

### 1. What is the primary method called to send data out of a `uvm_analysis_port`?
- **Answer**: `write(transaction)`

### 2. If a component instantiates a standard `uvm_analysis_imp`, what mandatory function MUST be implemented within that component?
- **Answer**: `function void write(transaction_type t);`

### 3. Why must the function implemented for a `uvm_analysis_imp` be non-blocking (i.e., it cannot consume time)?
- **Answer**: Because analysis ports operate in a broadcast, publish/subscribe manner during active simulation. If the subscriber's `write` function consumed time, it would block the publisher (e.g., the monitor) from continuing its work, missing subsequent events on the bus. It executes in zero simulation time.

### 4. What is the role of a Predictor (Reference Model) in a verification environment?
- **Answer**: It mimics the functional behavior of the DUT at a high level. It observes the same inputs as the DUT and calculates/predicts what the output transactions should be, sending those expected transactions to the scoreboard for comparison.

### 5. In which phase do you connect a `uvm_analysis_port` to a `uvm_analysis_imp`?
- **Answer**: `connect_phase`

---
## Practical Task: Predictor Architecture

### 6. Fill in the missing components for the Predictor definition:

```systemverilog
class memory_predictor extends uvm_subscriber #(axi_seq_item);
  `uvm_component_utils(memory_predictor)

  // 1. Declare an analysis port to broadcast the expected output
  // Type should be axi_seq_item. Name it expected_ap.
  // SOLUTION:
  uvm_analysis_port #(axi_seq_item) expected_ap;

  // Local memory model
  bit [31:0] local_mem [bit[31:0]];

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // 2. Instantiate the analysis port
    // SOLUTION:
    expected_ap = new("expected_ap", this);
  endfunction

  // 3. Implement the mandatory function required by uvm_subscriber/imp
  // SOLUTION:
  function void write(axi_seq_item t); begin
    // If it's a write, update local memory
    if (t.write_enable) begin
      local_mem[t.addr] = t.wdata;
    end
    // If it's a read, generate an expected transaction
    else begin
      axi_seq_item expected_tx = axi_seq_item::type_id::create("expected_tx");
      expected_tx.copy(t); // copy address and control

      if (local_mem.exists(t.addr)) begin
        expected_tx.rdata = local_mem[t.addr];
        expected_tx.rresp = 0; // OKAY
      end else begin
        expected_tx.rdata = 'h0;
        expected_tx.rresp = 2; // SLVERR (uninitialized)
      end

      // 4. Broadcast the expected transaction
      // SOLUTION:
      expected_ap.write(expected_tx);
    end
  endfunction
endclass
```