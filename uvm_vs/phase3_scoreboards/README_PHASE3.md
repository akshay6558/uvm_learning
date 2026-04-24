# Phase 3: Monitors and Scoreboards

## 🎯 Learning Objectives

By the end of Phase 3, you will:
1. ✅ Understand the role of passive components (Monitors).
2. ✅ Learn how to use `uvm_analysis_port` to broadcast transactions.
3. ✅ Build a basic Scoreboard using `uvm_tlm_analysis_fifo`.
4. ✅ Implement a basic checking mechanism for AXI transactions.

---

## 📁 Phase 3 File Structure

```
phase3_scoreboards/
├── README_PHASE3.md             # This file
│
├── Passive Components:
│   ├── axi_monitor.sv           # TODO 1-4: Monitor Implementation
│   ├── axi_monitor_SOLUTIONS.sv # Solutions for Monitor
│
├── Checking Components:
│   ├── axi_scoreboard.sv           # TODO 5-8: Scoreboard Implementation
│   └── axi_scoreboard_SOLUTIONS.sv # Solutions for Scoreboard
```

---

## 🎓 Learning Path

### **Step 1: The Monitor**
- Open `axi_monitor.sv`.
- Learn how to sample interface signals passively.
- Implement the `uvm_analysis_port` to broadcast transactions.

### **Step 2: The Scoreboard**
- Open `axi_scoreboard.sv`.
- Learn how to instantiate and use `uvm_tlm_analysis_fifo`.
- Implement a basic comparison between expected and actual transactions.

---

## 📝 TODO Checklist

### Phase 3A: Monitors
- [ ] Read `docs/concepts/05_monitors_and_analysis_ports.md`
- [ ] Complete TODO 1-4 in `axi_monitor.sv`
- [ ] **Complete Checkpoint 7** - `docs/checkpoints/checkpoint_07.md`

### Phase 3B: Scoreboards
- [ ] Read `docs/concepts/06_scoreboards_and_fifos.md`
- [ ] Complete TODO 5-8 in `axi_scoreboard.sv`
- [ ] **Complete Checkpoint 8** - `docs/checkpoints/checkpoint_08.md`

---

## 🎯 Current Focus: Start with axi_monitor.sv

Open `axi_monitor.sv` and complete TODO 1!
