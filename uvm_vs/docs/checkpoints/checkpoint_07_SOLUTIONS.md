# Checkpoint 07 Solutions: TLM & Scoreboards

## Theory Questions

1. **What is the primary difference between a `uvm_analysis_port` and a `uvm_analysis_imp`?**
   **Answer:** An analysis port is the *sender* of the transaction. It initiates the communication by calling `.write()`. An analysis imp is the *receiver* of the transaction. The component instantiating the imp must implement the `write()` function, which automatically runs when the sender's port calls `.write()`.

2. **Why does a scoreboard typically receive data via an analysis port from a monitor instead of from the driver directly?**
   **Answer:** A driver represents what the testbench *intends* to drive. A monitor represents what actually happened on the physical interface. For accurate verification, the scoreboard must compare expected behavior against what the DUT actually saw and responded with on the pins, not just what the driver tried to do. Additionally, the driver only exists in active agents, while monitors exist in both active and passive agents.

3. **If a monitor broadcasts a transaction using `port.write(req)`, but no components are connected to that port in the environment, what happens?**
   **Answer:** Nothing! The transaction is simply dropped. Unlike regular UVM blocking ports, analysis ports do not require a connection and will not throw an error if unconnected.

4. **In UVM, what function MUST the component containing the `uvm_analysis_imp` implement?**
   **Answer:** It must implement the `write()` function matching the transaction type parameterized in the imp declaration. (e.g., `virtual function void write(transaction_type t);`)

## Code Analysis Solutions

```systemverilog
class bad_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(bad_scoreboard)

  // BUG 1 HERE
  uvm_analysis_port #(my_tx, bad_scoreboard) my_export;

  // BUG 2 HERE
  function new(string name, uvm_component parent);
    super.new(name, parent);
    my_export = new("my_export", this);
  endfunction

  // BUG 3 HERE
  virtual task write(my_tx t);
    `uvm_info("SCB", "Received a transaction!", UVM_LOW)
  endtask
endclass
```

**Bug 1:**
**Answer:** The declaration uses `uvm_analysis_port` but parameterizes it like an imp with two parameters. It should be declared as a `uvm_analysis_imp #(my_tx, bad_scoreboard)`. (Or, if it was meant to be a port, it only takes one parameter: `uvm_analysis_port #(my_tx)`). Given it's a scoreboard, it should be an imp.

**Bug 2:**
**Answer:** The instantiation of TLM ports and exports should happen in the `build_phase`, not in the `new` constructor.

**Bug 3:**
**Answer:** The `write` method is declared as a `task`. It MUST be declared as a `function void`. Analysis writes are non-blocking and execute in zero time.
