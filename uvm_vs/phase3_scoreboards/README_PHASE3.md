# Phase 3: Monitors, Analysis Ports & Scoreboards

## 🎯 Learning Objectives

By the end of Phase 3, you will:
1. Understand the role of monitors in UVM and how they differ from drivers.
2. Master the use of `uvm_analysis_port` to broadcast transactions.
3. Build a scoreboard that compares expected vs. actual data.
4. Learn how to write custom comparators.

---

## 📁 Phase 3 File Structure

```
phase3_scoreboards/
├── README_PHASE3.md             # This file
│
├── Passive Components:
│   ├── axi_monitor.sv           # TODO 1-3: Monitor capturing signals
│   └── axi_monitor_SOLUTIONS.sv # Solutions for monitor
│
└── Analysis Components:
    ├── axi_scoreboard.sv        # TODO 4-6: Scoreboard for checking
    └── axi_scoreboard_SOLUTIONS.sv # Solutions for scoreboard
```

---

## 🎓 Learning Path

### **Step 1: Monitors & Analysis Ports**
- Study and complete `axi_monitor.sv`.
- Learn to capture bus activity non-intrusively.
- Understand how to publish data using `uvm_analysis_port`.

### **Step 2: Scoreboard & Checkers**
- Study and complete `axi_scoreboard.sv`.
- Learn how a scoreboard subscribes to monitor data via `uvm_analysis_imp`.
- Implement expected behavior and transaction comparison.

---

## 🔑 Key Concepts

### **Monitors vs. Drivers**
Drivers *drive* signals onto the interface. Monitors *observe* signals from the interface without changing them. Monitors broadcast what they see to other components (like scoreboards or coverage collectors) using Analysis Ports.

### **Analysis Ports**
```systemverilog
class my_monitor extends uvm_monitor;
  uvm_analysis_port #(my_transaction) ap;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    ap = new("ap", this);
  endfunction

  task run_phase(uvm_phase phase);
    my_transaction tr;
    // ... capture data into tr ...
    ap.write(tr); // Broadcast!
  endtask
endclass
```

---

## 📝 TODO Checklist

- [ ] Complete TODO 1-3: axi_monitor.sv
- [ ] Complete TODO 4-6: axi_scoreboard.sv
- [ ] Read Concept 02: Monitors & Analysis Ports
- [ ] Read Concept 03: Scoreboards & Comparators
- [ ] **Complete Checkpoint 7** - `uvm_vs/docs/checkpoints/checkpoint_07.md`

---

**Ready? Open `axi_monitor.sv` and let's begin! 🚀**
