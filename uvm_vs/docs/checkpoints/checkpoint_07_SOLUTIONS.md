# Checkpoint 7 Solutions: AXI Monitor

## ✅ Correct Implementation for Task 1 (Write Capture)

```systemverilog
// Inside the run_phase forever loop:

// Capture Write Address Handshake
if (vif.awvalid && vif.awready) begin
  item = axi_seq_item::type_id::create("item");
  item.addr = vif.awaddr;
  item.write_enable = 1;

  // Wait for Write Data Handshake
  wait_for_wdata(item);

  // Wait for Write Response Handshake
  wait_for_bresp(item);

  // Broadcast the captured transaction
  ap.write(item);
  `uvm_info("MON", $sformatf("Captured WRITE: Addr=0x%0h, Data=0x%0h", item.addr, item.wdata), UVM_LOW)
end
```

*(Note: The `wait_for_wdata` and `wait_for_bresp` tasks would need to be implemented to sample the respective channels until their valid and ready signals are high).*

---

## ✅ Answers to Questions

### 1. **Why does the monitor use an `uvm_analysis_port` instead of a regular UVM port/export?**
- **Correct Answer:** `uvm_analysis_port` implements a **publish-subscribe (broadcast)** pattern. A regular port connects one-to-one, but an analysis port can connect to zero, one, or multiple components (like a scoreboard, a coverage collector, and a logger simultaneously) without changing the monitor's code.

### 2. **What happens if a component (like a scoreboard) is NOT connected to the monitor's analysis port when it calls `write()`?**
- **Correct Answer:** **Nothing happens, and that's okay!** The `write()` call on an unconnected analysis port simply does nothing (it loops through an empty list of subscribers). It does not cause a UVM error or block execution, which makes the monitor highly reusable.

### 3. **Why is it important for the monitor to only sample signals on the clock edge, rather than reacting to asynchronous signal changes?**
- **Correct Answer:** AXI is a synchronous protocol. Signals are only guaranteed to be stable and valid on the active clock edge. Sampling asynchronously could lead to capturing glitches, intermediate states, or violating the protocol timing requirements.

### 4. **In AXI, what condition signifies that a data transfer has occurred on a channel (e.g., the write data channel)?**
- **Correct Answer:** A transfer occurs when **both the `VALID` signal (from the source) and the `READY` signal (from the destination) are HIGH** on the rising edge of the clock.

---

## ✅ Challenge Solution: Capture Read Transactions

```systemverilog
// Inside the run_phase forever loop:

// Capture Read Address Handshake
if (vif.arvalid && vif.arready) begin
  item = axi_seq_item::type_id::create("item");
  item.addr = vif.araddr;
  item.write_enable = 0;

  // Wait for Read Data/Response Handshake
  // (In AXI, read data and read response are on the same channel)
  wait_for_rdata(item);

  // Broadcast the captured transaction
  ap.write(item);
  `uvm_info("MON", $sformatf("Captured READ: Addr=0x%0h, Data=0x%0h, Resp=0x%0h", item.addr, item.rdata, item.rresp), UVM_LOW)
end
```
