# Phase 3: Monitors and Scoreboards

## 🎯 Learning Objectives

By the end of Phase 3, you will:
1. ✅ Understand the role of UVM monitors in passive and active agents
2. ✅ Implement a protocol monitor that translates signals to transactions
3. ✅ Master UVM TLM (Transaction Level Modeling) ports for communication
4. ✅ Build a UVM scoreboard with analysis exports and FIFOs
5. ✅ Implement checking logic for functional verification

---

## 📁 Phase 3 File Structure

```
phase3_monitor_scoreboard/
├── README_PHASE3.md                   # This file
│
├── Monitors:
│   ├── axi_monitor.sv                 # TODO 1-4: Protocol Monitor
│   └── axi_monitor_SOLUTIONS.sv       # Complete working code
│
├── Scoreboards:
│   ├── axi_scoreboard.sv              # TODO 5-8: Verification Scoreboard
│   └── axi_scoreboard_SOLUTIONS.sv    # Complete working code
```

---

## 🎓 Learning Path

### **Step 1: Protocol Monitor** (Passive observation)
- Complete `axi_monitor.sv`
- Understand how to sample signals and build transactions
- Learn to write items to an analysis port

### **Step 2: TLM Communication** (Analysis Ports)
- Connect monitors to scoreboards
- Master `uvm_analysis_port` and `uvm_analysis_export`

### **Step 3: Scoreboard Design** (Verification Logic)
- Complete `axi_scoreboard.sv`
- Manage multiple input streams with `uvm_tlm_analysis_fifo`
- Implement custom comparison and checking logic

---

## 🔑 Key Concepts

### **Monitor Role**

```systemverilog
// Monitors only observe, they never drive!
class axi_monitor extends uvm_monitor;
  uvm_analysis_port #(axi_seq_item) ap;

  virtual task run_phase(uvm_phase phase);
    forever begin
      // 1. Wait for valid transaction on bus
      // 2. Sample signals
      // 3. Create seq_item
      // 4. Send to analysis port: ap.write(item);
    end
  endtask
endclass
```

### **Scoreboard Architecture**

```systemverilog
class axi_scoreboard extends uvm_scoreboard;
  uvm_analysis_export #(axi_seq_item) expected_exp;
  uvm_analysis_export #(axi_seq_item) actual_exp;

  uvm_tlm_analysis_fifo #(axi_seq_item) expected_fifo;
  uvm_tlm_analysis_fifo #(axi_seq_item) actual_fifo;

  // Checking logic runs in run_phase
endclass
```

---

## 📝 TODO Checklist

### Phase 3A: Monitor Implementation
- [ ] Complete TODO 1-4 in `axi_monitor.sv`
- [ ] **Complete Checkpoint 7** - `../docs/checkpoints/checkpoint_07.md`

### Phase 3B: Scoreboard Implementation
- [ ] Complete TODO 5-8 in `axi_scoreboard.sv`
- [ ] **Complete Checkpoint 8** - `../docs/checkpoints/checkpoint_08.md`

---

## 💡 Tips

1. **Monitors are passive:** Never drive signals from a monitor, only sample them.
2. **Analysis Ports:** Remember that `write()` on an analysis port is a void function and does not block.
3. **Scoreboard matching:** Think carefully about how you map expected transactions to actual observed transactions, especially in pipelined protocols.

---

**Ready? Open `axi_monitor.sv` and let's begin! 🚀**
