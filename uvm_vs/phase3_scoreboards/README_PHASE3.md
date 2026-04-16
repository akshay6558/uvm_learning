# Phase 3: Scoreboards, Monitors, and Analysis Ports

## 🎯 Learning Objectives

By the end of Phase 3, you will:
1. ✅ Understand the role of Scoreboards in the UVM environment.
2. ✅ Learn about TLM (Transaction Level Modeling) Analysis Ports (`uvm_analysis_port`) and Analysis Exports (`uvm_analysis_imp`).
3. ✅ Create a Scoreboard to compare expected vs actual transactions.
4. ✅ Understand how Monitors extract information from the interface and send it to the Scoreboard.

---

## 📁 Phase 3 File Structure

```
phase3_scoreboards/
├── README_PHASE3.md             # This file
│
├── Components:
│   ├── axi_scoreboard.sv        # TODO 1-4: Implement the scoreboard
│   ├── axi_scoreboard_SOLUTIONS.sv # Solution for the scoreboard
│
```

---

## 🎓 Learning Path

### **Step 1: Scoreboard Basics**
- Read `docs/concepts/02_scoreboard_basics.md`
- Understand what a Scoreboard does (predicting vs checking).
- Learn about TLM Analysis Ports and Exports.

### **Step 2: Implement the Scoreboard**
- Open `axi_scoreboard.sv` and complete the `// TODO`s.
- You will be implementing the write function to receive transactions from the monitor.
- You will implement the checking logic.

### **Step 3: Check Your Understanding**
- Complete **Checkpoint 7** - `docs/checkpoints/checkpoint_07.md`.
- Compare your implementation with `axi_scoreboard_SOLUTIONS.sv`.

---

## 🔑 Key Concepts

### **The Role of the Scoreboard**
The Scoreboard is an analysis component. Its main job is to determine if the DUT is behaving correctly.
It typically does this by:
1. Receiving stimulus (requests) from the master monitor.
2. Generating expected responses (acting as a predictor/reference model).
3. Receiving actual responses from the slave monitor (or bus monitor).
4. Comparing the expected vs actual and reporting errors.

### **TLM Analysis Ports**
Analysis ports are used for broadcasting transactions. A monitor has an `uvm_analysis_port` and calls `port.write(transaction)`. Any component (like a scoreboard or coverage collector) connected to this port must have a corresponding `uvm_analysis_imp` and implement the `write(transaction)` method.