# Checkpoint 7: Scoreboards and Subscribers

## Task 1: Understanding TLM Analysis Ports

### Question 1: Fill in the Blanks

| Aspect | `uvm_analysis_port` | `uvm_analysis_imp` |
|--------|---------------------|--------------------|
| Who uses it? | Sender (e.g., _________) | Receiver (e.g., _________) |
| Does it require a `write()` method? | _________ | _________ |
| Can connect to multiple receivers?| _________ | N/A |

### Question 2:
What happens if a monitor calls `write()` on its `uvm_analysis_port`, but no scoreboards or subscribers are connected to it?
- Your answer:

---

## Task 2: Implementing a Scoreboard

### Requirement:
You need a scoreboard that receives `axi_seq_item` transactions and simply prints them.

### Your Implementation:

```systemverilog
class my_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(my_scoreboard)

  // TODO 1: Declare the analysis port (implementation)
  // NAME IT: axi_export


  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 2: Create the analysis port

  endfunction

  // TODO 3: Implement the write method


endclass
```

---

## Task 3: Subscribers and Coverage

### Question 1:
What is the primary difference between extending `uvm_scoreboard` and extending `uvm_subscriber`?
- Your answer:

### Requirement:
Implement a subscriber to collect coverage on the `write_enable` signal of an `axi_seq_item`.

### Your Implementation:

```systemverilog
// TODO 1: Extend from the correct UVM base class
class axi_cov_collector ;
  `uvm_component_utils(axi_cov_collector)

  axi_seq_item t;

  covergroup cg;
    // TODO 2: Define a coverpoint for t.write_enable

  endgroup

  function new(string name, uvm_component parent);
    super.new(name, parent);
    cg = new();
  endfunction

  // TODO 3: Implement the mandatory function for analysis components
  // Remember to assign the received item to 't' and call cg.sample()


endclass
```

---

## Task 4: Environment Connection

### Requirement:
Connect the agent's monitor to the scoreboard.

```systemverilog
class my_env extends uvm_env;
  my_agent agent;
  my_scoreboard scbd;

  // build_phase omitted for brevity

  function void connect_phase(uvm_phase phase);
    // TODO 1: Connect the agent's monitor port (called 'item_port')
    // to the scoreboard's export (called 'axi_export')

  endfunction
endclass
```
