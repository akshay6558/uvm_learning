# Phase 3: Scoreboards and Data Checking

## 🎯 Learning Objectives

By the end of Phase 3, you will:
1. Understand the purpose and architecture of a UVM Scoreboard.
2. Learn how to connect Agents to Scoreboards using TLM Analysis Ports.
3. Implement memory modeling for the AXI Scoreboard.
4. Compare expected vs. actual results and handle out-of-order execution.

---

## 📁 Phase 3 File Structure

```
phase3_scoreboards/
├── README_PHASE3.md                  # This file
├── axi_scoreboard.sv                 # TODO 1-4: The scoreboard implementation
└── axi_scoreboard_SOLUTIONS.sv       # Reference solution for comparison
```

---

## 🎓 Learning Path

### **Step 1: Understand TLM Connections**
- Learn how the Monitor broadcasts transactions using an analysis port.
- Implement the analysis exports (impm) in the Scoreboard to receive transactions.

### **Step 2: Memory Modeling**
- Implement an associative array to represent the memory state.
- Update the memory on Write operations.

### **Step 3: Checking Logic**
- Compare incoming Read data against the expected data in your memory model.
- Handle error reporting effectively.

---

## 📝 TODO Checklist

- [ ] Complete TODO 1: Declare Analysis Exports
- [ ] Complete TODO 2: Implement the `write()` function for AXI Write transactions
- [ ] Complete TODO 3: Implement the `write()` function for AXI Read transactions
- [ ] Complete TODO 4: Compare data and log results
- [ ] **Complete Checkpoint 7** - `../docs/checkpoints/checkpoint_07.md`

---

## 📚 Reference

- Phase 2 files in `../phase2_advanced/`
- UVM Cookbook: `../6_UVM_Cookbook.pdf`
