# Phase 3: Scoreboards, Monitors & End-to-End Checking

## 🎯 Learning Objectives

By the end of Phase 3, you will:
1. Understand passive monitoring and its role in verification
2. Master `uvm_analysis_port` and TLM communication
3. Build a robust `uvm_scoreboard` for data checking
4. Implement a predictor model within the scoreboard
5. Connect monitors to the scoreboard in the environment

---

## 📁 Phase 3 File Structure

```
phase3_scoreboards/
├── README_PHASE3.md             # This file
│
├── Passive Components:
│   ├── axi_monitor.sv           # TODO 1: Implement analysis ports and monitoring logic
│   └── axi_monitor_SOLUTION.sv  # Solution reference
│
├── Data Checking:
│   ├── axi_scoreboard.sv        # TODO 2: Build comparator and predictor logic
│   └── axi_scoreboard_SOLUTION.sv # Solution reference
│
└── Integration:
    ├── multi_agent_env_updated.sv # TODO 3: Connect monitor ports to scoreboard exports
    └── multi_agent_env_updated_SOLUTION.sv # Solution reference
```

---

## 🎓 Learning Path

### **Step 1: The AXI Monitor** (Observing the bus)
- Complete `axi_monitor.sv`
- Understand how to passively observe signals without driving them
- Learn to broadcast transactions using `uvm_analysis_port`

### **Step 2: The Scoreboard** (Checking correctness)
- Complete `axi_scoreboard.sv`
- Learn about `uvm_analysis_export` and `uvm_tlm_analysis_fifo`
- Implement a predictor model to generate expected results
- Compare actual results against expected results

### **Step 3: Environment Integration** (Connecting it all)
- Complete `multi_agent_env_updated.sv`
- Learn how to connect analysis ports to analysis exports
- Understand the complete flow of data from interface -> monitor -> scoreboard

---

## 🔑 Key Concepts

### **Analysis Ports (TLM 1.0)**

```systemverilog
// In Monitor: Broadcasting data
uvm_analysis_port #(axi_seq_item) item_collected_port;

// Later...
item_collected_port.write(transaction); // Send to all subscribers
```

### **Scoreboard Architecture**

```systemverilog
// In Scoreboard: Receiving data
uvm_analysis_export #(axi_seq_item) expected_export;
uvm_analysis_export #(axi_seq_item) actual_export;

uvm_tlm_analysis_fifo #(axi_seq_item) expected_fifo;
uvm_tlm_analysis_fifo #(axi_seq_item) actual_fifo;
```

---

## 📝 TODO Checklist

### Phase 3A: Monitors
- [ ] Read Concept 2: `02_monitor_basics.md`
- [ ] Complete TODO 1: `axi_monitor.sv`
- [ ] **Complete Checkpoint 7** - `checkpoint_07.md`

### Phase 3B: Scoreboards
- [ ] Read Concept 3: `03_scoreboard_architecture.md`
- [ ] Complete TODO 2: `axi_scoreboard.sv`
- [ ] Complete TODO 3: `multi_agent_env_updated.sv`
- [ ] **Complete Checkpoint 8** - `checkpoint_08.md`

---

## 🎯 Current Focus: Start with axi_monitor.sv

Open [axi_monitor.sv](axi_monitor.sv) and complete TODO 1!

**Next Steps:**
1. Read the file and understand the structure
2. Fill in the TODOs
3. Compare with solution when done
4. Move to next file

---

## 📚 Reference

- Phase 1 & 2 files
- UVM Cookbook
