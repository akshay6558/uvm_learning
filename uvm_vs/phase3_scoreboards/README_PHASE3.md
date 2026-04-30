# Phase 3: Scoreboards and Subscribers

## 🎯 Learning Objectives

By the end of Phase 3, you will:
1. ✅ Understand the role of scoreboards in UVM.
2. ✅ Implement `uvm_scoreboard` to check data integrity.
3. ✅ Master TLM Analysis Ports for inter-component communication.
4. ✅ Implement `uvm_subscriber` to collect functional coverage.
5. ✅ Connect monitors to scoreboards/subscribers in the environment.

---

## 📁 Phase 3 File Structure

```
phase3_scoreboards/
├── README_PHASE3.md                  # This file
│
├── Scoreboard Implementation:
│   ├── axi_scoreboard.sv             # TODO 1: Implement scoreboard
│   ├── axi_scoreboard_SOLUTIONS.sv   # Solution file
│
├── Subscriber Implementation:
│   ├── axi_subscriber.sv             # TODO 2: Implement subscriber
│   ├── axi_subscriber_SOLUTIONS.sv   # Solution file
│
└── Integration:
    ├── axi_env_phase3.sv             # TODO 3: Connect components
    ├── axi_env_phase3_SOLUTIONS.sv   # Solution file
```

---

## 🎓 Learning Path

### **Step 1: Scoreboards** (Checking Data)
- Learn about `uvm_scoreboard`.
- Understand `uvm_analysis_export` and `uvm_analysis_imp`.
- Complete `axi_scoreboard.sv`.

### **Step 2: Subscribers** (Collecting Coverage)
- Learn about `uvm_subscriber`.
- Implement a coverage group.
- Complete `axi_subscriber.sv`.

### **Step 3: Integration** (Putting it together)
- Connect agent monitors to scoreboard and subscriber.
- Complete `axi_env_phase3.sv`.

---

## 🔑 Key Concepts

### **TLM Analysis Ports**
Analysis ports are used to broadcast transactions. Monitors use `uvm_analysis_port` to send transactions, and scoreboards use `uvm_analysis_imp` (or `uvm_analysis_export` with a tlm_fifo) to receive them.

### **The Subscriber Class**
`uvm_subscriber` is a convenience class derived from `uvm_component` that already contains a `uvm_analysis_export` named `analysis_export` and a pure virtual method `write()`. It's ideal for coverage collection.

---

## 📝 TODO Checklist

### Phase 3: Scoreboards and Subscribers
- [ ] Read concepts in `docs/concepts/02_scoreboard_basics.md`
- [ ] Read concepts in `docs/concepts/03_analysis_ports.md`
- [ ] Complete TODO 1: `axi_scoreboard.sv`
- [ ] Complete TODO 2: `axi_subscriber.sv`
- [ ] Complete TODO 3: `axi_env_phase3.sv`
- [ ] **Complete Checkpoint 7** - `docs/checkpoints/checkpoint_07.md`

---

**Ready? Start by reading the new concept files, then tackle the TODOs! 🚀**
