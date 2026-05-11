# Concept 5: TLM Analysis Ports and Exports

## What is TLM?
TLM stands for **Transaction Level Modeling**. In UVM, it is the standard mechanism used to pass transactions (like our `axi_seq_item`) between different components.

## Analysis Ports
An **Analysis Port** (`uvm_analysis_port`) is used to broadcast transactions to any number of connected listeners (subscribers).
- It is a "one-to-many" connection.
- The component that has the analysis port *writes* data to it.
- E.g., A Monitor observes the bus, creates a transaction, and writes it to its analysis port.

```systemverilog
// Inside the Monitor
uvm_analysis_port #(axi_seq_item) item_collected_port;

// Later, when data is collected:
item_collected_port.write(trans);
```

## Analysis Exports and IMPs
An **Analysis Export** (`uvm_analysis_export`) or **Analysis IMP** (`uvm_analysis_imp`) is the receiving end.
- A component with an `imp` must implement a `write()` method.
- When the monitor calls `port.write(trans)`, UVM automatically calls the `write(trans)` method in every connected component.

```systemverilog
// Inside a Subscriber (like a Predictor)
`uvm_analysis_imp_decl(_monitor)
uvm_analysis_imp_monitor #(axi_seq_item, axi_predictor) monitor_export;

// The required write method:
virtual function void write_monitor(axi_seq_item t);
  // Process the received transaction
endfunction
```

## uvm_tlm_analysis_fifo
Sometimes, a scoreboard might receive expected transactions from a predictor and actual transactions from a monitor at different times.
A `uvm_tlm_analysis_fifo` is often used to queue up these transactions until the scoreboard is ready to compare them.

```systemverilog
// Inside Scoreboard
uvm_tlm_analysis_fifo #(axi_seq_item) exp_fifo;
uvm_tlm_analysis_fifo #(axi_seq_item) act_fifo;

// Connecting in Env
predictor.pred_port.connect(scoreboard.exp_fifo.analysis_export);
monitor.mon_port.connect(scoreboard.act_fifo.analysis_export);
```