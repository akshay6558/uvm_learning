# Concept 3: Scoreboards and TLM Communication

## What is a uvm_scoreboard?

A `uvm_scoreboard` is a component that verifies the functional correctness of the Design Under Test (DUT). It receives transactions from monitors, determines the expected behavior, and compares it against the actual output of the DUT.

### Key Responsibilities:
1. **Predict:** Calculate the expected output based on inputs.
2. **Compare:** Check if the actual output matches the expected output.
3. **Report:** Issue errors (`uvm_error`) or warnings if mismatches occur.

## TLM Connections

To receive data from a monitor's `uvm_analysis_port`, the scoreboard must provide an *implementation* port: `uvm_analysis_imp`.

### The Connection Rule:
- Port (`uvm_analysis_port`): The component *sending* the data.
- Imp (`uvm_analysis_imp`): The component *receiving* the data and providing the implementation of the `write()` function.
- Export (`uvm_analysis_export`): Used to pass connections through hierarchy (e.g., from an agent to the environment).

## Implementing the write() Function

When you use `uvm_analysis_imp`, the scoreboard *must* implement a function named `write`.

```systemverilog
class my_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(my_scoreboard)

  // 1. Declare the imp port (must parameterize with item type AND scoreboard type)
  uvm_analysis_imp #(my_item, my_scoreboard) item_export;

  // 2. Build phase
  function void build_phase(uvm_phase phase);
    item_export = new("item_export", this);
  endfunction

  // 3. Implement write function
  function void write(my_item item);
    // Compare logic here
  endfunction
endclass
```

## Handling Multiple Connections

If a scoreboard needs to receive transactions from multiple monitors (e.g., input monitor and output monitor), it cannot use two `uvm_analysis_imp` ports because both would require a function named `write()`, causing a compilation error.

### Solution: `uvm_tlm_analysis_fifo`
Instead of using `uvm_analysis_imp` directly, the scoreboard can use `uvm_tlm_analysis_fifo`. The FIFO has its own `analysis_export` to receive data, and the scoreboard can pull data from the FIFO using a blocking `get()` task in the `run_phase`.

```systemverilog
// In scoreboard:
uvm_tlm_analysis_fifo #(my_item) in_fifo;
uvm_tlm_analysis_fifo #(my_item) out_fifo;

task run_phase(uvm_phase phase);
  my_item in_item, out_item;
  forever begin
    // Get from FIFOs
    in_fifo.get(in_item);
    out_fifo.get(out_item);
    // Compare
  end
endtask
```
