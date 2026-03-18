# Concept 3: Functional Coverage Basics

## What is Functional Coverage?

In verification, **Functional Coverage** answers the question: "Have we tested everything we *intended* to test according to the test plan?"

It is distinct from **Code Coverage** (which measures which lines of RTL code were executed). Functional coverage is based on the design specification, defining what "interesting scenarios" need to be generated and checking if they actually happened.

### Key Components:
1. **`uvm_subscriber`:** A special UVM component that receives transactions from a monitor (via an analysis port) and samples coverage.
2. **`covergroup`:** A SystemVerilog construct that encapsulates what needs to be measured.
3. **`coverpoint`:** A specific variable or expression inside a `covergroup` to track (e.g., "address range", "burst type").
4. **`bins`:** The possible values a `coverpoint` can take (e.g., "low addresses", "high addresses").
5. **`cross`:** A combination of two or more `coverpoint`s to track joint occurrences (e.g., "Write transaction AND INCR burst").

## Coverage Implementation in UVM

A typical coverage collector extends `uvm_subscriber`.

1.  **Define the Covergroup:** Inside the class, you declare one or more `covergroup`s.
2.  **Instantiate the Covergroup:** In the `new` function, you instantiate the covergroup (e.g., `cg_axi_trans = new();`).
3.  **Implement `write()`:** The subscriber *must* implement the `write(T t)` function. This function receives the transaction broadcast by the monitor.
4.  **Sample Data:** Inside `write()`, you assign the transaction data to local variables (if needed) and call `cg_axi_trans.sample()`.

## AXI Protocol Coverage Considerations

For an AXI interface, you generally want to cover:

*   **Transaction Types:** Reads vs. Writes.
*   **Burst Types (`awburst`/`arburst`):** FIXED, INCR, WRAP.
*   **Burst Sizes (`awsize`/`arsize`):** 1 byte, 2 bytes, 4 bytes, 8 bytes, etc.
*   **Burst Lengths (`awlen`/`arlen`):** Short bursts, long bursts, max length bursts.
*   **Address Alignment:** Aligned vs. unaligned transfers.
*   **Response Types (`bresp`/`rresp`):** OKAY, EXOKAY, SLVERR, DECERR.
*   **Cross Coverage:** Are we testing all burst types *with* all burst sizes?

## Example Flow:

```systemverilog
class my_coverage_collector extends uvm_subscriber #(axi_seq_item);
  `uvm_component_utils(my_coverage_collector)

  axi_seq_item m_item; // Local copy for sampling

  covergroup cg_axi_basic;
    // Cover transaction type
    cp_type: coverpoint m_item.write_enable {
      bins write = {1};
      bins read  = {0};
    }

    // Cover burst lengths
    cp_length: coverpoint m_item.len {
      bins single = {0};
      bins short_burst = {[1:3]};
      bins long_burst  = {[4:14]};
      bins max_burst   = {15};
    }

    // Cross coverage: did we see writes and reads of all lengths?
    cx_type_len: cross cp_type, cp_length;
  endgroup

  function new(string name, uvm_component parent);
    super.new(name, parent);
    cg_axi_basic = new(); // Must create the covergroup
  endfunction

  // This function is automatically called when the monitor broadcasts
  function void write(axi_seq_item t);
    m_item = t;          // Save transaction to local variable
    cg_axi_basic.sample(); // Trigger coverage sampling
  endfunction
endclass
```

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
