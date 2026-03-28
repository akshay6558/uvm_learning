# Phase 3: Scoreboards, Monitors & Analysis Ports

## 🎯 Learning Objectives

By the end of Phase 3, you will:
1. Understand and implement UVM Monitors to observe bus activity.
2. Learn how to use UVM TLM (Transaction Level Modeling) Analysis Ports.
3. Build a UVM Scoreboard with the predictor-comparator pattern.
4. Connect components using Analysis Ports and Exports in the Environment.

---

## 📁 Phase 3 File Structure

```
phase3_scoreboards/
├── README_PHASE3.md             # This file
│
├── Components:
│   ├── axi_monitor.sv           # TODO 1: Monitor & Analysis Port
│   └── axi_scoreboard.sv        # TODO 2: Scoreboard & Predictor
│
└── Integration:
    └── axi_env.sv               # TODO 3: TLM Connections
```

---

## 🎓 Learning Path

### **Step 1: Monitors and Analysis Ports**
- Complete `axi_monitor.sv`
- Understand how monitors passively observe the bus.
- Learn how to broadcast transactions using `uvm_analysis_port`.

### **Step 2: Scoreboards and Predictors**
- Complete `axi_scoreboard.sv`
- Learn how to implement `write` functions for analysis exports.
- Understand the predictor-comparator architecture for verification.

### **Step 3: Component Integration (Environment)**
- Complete `axi_env.sv`
- Learn how to connect monitor analysis ports to scoreboard analysis exports in the `connect_phase`.

---

## 📝 TODO Checklist

- [ ] Complete TODO 1: axi_monitor.sv
- [ ] **Complete Checkpoint 7** - [checkpoint_07.md](../docs/checkpoints/checkpoint_07.md)
- [ ] Complete TODO 2: axi_scoreboard.sv
- [ ] Complete TODO 3: axi_env.sv
- [ ] **Complete Checkpoint 8** - [checkpoint_08.md](../docs/checkpoints/checkpoint_08.md)

---

## 💡 Tips

1. **Passive Observation:** Monitors should never drive signals, only sample them.
2. **TLM Broadcasting:** Analysis ports can have zero, one, or multiple subscribers. The `write()` method is non-blocking.
3. **Scoreboard Structure:** A good scoreboard separates prediction (what should happen) from comparison (did it happen correctly).

**Ready? Open axi_monitor.sv and let's begin! 🚀**
