# Concept 4: Coverage and Subscribers

## Role of the Subscriber

A `uvm_subscriber` is a lightweight component explicitly designed to receive transactions via an analysis port and perform passive operations, usually functional coverage collection or logging. It is identical to a regular component but comes with a pre-built `uvm_analysis_imp` and a required `write()` function.

```mermaid
graph TD
    A[Monitor] -->|Analysis Port Broadcast| B(Coverage Subscriber)
    B -->|write(t)| C{Coverage Group}
    C -->|Update Bins| D[Coverage Database]
```

## Functional Coverage in SystemVerilog

Coverage in UVM is typically implemented using SystemVerilog `covergroup` constructs inside a UVM component class. A `covergroup` samples variables at specific events (usually when `write()` is called) to ensure that all necessary conditions (e.g., all AXI burst types, all response codes) have been exercised by the testbench.

```systemverilog
class axi_coverage extends uvm_subscriber #(axi_seq_item);

  // The transaction object we want to cover
  axi_seq_item cov_txn;

  // The SystemVerilog Coverage Group
  covergroup axi_cg;
    option.per_instance = 1;

    // Coverpoints for specific fields
    cp_resp: coverpoint cov_txn.bresp {
      bins okay  = {2'b00};
      bins exok  = {2'b01};
      bins slverr= {2'b10};
      bins decerr= {2'b11};
    }
  endgroup

  // Constructor
  function new(string name, uvm_component parent);
    super.new(name, parent);
    axi_cg = new(); // Instantiate the covergroup
  endfunction

  // The required write function implementation from uvm_subscriber
  virtual function void write(axi_seq_item t);
    // Copy the transaction for coverage
    $cast(cov_txn, t.clone());
    // Trigger the sampling event
    axi_cg.sample();
  endfunction

endclass
```

## Why use `uvm_subscriber` instead of a plain `uvm_component`?

A plain `uvm_component` requires manually declaring a `uvm_analysis_imp` and implementing the `write()` function. The `uvm_subscriber` base class provides the `analysis_export` automatically and declares the `write` function as pure virtual, forcing you to implement it. It reduces boilerplate code when you only need to receive data.
