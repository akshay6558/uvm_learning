# Phase 3: TLM, Scoreboards, and Coverage

## 🎯 Learning Objectives

By the end of Phase 3, you will:
1. ✅ Understand Transaction Level Modeling (TLM)
2. ✅ Implement TLM analysis ports in a monitor
3. ✅ Build a scoreboard with `uvm_tlm_analysis_fifo`
4. ✅ Implement robust comparison logic for AXI transactions
5. ✅ Add functional coverage to your components

---

## 📁 Phase 3 File Structure

```
phase3_scoreboards/
├── README_PHASE3.md                  # This file
│
├── Monitor updates:
│   ├── axi_monitor.sv                # TODO 1: Add analysis port
│   └── axi_monitor_SOLUTIONS.sv      # Complete monitor solution
│
├── Scoreboard implementation:
│   ├── axi_scoreboard.sv             # TODO 2: Scoreboard structure & logic
│   └── axi_scoreboard_SOLUTIONS.sv   # Complete scoreboard solution
│
└── Subscriber/Coverage:
    ├── axi_coverage.sv               # TODO 3: Implement uvm_subscriber
    └── axi_coverage_SOLUTIONS.sv     # Complete coverage solution
```

---

## 🎓 Learning Path

### **Step 1: The Monitor (Broadcaster)**
- Complete `axi_monitor.sv`
- Add `uvm_analysis_port`
- Learn how to broadcast transactions safely

### **Step 2: The Scoreboard (Comparer)**
- Complete `axi_scoreboard.sv`
- Use `uvm_tlm_analysis_fifo`
- Build queue-based comparison for in-order execution
- Understand predictor vs actual results

### **Step 3: Functional Coverage (Observer)**
- Complete `axi_coverage.sv`
- Implement a `uvm_subscriber`
- Write covergroups for AXI transactions

---

## 🔑 Key Concepts

### **TLM Analysis Ports**

```systemverilog
// In monitor (Broadcaster)
uvm_analysis_port #(axi_seq_item) item_collected_port;

// In build_phase
item_collected_port = new("item_collected_port", this);

// When data is ready
item_collected_port.write(cloned_item);
```

### **Analysis FIFOs in Scoreboard**

```systemverilog
// In scoreboard (Receiver)
uvm_tlm_analysis_fifo #(axi_seq_item) exp_fifo;
uvm_tlm_analysis_fifo #(axi_seq_item) act_fifo;

// In run_phase
forever begin
  exp_fifo.get(exp_item);
  act_fifo.get(act_item);
  // Compare exp_item vs act_item
end
```

---

## 📝 TODO Checklist

### Phase 3A: Monitor Updates
- [ ] Complete TODO 1: axi_monitor.sv
- [ ] Test the monitor independently

### Phase 3B: Scoreboard Implementation
- [ ] Complete TODO 2: axi_scoreboard.sv
- [ ] Ensure proper comparison logic

### Phase 3C: Coverage Implementation
- [ ] Complete TODO 3: axi_coverage.sv

### Checkpoints
- [ ] **Complete Checkpoint 7** - [checkpoint_07.md](../docs/checkpoints/checkpoint_07.md)

---

## 🎯 Current Focus: Start with axi_monitor.sv

Open [axi_monitor.sv](axi_monitor.sv) and complete TODO 1!

**Next Steps:**
1. Read the file and understand the structure
2. Fill in the TODOs
3. Compare with solution when done
4. Move to next file
