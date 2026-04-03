# Checkpoint 07 Solutions: Monitors & TLM Communication

---

### Question 1
Explain the primary purpose of a `uvm_monitor`. Does it drive signals onto the bus?

**Solution:**
The primary purpose of a `uvm_monitor` is to observe signal-level activity on a virtual interface and assemble those signals into transaction-level objects (`uvm_sequence_item`). It then broadcasts these transactions to other components (like scoreboards or coverage collectors) via a TLM analysis port. **No, it NEVER drives signals onto the bus.** It is strictly a passive observer.

---

### Question 2
What is the difference between an Active Agent and a Passive Agent? Which components does each contain?

**Solution:**
- **Active Agent (`UVM_ACTIVE`):** Used to drive stimulus into the DUT. It contains a Sequencer, a Driver, AND a Monitor.
- **Passive Agent (`UVM_PASSIVE`):** Used only to observe the bus (often on the output side of a DUT). It contains ONLY a Monitor (no sequencer or driver).

---

### Question 3
Fill in the blanks to correctly create a TLM Analysis Port in a monitor's `build_phase`.

**Solution:**
```systemverilog
class my_monitor extends uvm_monitor;
  // 1. Declare
  uvm_analysis_port#(my_item) ap;

  function void build_phase(uvm_phase phase);
    // 2. Create
    ap = new("ap", this); // SOLUTION
  endfunction
endclass
```

---

### Question 4
Why is an `analysis_port` considered a "broadcast" mechanism? What happens if zero components are connected to an analysis port when `.write()` is called?

**Solution:**
It is a broadcast mechanism because the sender (Monitor) fires the data out into the testbench without needing to know who is receiving it, how many receivers there are, or how they process it.

If zero components are connected, **nothing happens**. The `.write()` call executes silently and safely. This decouples the monitor from the rest of the environment.
