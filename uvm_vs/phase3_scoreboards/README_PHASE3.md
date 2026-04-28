# Phase 3: Monitors, Analysis Ports & Scoreboards

## 🎯 Learning Objectives

By the end of Phase 3, you will:
1. Understand the role of passive components (Monitors) in UVM.
2. Learn how to sample interface signals and convert them back to transactions.
3. Master `uvm_analysis_port` for broadcasting transactions.
4. Build a Scoreboard to verify data correctness using `uvm_tlm_analysis_fifo`.
5. Implement predictors and comparators to evaluate DUT functionality.

---

## 📁 Phase 3 File Structure

```
phase3_scoreboards/
├── README_PHASE3.md             # This file
│
├── Monitors:
│   ├── axi_monitor.sv           # TODO 1-4: Implement signal sampling and broadcasting
│   └── axi_monitor_SOLUTIONS.sv # Solution for AXI monitor
│
├── Scoreboards:
│   ├── axi_scoreboard.sv        # TODO 5-8: Implement comparison logic
│   └── axi_scoreboard_SOLUTIONS.sv # Solution for AXI scoreboard
```

---

## 🎓 Learning Path

### **Step 1: The AXI Monitor**
- Learn how the monitor connects to the virtual interface.
- Implement the protocol checking and data sampling.
- Broadcast transactions using `uvm_analysis_port`.
- Complete `axi_monitor.sv`.

### **Step 2: The Scoreboard**
- Understand how to receive transactions from monitors.
- Use `uvm_tlm_analysis_fifo` for handling out-of-order/delayed data.
- Implement a predictor model to calculate expected responses.
- Compare expected vs. actual data.
- Complete `axi_scoreboard.sv`.

---

## 📝 TODO Checklist

### Phase 3A: Monitors
- [ ] Read Concept 05: Monitors and Analysis Ports (`docs/concepts/05_monitors_and_analysis_ports.md`)
- [ ] Complete TODO 1-4 in `axi_monitor.sv`
- [ ] **Complete Checkpoint 7** - `docs/checkpoints/checkpoint_07.md`

### Phase 3B: Scoreboards
- [ ] Read Concept 06: Scoreboards (`docs/concepts/06_scoreboards.md`)
- [ ] Complete TODO 5-8 in `axi_scoreboard.sv`
- [ ] **Complete Checkpoint 8** - `docs/checkpoints/checkpoint_08.md`

---

## 💡 Tips

1. **Passive vs Active:** Remember that monitors never drive signals! They only read them.
2. **Analysis Ports:** Unlike sequence item ports, analysis ports are non-blocking fire-and-forget mechanisms.
3. **Synchronization:** Scoreboards must handle the delay between request (input to DUT) and response (output from DUT). Use FIFOs or associative arrays to store pending transactions.

---

**Ready? Open `axi_monitor.sv` and let's begin! 🚀**
