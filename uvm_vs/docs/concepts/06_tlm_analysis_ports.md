# Concept 6: TLM Analysis Ports

## What is TLM?
TLM stands for **Transaction Level Modeling**. In UVM, it refers to the standard set of ports and interfaces used for communication between components. It abstracts away the pin-level wiggling and focuses on sending complete objects (transactions).

## The Need for Analysis Ports
Normally, TLM ports (like the sequence-sequencer-driver connection) are 1-to-1 and point-to-point.

However, verification often requires a **broadcast** model:
-   An input monitor needs to send the transaction it saw to the coverage collector *and* the predictor.
-   The monitor shouldn't care who is listening, or if anyone is listening at all. It just shouts "I saw this!".

This is where **Analysis Ports** come in. They implement a 1-to-many publish/subscribe pattern.

## The Players

### 1. `uvm_analysis_port` (The Publisher/Broadcaster)
-   Usually instantiated in Monitors or Predictors.
-   Provides the `write(transaction)` method.
-   When `write()` is called, it loops through all connected subscribers and calls *their* `write()` method.
-   If nothing is connected, it does nothing (no error).

### 2. `uvm_analysis_imp` (The Subscriber/Receiver)
-   Usually instantiated in Scoreboards, Coverage Collectors, or Predictors.
-   When you declare an `imp`, your component **MUST** implement a function called `write(transaction)`.
-   This `write()` function executes in zero time (it's a function, not a task) and must not block.

### 3. `uvm_tlm_analysis_fifo` (The Buffer)
-   What happens if a subscriber (like a scoreboard) needs to process the transaction in a task (taking time)? It can't use a standard `imp` because `write` cannot block.
-   A `uvm_tlm_analysis_fifo` acts as a middleman. It provides an `analysis_export` to connect to the broadcaster. When a transaction arrives, the FIFO stores it.
-   The component (e.g., scoreboard) can then use blocking methods like `get()` to pull transactions out of the FIFO at its own pace.

## How Connections are Made
Connections are always made in the `connect_phase` of a higher-level component (like the Environment or Agent).

Syntax: `port.connect(export/imp);`

Example in an Environment:
```systemverilog
// Connect monitor's analysis port to predictor's analysis imp
agent.monitor.ap.connect(predictor.analysis_export);
```

## Dealing with Multiple Imps in One Component
A component can only have one `write()` function. What if a Scoreboard needs to receive from two different monitors (e.g., AXI read monitor and AXI write monitor) directly without FIFOs?

UVM provides **Decl Macros** (``uvm_analysis_imp_decl`) to create custom imp suffixes.
```systemverilog
`uvm_analysis_imp_decl(_expected)
`uvm_analysis_imp_decl(_actual)

class my_scoreboard extends uvm_scoreboard;
  uvm_analysis_imp_expected#(txn, my_scoreboard) exp_imp;
  uvm_analysis_imp_actual#(txn, my_scoreboard) act_imp;

  function void write_expected(txn t); ... endfunction
  function void write_actual(txn t); ... endfunction
endclass
```
*(Note: Using FIFOs avoids this complexity, which is why it's the preferred method for beginners).*
