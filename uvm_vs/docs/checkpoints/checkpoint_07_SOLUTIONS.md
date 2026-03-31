# Checkpoint 07 Solutions: Analysis Ports

---

### Question 1: Blocking vs. Non-blocking
Is the `write()` method of a `uvm_analysis_port` blocking or non-blocking? Why is this important for a monitor component?

**Solution:**
The `write()` method is **strictly non-blocking** (it executes in zero simulation time). This is crucial for a monitor because a monitor's job is to passively observe the interface without interfering with the timing of the signals. If `write()` blocked, the monitor might miss subsequent transactions on the bus while waiting for the scoreboard to finish processing the previous one.

---

### Question 2: Multiple Listeners
If an analysis port is connected to three different analysis exports (e.g., a scoreboard, a subscriber, and a coverage collector), what happens when the port calls `write(tr)`? In what order are the components notified?

**Solution:**
When `write(tr)` is called, the transaction is broadcast to all three connected components. The order in which their respective `write()` functions are executed is **undefined and simulation-dependent**. You should never write verification logic that relies on a specific execution order among multiple listeners connected to the same analysis port.

---

### Question 3: Connection Requirements
What happens if a monitor calls `ap.write(tr)` but the analysis port `ap` is NOT connected to any exports? Will it cause a UVM error or simulation crash?

**Solution:**
**Nothing happens.** It is perfectly valid (and very common) for an analysis port to have zero connections. The `write()` call will simply return immediately without causing an error or crash. This "fire and forget" mechanism allows monitors to be highly reusable regardless of whether the environment currently needs the data they are broadcasting.

---

### Question 4: The `uvm_analysis_imp_decl` Macro
Why do we need the `uvm_analysis_imp_decl` macro when a single scoreboard needs to connect to multiple monitors?

**Solution:**
When a component receives data from an analysis port, it must implement a function exactly named `write(tr)`. SystemVerilog does not allow multiple functions with the same name in the same class (no function overloading based on port source). The `uvm_analysis_imp_decl(_suffix)` macro generates new implementation port classes that expect uniquely named write functions (e.g., `write_master(tr)` and `write_slave(tr)`), allowing one class to handle inputs from multiple sources independently.

---

### Question 5: Code Implementation (Analysis Port)
Write the SystemVerilog code to declare and instantiate a `uvm_analysis_port` named `item_collected_port` that broadcasts transactions of type `axi_item` inside a monitor class.

**Solution:**
```systemverilog
class my_monitor extends uvm_monitor;
  // 1. Declaration
  uvm_analysis_port #(axi_item) item_collected_port;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // 2. Instantiation (using standard new, not factory create)
    item_collected_port = new("item_collected_port", this);
  endfunction
endclass
```
