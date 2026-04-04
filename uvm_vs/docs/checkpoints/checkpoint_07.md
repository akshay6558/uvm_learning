# Checkpoint 7: TLM & Predictors

## Conceptual Questions

### 1. What is the primary method called to send data out of a `uvm_analysis_port`?
- Your Answer:

### 2. If a component instantiates a standard `uvm_analysis_imp`, what mandatory function MUST be implemented within that component?
- Your Answer:

### 3. Why must the function implemented for a `uvm_analysis_imp` be non-blocking (i.e., it cannot consume time)?
- Your Answer:

### 4. What is the role of a Predictor (Reference Model) in a verification environment?
- Your Answer:

### 5. In which phase do you connect a `uvm_analysis_port` to a `uvm_analysis_imp`?
- Your Answer:

---
## Practical Task: Predictor Architecture

Imagine an AXI Predictor that observes write transactions going into a memory slave. It needs to keep a local associative array to mimic the memory, and then output expected read transactions when a read occurs.

### 6. Fill in the missing components for the Predictor definition:

```systemverilog
class memory_predictor extends uvm_subscriber #(axi_seq_item);
  `uvm_component_utils(memory_predictor)

  // 1. Declare an analysis port to broadcast the expected output
  // Type should be axi_seq_item. Name it expected_ap.
  // YOUR CODE HERE:


  // Local memory model
  bit [31:0] local_mem [bit[31:0]];

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // 2. Instantiate the analysis port
    // YOUR CODE HERE:

  endfunction

  // 3. Implement the mandatory function required by uvm_subscriber/imp
  // YOUR CODE HERE:
  /* signature goes here */ begin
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
      // YOUR CODE HERE:

    end
  endfunction
endclass
```