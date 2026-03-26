# Checkpoint 07: TLM & Monitors

## Task 1: Understanding TLM (Transaction Level Modeling)

### Question 1: What is the main advantage of TLM over connecting components with wires?
- Your answer:

### Question 2: Fill in the comparison table:

| Aspect | `uvm_analysis_port` | `uvm_seq_item_pull_port` |
|--------|----------------------|--------------------------|
| **Used mainly in:** | ? | Driver |
| **Blocking or Non-blocking?**| ? | Blocking |
| **Communication Style:** | Broadcast | ? |
| **Connection Limits:** | ? | Usually 1-to-1 |

---

## Task 2: Implementing a Monitor Analysis Port

### Requirement:
You have a monitor for a simple UART interface. Declare and create its analysis port.

### Your Implementation:
```systemverilog
class uart_monitor extends uvm_monitor;
  `uvm_component_utils(uart_monitor)

  // TODO 1: Declare the analysis port (Transaction type: uart_txn)
  // YOUR CODE HERE:


  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 2: Instantiate the analysis port
    // YOUR CODE HERE:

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
    // YOUR CODE HERE:


    // TODO 2: Assign sampled values to the transaction
    // YOUR CODE HERE:


    // TODO 3: Broadcast the transaction via the analysis port 'ap'
    // YOUR CODE HERE:

  end
endtask
```

---

## Verification Questions:

### 1. **Why is it critical to create a *new* transaction object (`type_id::create`) inside the `forever` loop before broadcasting?**
- Your answer:

### 2. **If nothing is connected to the monitor's analysis port, what happens when it calls `.write()`? Does it cause an error?**
- Your answer:
