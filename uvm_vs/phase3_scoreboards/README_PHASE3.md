# Phase 3: Scoreboards, Predictors, and TLM Ports

## 🎯 Learning Objectives

By the end of Phase 3, you will:
1. ✅ Understand Transaction Level Modeling (TLM) communication in UVM
2. ✅ Add TLM analysis ports to monitors to broadcast transactions
3. ✅ Create a Predictor component to model expected DUT behavior
4. ✅ Create a Scoreboard component to compare expected vs actual transactions
5. ✅ Master the `uvm_analysis_port`, `uvm_analysis_export`, and `uvm_tlm_analysis_fifo`

---

## 📁 Phase 3 File Structure

```
phase3_scoreboards/
├── README_PHASE3.md               # This file
│
├── TLM Communication:
│   └── axi_monitor_tlm.sv         # TODO 1-2: Add analysis ports to monitor
│
├── Expected Behavior Modeling:
│   └── axi_predictor.sv           # TODO 3-5: Implement reference model
│
└── Comparison:
    └── axi_scoreboard.sv          # TODO 6-8: Compare predicted vs actual
```

---

## 🎓 Learning Path

### **Step 1: TLM Basics in Monitor**
- Understand how monitors passively observe and broadcast
- Complete `axi_monitor_tlm.sv`
- Practice instantiating and writing to `uvm_analysis_port`

### **Step 2: Building the Predictor**
- Understand the role of a predictor (reference model)
- Complete `axi_predictor.sv`
- Implement `write()` function to receive transactions and generate expected outputs

### **Step 3: The Scoreboard Architecture**
- Learn how to connect predictors and comparators in a scoreboard
- Complete `axi_scoreboard.sv`
- Implement TLM FIFOs to buffer transactions for comparison

---

## 🔑 Key Concepts

### **TLM Analysis Ports**

```systemverilog
// In a Monitor (Broadcaster)
class axi_monitor extends uvm_monitor;
  uvm_analysis_port#(axi_seq_item) ap;

  function void build_phase(uvm_phase phase);
    ap = new("ap", this);
  endfunction

  task run_phase(uvm_phase phase);
    // ... observe transaction 'tx' on interface ...
    ap.write(tx); // Broadcast it!
  endtask
endclass
```

### **Analysis Exports & write() implementation**

```systemverilog
// In a Subscriber/Predictor (Receiver)
class axi_predictor extends uvm_subscriber#(axi_seq_item);
  // uvm_subscriber automatically provides an analysis_export

  // Must implement the write function!
  virtual function void write(axi_seq_item t);
    // Process the received transaction 't'
  endfunction
endclass
```

---

## 📝 TODO Checklist

### Phase 3A: TLM Ports
- [ ] Complete TODO 1-2: axi_monitor_tlm.sv
- [ ] **Complete Checkpoint 7** - [checkpoint_07.md](../docs/checkpoints/checkpoint_07.md)

### Phase 3B: Predictors and Scoreboards
- [ ] Complete TODO 3-5: axi_predictor.sv
- [ ] Complete TODO 6-8: axi_scoreboard.sv
- [ ] **Complete Checkpoint 8** - [checkpoint_08.md](../docs/checkpoints/checkpoint_08.md)
- [ ] Review all Phase 3 checkpoint solutions

---

## 🎯 Current Focus: Start with axi_monitor_tlm.sv

Open [axi_monitor_tlm.sv](axi_monitor_tlm.sv) and complete TODO 1!

**Ready? Open axi_monitor_tlm.sv and let's master TLM! 🚀**
