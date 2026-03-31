# Concept 2: TLM Analysis Ports

## What are TLM Analysis Ports?

Transaction Level Modeling (TLM) Analysis Ports provide a broadcast mechanism in UVM. Unlike standard TLM ports (which are point-to-point and block until the transaction is processed), analysis ports allow a component to broadcast a transaction to zero, one, or multiple connected listeners without blocking the sender.

### Key Characteristics:
1. **Non-blocking:** The `write()` method executes immediately.
2. **One-to-many:** One port can connect to multiple exports.
3. **Optional connection:** It's completely valid for an analysis port to have zero connections.

## Anatomy of Analysis Communication

```mermaid
graph LR
    A[Monitor] -->|uvm_analysis_port| B(write)
    B -->|Broadcast| C[Scoreboard]
    B -->|Broadcast| D[Coverage Collector]
    C -->|uvm_analysis_imp| E(write function)
    D -->|uvm_analysis_imp| F(write function)
```

### 1. The Broadcaster: `uvm_analysis_port`
Typically found in a Monitor. It collects data from the virtual interface and broadcasts it to the testbench.

```systemverilog
class my_monitor extends uvm_monitor;
  // Declare the port
  uvm_analysis_port #(my_transaction) ap;

  function void build_phase(uvm_phase phase);
    // Instantiate the port
    ap = new("ap", this);
  endfunction

  task run_phase(uvm_phase phase);
    my_transaction tr = my_transaction::type_id::create("tr");
    // ... collect data from interface into tr ...

    // Broadcast the transaction
    ap.write(tr);
  endtask
endclass
```

### 2. The Receiver: `uvm_analysis_imp`
Found in Scoreboards, Coverage Collectors, or Subscribers. It receives the broadcasted data via a required `write` function.

```systemverilog
class my_scoreboard extends uvm_scoreboard;
  // Declare the implementation port (imp)
  uvm_analysis_imp #(my_transaction, my_scoreboard) item_collected_export;

  function void build_phase(uvm_phase phase);
    // Instantiate the imp port
    item_collected_export = new("item_collected_export", this);
  endfunction

  // REQUIRED: Must implement the write function
  virtual function void write(my_transaction tr);
    // Process the received transaction
    $display("Scoreboard received transaction: %s", tr.convert2string());
  endfunction
endclass
```

*Note the syntax `#(my_transaction, my_scoreboard)` on the imp port. The second parameter tells the port which class contains the `write` function it should call.*

### 3. The Connection: `connect_phase`
The environment (or agent) connects the monitor's port to the scoreboard's export during the `connect_phase`.

```systemverilog
class my_env extends uvm_env;
  my_monitor    monitor;
  my_scoreboard scoreboard;

  function void connect_phase(uvm_phase phase);
    // Connect port to export
    monitor.ap.connect(scoreboard.item_collected_export);
  endfunction
endclass
```

## Handling Multiple Exports in One Component

What if a scoreboard needs to receive transactions from both a Master monitor and a Slave monitor? You can't have two functions named `write()` in the same class!

**Solution:** Use the ``uvm_analysis_imp_decl`` macro to create unique export types with distinct write functions.

```systemverilog
// Define new imp suffixes
`uvm_analysis_imp_decl(_master)
`uvm_analysis_imp_decl(_slave)

class my_scoreboard extends uvm_scoreboard;
  // Declare ports using the new suffixes
  uvm_analysis_imp_master #(my_transaction, my_scoreboard) master_export;
  uvm_analysis_imp_slave  #(my_transaction, my_scoreboard) slave_export;

  // Implement the distinct write functions
  virtual function void write_master(my_transaction tr);
    // Handle master transaction
  endfunction

  virtual function void write_slave(my_transaction tr);
    // Handle slave transaction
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
