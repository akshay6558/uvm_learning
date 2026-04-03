# Phase 3: Monitors, Scoreboards & TLM Communication

## 🎯 Learning Objectives

By the end of Phase 3, you will:
1. Understand the role of the Monitor in an active or passive agent.
2. Master TLM (Transaction Level Modeling) ports and exports for inter-component communication.
3. Build an AXI Monitor that observes bus activity and creates transaction items.
4. Design a UVM Scoreboard to verify protocol correctness and data integrity.
5. Learn the difference between in-order and out-of-order checking mechanisms.

---

## 📁 Phase 3 File Structure

```
phase3_scoreboards/
├── README_PHASE3.md             # This file
│
├── Monitor Implementation:
│   ├── axi_monitor.sv           # TODO 1-3: AXI Monitor implementation
│   └── axi_monitor_SOLUTIONS.sv # Complete working solution
│
└── Scoreboard Implementation:
    ├── axi_scoreboard.sv        # TODO 4-6: UVM Scoreboard implementation
    └── axi_scoreboard_SOLUTIONS.sv # Complete working solution
```

---

## 🎓 Learning Path

### **Step 1: Monitor Architecture & TLM**
- Read concept docs: `02_tlm_communication.md` and `03_monitor_architecture.md`.
- Complete `axi_monitor.sv` by implementing TLM analysis ports and observation logic.
- Compare with `axi_monitor_SOLUTIONS.sv` to verify your understanding.

### **Step 2: Scoreboard Design**
- Read concept doc: `04_scoreboard_design.md`.
- Complete `axi_scoreboard.sv` by implementing TLM imp ports, queues/associative arrays for tracking transactions, and the checking logic.
- Compare with `axi_scoreboard_SOLUTIONS.sv`.

### **Step 3: Checkpoints**
- Test your knowledge with Checkpoint 07 (Monitors & TLM) and Checkpoint 08 (Scoreboards).

---

## 🔑 Key Concepts

### **TLM Communication (Analysis Port)**

```systemverilog
// In Monitor (Broadcaster)
uvm_analysis_port#(axi_seq_item) item_collected_port;

// In build_phase
item_collected_port = new("item_collected_port", this);

// Sending data
item_collected_port.write(trans);
```

```systemverilog
// In Scoreboard (Receiver)
uvm_analysis_imp#(axi_seq_item, axi_scoreboard) item_collected_export;

// In build_phase
item_collected_export = new("item_collected_export", this);

// Required implementation function
virtual function void write(axi_seq_item trans);
  // Process the transaction
endfunction
```

---

## 📝 TODO Checklist

- [ ] Complete TODO 1-3: axi_monitor.sv
- [ ] Complete Checkpoint 07 (Monitor & TLM)
- [ ] Complete TODO 4-6: axi_scoreboard.sv
- [ ] Complete Checkpoint 08 (Scoreboard)

---

**Ready? Start by reading `02_tlm_communication.md` and then open `axi_monitor.sv`! 🚀**
