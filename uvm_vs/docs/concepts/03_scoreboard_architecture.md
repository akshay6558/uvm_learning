# Concept 3: Scoreboard Architecture and Coverage

## The Role of the Scoreboard
The Scoreboard is the heart of the checking mechanism in a UVM testbench. Its primary job is to verify that the Device Under Test (DUT) behaved correctly by comparing actual outputs against expected outputs.

### Basic Architecture

A typical Scoreboard has:
1.  **Analysis Exports:** To receive transactions from monitors (e.g., Master Monitor, Slave Monitor).
2.  **Predictor/Reference Model:** Logic to determine what the *expected* output should be based on the input.
3.  **Comparator:** Logic to compare the expected output with the *actual* output from the DUT.

### In-Order vs. Out-of-Order Checking

**In-Order (FIFO-based):**
If transactions come out of the DUT in the exact same order they went in, you can use a FIFO.
1. Predict expected result, push to `expected_fifo`.
2. Receive actual result, pop from `expected_fifo`.
3. Compare actual vs. expected.

**Out-of-Order (Associative Array-based):**
In protocols like AXI, transactions (especially reads or interleaved writes) can complete out of order. A simple FIFO won't work. We use an associative array (hash map).

```systemverilog
// Associative array mapping ID to expected transaction
axi_seq_item expected_array[int];

function void write_master(axi_seq_item item);
  // Store expected result indexed by transaction ID
  expected_array[item.id] = item;
endfunction

function void write_slave(axi_seq_item item);
  // Look up expected result by ID
  if (expected_array.exists(item.id)) begin
    // Compare item with expected_array[item.id]
    // ...
    expected_array.delete(item.id); // Remove matched item
  end else begin
    `uvm_error("SCB", "Received unexpected response ID")
  end
endfunction
```

## The Role of the Coverage Collector
While the Scoreboard checks *correctness*, the Coverage Collector checks *completeness* (did we test everything?).

### Functional Coverage

SystemVerilog provides `covergroup` and `coverpoint` constructs to define what conditions need to be observed during simulation.

```systemverilog
class axi_coverage extends uvm_subscriber #(axi_seq_item);
  axi_seq_item current_item;

  covergroup axi_cg;
    // Cover all possible write enable values
    cp_we: coverpoint current_item.write_enable {
      bins write = {1};
      bins read  = {0};
    }

    // Cover burst lengths
    cp_burst: coverpoint current_item.burst_len {
      bins single = {1};
      bins short  = {[2:4]};
      bins long   = {[5:16]};
    }

    // Cross coverage: did we see all burst lengths for BOTH reads and writes?
    cross_we_burst: cross cp_we, cp_burst;
  endgroup

  function new(string name, uvm_component parent);
    super.new(name, parent);
    axi_cg = new();
  endfunction

  function void write(axi_seq_item t);
    current_item = t;
    axi_cg.sample(); // Trigger coverage collection
  endfunction
endclass
```

*Note: `uvm_subscriber` is a convenience class that already contains a `uvm_analysis_imp` and a pure virtual `write` function, making it perfect for coverage collectors.*