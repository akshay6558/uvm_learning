# Checkpoint 7: Scoreboards and Subscribers (SOLUTIONS)

## Task 1: Understanding TLM Analysis Ports

### Question 1: Fill in the Blanks

| Aspect | `uvm_analysis_port` | `uvm_analysis_imp` |
|--------|---------------------|--------------------|
| Who uses it? | Sender (e.g., **Monitor**) | Receiver (e.g., **Scoreboard**) |
| Does it require a `write()` method? | **No** (it calls it) | **Yes** (it implements it)|
| Can connect to multiple receivers?| **Yes** | N/A |

### Question 2:
What happens if a monitor calls `write()` on its `uvm_analysis_port`, but no scoreboards or subscribers are connected to it?
- **Answer:** Nothing happens. The transaction is simply ignored/dropped safely without causing any simulation errors.

---

## Task 2: Implementing a Scoreboard

```systemverilog
class my_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(my_scoreboard)

  // SOLUTION 1: Declare the analysis port (implementation)
  uvm_analysis_imp #(axi_seq_item, my_scoreboard) axi_export;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // SOLUTION 2: Create the analysis port
    axi_export = new("axi_export", this);
  endfunction

  // SOLUTION 3: Implement the write method
  virtual function void write(axi_seq_item t);
    `uvm_info("SCBD", $sformatf("Received item with address %0h", t.addr), UVM_LOW)
  endfunction

endclass
```

---

## Task 3: Subscribers and Coverage

### Question 1:
What is the primary difference between extending `uvm_scoreboard` and extending `uvm_subscriber`?
- **Answer:** `uvm_subscriber` automatically provides a predefined `uvm_analysis_export` (named `analysis_export`) and declares `write()` as a pure virtual method that you *must* implement. It's a convenience wrapper designed specifically for receiving analysis transactions, whereas `uvm_scoreboard` is a more generic base class where you must manually declare and instantiate your own ports.

```systemverilog
// SOLUTION 1: Extend from the correct UVM base class
class axi_cov_collector extends uvm_subscriber #(axi_seq_item);
  `uvm_component_utils(axi_cov_collector)

  axi_seq_item t;

  covergroup cg;
    // SOLUTION 2: Define a coverpoint for t.write_enable
    cp_we: coverpoint t.write_enable;
  endgroup

  function new(string name, uvm_component parent);
    super.new(name, parent);
    cg = new();
  endfunction

  // SOLUTION 3: Implement the mandatory function for analysis components
  virtual function void write(axi_seq_item t);
    this.t = t;
    cg.sample();
  endfunction

endclass
```

---

## Task 4: Environment Connection

```systemverilog
class my_env extends uvm_env;
  my_agent agent;
  my_scoreboard scbd;

  // build_phase omitted for brevity

  function void connect_phase(uvm_phase phase);
    // SOLUTION 1: Connect the agent's monitor port to the scoreboard's export
    agent.monitor.item_port.connect(scbd.axi_export);
  endfunction
endclass
```
