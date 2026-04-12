# Checkpoint 7: Monitors and Analysis Ports

## Task 1: Monitor Basics

### Question 1: What is the primary difference between a driver and a monitor?
- Your answer:

### Question 2: Why should a monitor NEVER use assignments like `vif.valid <= 1'b1;`?
- Your answer:

### Question 3: What UVM TLM construct is used by monitors to broadcast transactions?
- Your answer:

---

## Task 2: Implementing a Monitor

### Requirement:
Fill in the blanks to create a basic monitor that samples an AXI interface.

```systemverilog
class my_axi_monitor extends uvm_monitor;
  `uvm_component_utils(my_axi_monitor)

  // 1. Declare the virtual interface
  virtual axi_if _____________;

  // 2. Declare the analysis port (broadcasts axi_seq_item)
  uvm_analysis_port #(_____________) _____________;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    // 3. Instantiate the analysis port
    ============= = new("=============", this);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // 4. Get the virtual interface from the config DB
    if (!uvm_config_db#(=============)::get(this, "", "vif", vif))
      `uvm_fatal("NOVIF", "Virtual interface not set")
  endfunction

  virtual task run_phase(uvm_phase phase);
    axi_seq_item tr;
    forever begin
      // Wait for valid handshake (valid AND ready)
      @(posedge vif.clk);
      if (vif.valid && vif.ready) begin
        // 5. Create a transaction
        tr = =============::type_id::create("tr");

        // 6. Sample signals
        tr.addr = vif.addr;
        tr.data = vif.data;

        // 7. Broadcast the transaction
        =============.=============(tr);
      end
    end
  endtask
endclass
```

---

## Task 3: Analysis Ports vs Exports

### Question 4: Compare `uvm_analysis_port` and `uvm_analysis_imp`.

| Feature | `uvm_analysis_port` | `uvm_analysis_imp` |
|---------|---------------------|--------------------|
| Who instantiates it? | (e.g., Monitor) | (e.g., ?) |
| What method does it call? | `write()` | ? |
| Must the component implement `write()`? | No | ? |

---

## Scenario Questions

### Scenario 1: Missing Subscriber
You have a monitor correctly broadcasting transactions via its analysis port, but nothing is connected to it (no scoreboard or coverage collector). Does the monitor code block, error out, or continue running normally?
- Your answer:

### Scenario 2: Active vs Passive Agents
An agent contains a sequencer, driver, and monitor. If the agent is configured as `UVM_PASSIVE`, which components are created?
- Your answer:
