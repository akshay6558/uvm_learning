# Checkpoint 7: Monitors and TLM - SOLUTIONS

## Task 1: Understanding Monitors

### Question 1: What is the primary difference between a driver and a monitor?
- **Solution:** A driver actively drives stimulus (signals) onto the DUT interface based on sequence items. A monitor passively observes the interface signals and reconstructs them into sequence items for analysis. Drivers are active; monitors are passive.

### Question 2: Why are monitors important in a verification environment?
- **Solution:** Monitors provide the actual behavior of the DUT to the rest of the testbench (like scoreboards and coverage collectors) without interfering with the stimulus generation. They decouple checking/coverage logic from the stimulus driving logic.

### Question 3: Should a monitor ever drive signals on the virtual interface? Why or why not?
- **Solution:** No. A monitor must be strictly read-only. If a monitor drives signals, it could interfere with the driver or the DUT, causing false failures or masking real bugs.

---

## Task 2: Implement a Monitor

### Solution Implementation (`run_phase`):

```systemverilog
  virtual task run_phase(uvm_phase phase);
    axi_seq_item txn;

    forever begin
      // Wait for a valid handshake (VALID and READY both high on a clock edge)
      @(posedge vif.clk iff (vif.valid === 1'b1 && vif.ready === 1'b1));

      // Create a new transaction object
      txn = axi_seq_item::type_id::create("txn");

      // Sample the interface signals
      txn.addr         = vif.addr;
      txn.wdata        = vif.wdata;
      txn.write_enable = vif.write_enable;
      // Note: In a full AXI implementation, you would also sample responses, IDs, etc.

      // Broadcast the sampled transaction to all connected subscribers
      ap.write(txn);
    end
  endtask
```

---

## Task 3: TLM Ports

### Question 4: What type of TLM port is used by a monitor to broadcast transactions?
- **Solution:** `uvm_analysis_port`.

### Question 5: What does it mean that a `uvm_analysis_port.write()` call is "non-blocking"? What happens if no component is connected to the port?
- **Solution:** It means the monitor does not wait for the receiving components to process the transaction. The `write()` function executes immediately. If no component is connected, the transaction is simply discarded (fire-and-forget), and no error occurs.

---

## Verification Questions

### 1. **If you have a bug where the scoreboard isn't receiving any transactions from the monitor, what are the top two things you should check?**
- **Solution:**
  1.  Check the environment connection: Did you call `monitor.ap.connect(scoreboard.imp)` in the `connect_phase` of the agent/environment?
  2.  Check the monitor logic: Is the monitor actually sampling transactions? Are the trigger conditions (e.g., `valid` and `ready`) ever met on the interface?
