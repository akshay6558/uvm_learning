# Concept 2: TLM and Scoreboards

## Transaction Level Modeling (TLM) in UVM

TLM is the mechanism UVM uses for communication between different components in the testbench hierarchy. In UVM verification, we often need components to communicate without explicitly knowing about each other.

### The Problem:
- A Monitor passively observes interface signals and creates transaction objects.
- A Scoreboard needs these transactions to verify correctness.
- **How does the Monitor send data to the Scoreboard without being tightly coupled?**

### The Solution: TLM Analysis Ports

UVM provides **Analysis Ports** and **Analysis Exports/Imps** for broadcasting transactions.

```mermaid
graph LR
    A[Monitor: uvm_analysis_port] -- write() --> B[Scoreboard: uvm_analysis_imp];
```

#### 1. The Port (Sender)
- Declared as: `uvm_analysis_port #(T)`
- Instantiated in the `build_phase`.
- Calls `.write(transaction)` to broadcast the transaction.
- Does not care if 0, 1, or 100 components are listening. It just shouts the transaction to the world.

#### 2. The Imp (Receiver)
- Declared as: `uvm_analysis_imp #(T, COMP)`
- Instantiated in the `build_phase`.
- The receiving component (COMP) **MUST** implement a function named `write()`.
- When the port calls `write()`, the receiver's `write()` function automatically executes.

#### 3. The Connection (Environment)
- Done in the `connect_phase` of the parent component (usually the Environment or Agent).
- Syntax: `sender.port.connect(receiver.imp);`

## The Monitor

A monitor's job is passive observation. It never drives signals.

### Key Responsibilities:
1. Wait for valid data on the virtual interface.
2. Sample the signals.
3. Pack the signals into a sequence item (`req`).
4. Broadcast the item via an analysis port: `item_collected_port.write(req);`

## The Scoreboard

A scoreboard's job is verification. It compares expected behavior against actual behavior.

### Key Responsibilities:
1. Receive transactions from monitors via TLM Imps.
2. **Predictor:** Determine what the expected output should be (e.g., if writing data X to address Y, reading address Y should yield X).
3. **Comparator:** Compare the actual transaction from the read monitor against the expected data.
4. Report matches or mismatches.

### Scoreboard Implementation Details

Because a scoreboard needs to receive data from potentially multiple sources (e.g., a master monitor and a slave monitor, or a write monitor and a read monitor), UVM provides ways to handle multiple imports.

For a simple scoreboard, you define an `uvm_analysis_imp` and implement the `write()` function.

```systemverilog
class my_scoreboard extends uvm_scoreboard;
  // Declare the analysis imp
  uvm_analysis_imp #(my_transaction, my_scoreboard) item_collected_export;

  // Build phase instantiation
  function void build_phase(uvm_phase phase);
    item_collected_export = new("item_collected_export", this);
  endfunction

  // The required write function!
  virtual function void write(my_transaction t);
    // 1. Update internal state (memory map)
    // 2. Perform comparisons
    // 3. Print UVM_INFO or UVM_ERROR based on results
  endfunction
endclass
```

## TLM Connection Example

In the Environment's `connect_phase`:

```systemverilog
function void connect_phase(uvm_phase phase);
  super.connect_phase(phase);
  // Connect the agent's monitor port to the scoreboard's export
  my_agent.monitor.item_collected_port.connect(my_scoreboard.item_collected_export);
endfunction
```

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
