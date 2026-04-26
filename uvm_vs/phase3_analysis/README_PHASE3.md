# Phase 3: Analysis Ports & Scoreboards

## 🎯 Learning Objectives

By the end of Phase 3, you will:
1. Understand the Observer Pattern in UVM.
2. Implement UVM Analysis Ports to broadcast transactions.
3. Build a Monitor that observes bus traffic passively.
4. Implement UVM Analysis Exports and IMPs.
5. Build a Scoreboard to compare expected vs actual transactions.

---

## 📁 Phase 3 File Structure

```
phase3_analysis/
├── README_PHASE3.md             # This file
│
├── Observers:
│   ├── axi_monitor.sv           # TODO 1-4: Passive observer & analysis port
│   └── axi_monitor_SOLUTIONS.sv # Complete solution
│
├── Scoreboards:
│   ├── axi_scoreboard.sv        # TODO 5-8: Data checking component
│   └── axi_scoreboard_SOLUTIONS.sv # Complete solution
```

---

## 🎓 Learning Path

### **Step 1: The Observer (Monitor)**
- Study `05_analysis_ports.md` in concepts.
- Complete `axi_monitor.sv`.
- Learn how to broadcast data without knowing who is listening.

### **Step 2: The Checker (Scoreboard)**
- Study `06_scoreboards.md` in concepts.
- Complete `axi_scoreboard.sv`.
- Learn how to receive data from multiple sources and perform checks.

---

## 📝 TODO Checklist

### Phase 3A: Analysis Ports (Monitor)
- [ ] Complete TODO 1: Define the analysis port.
- [ ] Complete TODO 2: Instantiate the port in `build_phase`.
- [ ] Complete TODO 3: Implement the bus monitoring loop.
- [ ] Complete TODO 4: Broadcast the transaction via `write()`.
- [ ] **Complete Checkpoint 7** - `checkpoint_07.md`

### Phase 3B: Scoreboards
- [ ] Complete TODO 5: Define the analysis export/imp.
- [ ] Complete TODO 6: Implement the `write()` function.
- [ ] Complete TODO 7: Build a simple predictor/golden model.
- [ ] Complete TODO 8: Implement checking logic.
- [ ] **Complete Checkpoint 8** - `checkpoint_08.md`

---

## 💡 Tips
1. **Passive Nature:** A monitor should NEVER drive signals. It only samples.
2. **One-to-Many:** One analysis port can be connected to zero, one, or many exports.
3. **Imps vs Exports:** `uvm_analysis_imp` requires the component to implement a `write()` function.

---

**Ready? Open `axi_monitor.sv` and let's begin! 🚀**