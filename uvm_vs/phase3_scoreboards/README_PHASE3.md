# Phase 3: Scoreboards, Monitors, and TLM Ports

## 🎯 Learning Objectives

By the end of Phase 3, you will:
1. ✅ Understand the role of `uvm_monitor` and how it differs from a driver.
2. ✅ Learn about TLM (Transaction Level Modeling) and Analysis Ports.
3. ✅ Create a `uvm_scoreboard` to verify AXI protocol data integrity.
4. ✅ Implement checkers to compare expected vs actual transactions.
5. ✅ Connect components using `uvm_analysis_port` and `uvm_analysis_export`.

---

## 📁 Phase 3 File Structure

```
phase3_scoreboards/
├── README_PHASE3.md                  # This file
│
├── Passive Components:
│   ├── axi_monitor.sv                # TODO 1-4: Implement monitor logic
│   └── axi_monitor_SOLUTIONS.sv      # Monitor reference solution
│
├── Verification Components:
│   ├── axi_scoreboard.sv             # TODO 5-8: Implement scoreboard
│   └── axi_scoreboard_SOLUTIONS.sv   # Scoreboard reference solution
```

---

## 🎓 Learning Path

### **Step 1: Passive Observation (Monitors)**
- Understand the role of `uvm_monitor`.
- Implement `axi_monitor.sv` to observe the AXI bus without driving it.
- Learn to capture valid transactions during handshake.

### **Step 2: Transaction Level Modeling (TLM)**
- Learn how components communicate without knowing each other's paths.
- Broadcast transactions using `uvm_analysis_port`.
- Receive transactions using `uvm_analysis_export` and `uvm_analysis_imp`.

### **Step 3: Verification (Scoreboards)**
- Build a generic `uvm_scoreboard`.
- Implement predictor logic (expected transactions).
- Compare expected vs actual and report mismatches.

---

## 🔑 Key Concepts

### **Monitor vs Driver**

| `uvm_driver` | `uvm_monitor` |
|--------------|---------------|
| Active (drives signals) | Passive (observes signals) |
| Uses `seq_item_port` | Uses `uvm_analysis_port` |
| Communicates with sequencer | Communicates with scoreboard/coverage |

### **TLM Communication Pattern**

```systemverilog
// In Monitor (Broadcaster)
uvm_analysis_port#(axi_seq_item) ap;
ap.write(txn); // Sends transaction to all connected components

// In Scoreboard (Receiver)
uvm_analysis_imp#(axi_seq_item, axi_scoreboard) export_imp;
virtual function void write(axi_seq_item txn);
  // Receives transaction
endfunction
```

---

## 📝 TODO Checklist

- [ ] Read concepts in `../docs/concepts/02_monitors_tlm.md` and `../docs/concepts/03_scoreboards.md`.
- [ ] Complete TODO 1-4: axi_monitor.sv
- [ ] Complete TODO 5-8: axi_scoreboard.sv
- [ ] **Complete Checkpoint 7** - [checkpoint_07.md](../docs/checkpoints/checkpoint_07.md)

---

## 🎯 Current Focus: Start with axi_monitor.sv

Open `axi_monitor.sv` and complete the TODOs!
