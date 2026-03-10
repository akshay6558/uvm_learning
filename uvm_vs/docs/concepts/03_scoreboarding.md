# Concept 03: UVM Scoreboarding

## What is a Scoreboard?
A scoreboard is the main checking component in a UVM testbench. Its job is to receive transactions from monitors (often from different interfaces or agents), predict the expected behavior, and compare it against the actual behavior of the Design Under Test (DUT).

## Key Characteristics of a Scoreboard
1. **Passive**: Receives transactions via `uvm_analysis_export` and `uvm_tlm_analysis_fifo` mechanisms.
2. **Checking**: Contains the reference model (or logic) to compute the expected outcome.
3. **Reporting**: Uses `uvm_error` or `uvm_info` to report mismatches or successes.
4. **Data Aggregation**: Can listen to multiple monitors (e.g., AXI Master and AXI Slave monitors).

## Receiving Transactions in a Scoreboard

A scoreboard needs a way to receive transactions broadcasted by monitors.

### Method 1: `uvm_analysis_imp` (Implementation Port)
Directly implement a `write` function inside the scoreboard. Useful when there's only one source of transactions, or when you use macro decls for multiple ports.
```systemverilog
// In scoreboard:
uvm_analysis_imp #(axi_seq_item, axi_scoreboard) item_export;

// Must implement the write() function
virtual function void write(axi_seq_item item);
  // Compare item to expected here
endfunction
```

### Method 2: `uvm_tlm_analysis_fifo` (TLM FIFO)
A FIFO that buffers transactions received from an analysis port. Useful when transactions come in asynchronously and you want to process them in a loop inside the `run_phase` using a blocking `get()` call.

```systemverilog
class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // 1. Declare the analysis export (from scoreboard's perspective)
  uvm_analysis_export #(axi_seq_item) m_export;

  // 2. Declare a TLM FIFO to store received items
  uvm_tlm_analysis_fifo #(axi_seq_item) m_fifo;

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // 3. Instantiate both
    m_export = new("m_export", this);
    m_fifo = new("m_fifo", this);
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    // 4. Connect the export to the FIFO's analysis export
    m_export.connect(m_fifo.analysis_export);
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item item;
    forever begin
      // 5. Use blocking get() to retrieve items from the FIFO
      m_fifo.get(item);

      // Perform checking...
      `uvm_info("SCB", $sformatf("Checked item: addr=%0h data=%0h", item.addr, item.wdata), UVM_LOW)
    end
  endtask
endclass
```

## Environment Connectivity
In the `uvm_env` `connect_phase`, you connect the monitor's port to the scoreboard's export:

```systemverilog
function void connect_phase(uvm_phase phase);
  super.connect_phase(phase);
  // connect(source_port.connect(destination_export))
  agent.monitor.item_collected_port.connect(scoreboard.m_export);
endfunction
```
