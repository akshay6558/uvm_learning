# Concept 6: Scoreboards

## What is a Scoreboard?

A **Scoreboard** is the primary verification component in a UVM testbench. It determines whether the DUT is functioning correctly by comparing expected results against actual results.

### Key Components of a Scoreboard:
1. **Receiver:** Analysis Exports/FIFOs to receive transactions from monitors.
2. **Predictor (Reference Model):** A software model that predicts what the DUT *should* do based on the input stimulus.
3. **Comparator:** Logic that compares the expected output from the predictor against the actual output from the DUT.

## Receiving Transactions: Analysis FIFOs

Because transactions from different interfaces might arrive at different times (or out of order), scoreboards usually use `uvm_tlm_analysis_fifo` to buffer incoming transactions.

### How it works:
1. Declare a `uvm_analysis_export` and a `uvm_tlm_analysis_fifo`.
2. Connect the export to the FIFO's internal export in the `connect_phase`.
3. The scoreboard's `run_phase` uses `fifo.get(txn)` to pull transactions out sequentially for processing.

```systemverilog
class my_scoreboard extends uvm_scoreboard;

  // 1. Declare export and FIFO
  uvm_analysis_export #(my_seq_item) mon_export;
  uvm_tlm_analysis_fifo #(my_seq_item) mon_fifo;

  function void build_phase(uvm_phase phase);
    // 2. Instantiate
    mon_export = new("mon_export", this);
    mon_fifo = new("mon_fifo", this);
  endfunction

  function void connect_phase(uvm_phase phase);
    // 3. Connect export to FIFO
    mon_export.connect(mon_fifo.analysis_export);
  endfunction

  task run_phase(uvm_phase phase);
    my_seq_item txn;
    forever begin
      // 4. Get from FIFO and process
      mon_fifo.get(txn);
      // ... prediction and comparison logic ...
    end
  endtask
endclass
```

## Predictor implementation (Memory Map)

For memory or bus protocols like AXI, the predictor often takes the form of a simple associative array acting as a memory map.

```systemverilog
// Reference memory map
bit [31:0] ref_mem [int];

// On Write:
ref_mem[txn.addr] = txn.wdata;

// On Read:
expected_data = ref_mem[txn.addr];
```

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
