# Checkpoint 07: TLM & Monitors (SOLUTIONS)

## Task 1: Understanding TLM (Transaction Level Modeling)

### Question 1: What is the main advantage of TLM over connecting components with wires?
- **Answer:** TLM raises the abstraction level, allowing components (like a Sequence to a Driver, or a Monitor to a Scoreboard) to communicate using high-level data structures (objects) instead of toggling individual bits or pins. This makes code more reusable, readable, and independent of specific interface details until the very edge of the testbench.

### Question 2: Fill in the comparison table:

| Aspect | `uvm_analysis_port` | `uvm_seq_item_pull_port` |
|--------|----------------------|--------------------------|
| **Used mainly in:** | Monitors/Scoreboards/Coverage | Driver |
| **Blocking or Non-blocking?**| Non-blocking | Blocking |
| **Communication Style:** | Broadcast (Push) | Request-Response (Pull) |
| **Connection Limits:** | 0 to Many | Usually 1-to-1 |

---

## Task 2: Implementing a Monitor Analysis Port

### Requirement:
You have a monitor for a simple UART interface. Declare and create its analysis port.

### Your Implementation:
```systemverilog
class uart_monitor extends uvm_monitor;
  `uvm_component_utils(uart_monitor)

  // TODO 1: Declare the analysis port (Transaction type: uart_txn)
  // SOLUTION:
  uvm_analysis_port #(uart_txn) ap;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 2: Instantiate the analysis port
    // SOLUTION:
    ap = new("ap", this);
  endfunction

  // ... (run_phase omitted) ...
endclass
```

---

## Task 3: Broadcasting Data

### Requirement:
Inside the `run_phase` of your monitor, you have sampled an `addr` and `data` from the bus. Create a new transaction, assign the values, and broadcast it.

### Your Implementation:
```systemverilog
virtual task run_phase(uvm_phase phase);
  uart_txn txn;

  forever begin
    // (Assume bus sampling logic happens here...)
    logic [31:0] sampled_addr = vif.address;
    logic [31:0] sampled_data = vif.data;

    // TODO 1: Create a NEW transaction object
    // SOLUTION:
    txn = uart_txn::type_id::create("txn");

    // TODO 2: Assign sampled values to the transaction
    // SOLUTION:
    txn.addr = sampled_addr;
    txn.data = sampled_data;

    // TODO 3: Broadcast the transaction via the analysis port 'ap'
    // SOLUTION:
    ap.write(txn);

  end
endtask
```

---

## Verification Questions:

### 1. **Why is it critical to create a *new* transaction object (`type_id::create`) inside the `forever` loop before broadcasting?**
- **Answer:** TLM passes *handles* (pointers) to objects, not deep copies. If you reuse the same object and just change its fields before broadcasting again, any downstream component (like a scoreboard holding the item in a FIFO) will see the data in its stored transaction unexpectedly change. Creating a new object ensures immutability for broadcasted items.

### 2. **If nothing is connected to the monitor's analysis port, what happens when it calls `.write()`? Does it cause an error?**
- **Answer:** No error occurs. An `uvm_analysis_port` is designed to broadcast to zero or more listeners. If there are no connections (0 listeners), the `write()` function simply does nothing and execution continues.
