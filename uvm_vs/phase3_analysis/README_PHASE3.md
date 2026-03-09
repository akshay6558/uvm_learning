# Phase 3: Analysis Components & TLM Communication

## 🎯 Learning Objectives

By the end of Phase 3, you will:
1. ✅ Understand Transaction Level Modeling (TLM) communication in UVM
2. ✅ Implement a UVM Monitor using virtual interfaces and TLM analysis ports
3. ✅ Build a UVM Scoreboard with an expected predictor model
4. ✅ Implement Functional Coverage to measure test effectiveness
5. ✅ Connect analysis components using an Environment

---

## 📁 Phase 3 File Structure

```
phase3_analysis/
├── README_PHASE3.md             # This file
│
├── Analysis Components:
│   ├── axi_monitor.sv           # TODO 1: Monitor implementation
│   ├── axi_scoreboard.sv        # TODO 2: Scoreboard implementation
│   └── axi_coverage.sv          # TODO 3: Functional Coverage implementation
│
├── Environment:
│   └── analysis_env.sv          # TODO 4: Environment connections
│
└── solutions/                   # Complete solutions for reference
    ├── axi_monitor.sv
    ├── axi_scoreboard.sv
    ├── axi_coverage.sv
    └── analysis_env.sv
```

---

## 🎓 Learning Path

### **Step 1: TLM & Monitors**
- Complete `axi_monitor.sv`
- Learn how to observe signals without driving them
- Practice writing to TLM analysis ports
- **Complete Checkpoint 7** - [checkpoint_07.md](../docs/checkpoints/checkpoint_07.md)

### **Step 2: Scoreboards & Predictors**
- Complete `axi_scoreboard.sv`
- Implement an expected behavior model (Predictor)
- Compare predicted vs actual results using TLM FIFOs
- **Complete Checkpoint 8** - [checkpoint_08.md](../docs/checkpoints/checkpoint_08.md)

### **Step 3: Functional Coverage**
- Complete `axi_coverage.sv`
- Define covergroups and coverpoints
- Sample transactions to measure verification progress
- **Complete Checkpoint 9** - [checkpoint_09.md](../docs/checkpoints/checkpoint_09.md)

### **Step 4: Environment Connections**
- Complete `analysis_env.sv`
- Connect monitor analysis ports to scoreboard and coverage
- Understand UVM connect_phase

---

## 🔑 Key Concepts

### **TLM Analysis Ports**

```systemverilog
// Sending component (e.g., Monitor)
uvm_analysis_port#(axi_seq_item) ap;

// Broadcasting a transaction
ap.write(trans);

// Receiving component (e.g., Scoreboard, Coverage)
uvm_analysis_imp#(axi_seq_item, my_component) imp;

// Callback when data is received
virtual function void write(axi_seq_item t);
  // Process transaction
endfunction
```

### **UVM Monitor Structure**

```systemverilog
class my_monitor extends uvm_monitor;
  virtual my_if vif;
  uvm_analysis_port#(my_item) ap;

  virtual task run_phase(uvm_phase phase);
    forever begin
      // Wait for signal events (e.g., valid & ready)
      // Collect data into transaction object
      // Write to analysis port: ap.write(item)
    end
  endtask
endclass
```

---

## 📝 TODO Checklist

- [ ] Read concepts in `docs/concepts/02_tlm_communication.md`
- [ ] Complete TODO 1: `axi_monitor.sv`
- [ ] Complete Checkpoint 7
- [ ] Read concepts in `docs/concepts/03_scoreboards_coverage.md`
- [ ] Complete TODO 2: `axi_scoreboard.sv`
- [ ] Complete Checkpoint 8
- [ ] Complete TODO 3: `axi_coverage.sv`
- [ ] Complete Checkpoint 9
- [ ] Complete TODO 4: `analysis_env.sv`
- [ ] Compare your implementations with the `solutions/` directory

---

## 🎯 Current Focus: Start with axi_monitor.sv

Open [axi_monitor.sv](axi_monitor.sv) and complete TODO 1!

**Next Steps:**
1. Read the file and understand the structure
2. Fill in the TODOs
3. Compare with solution when done
4. Move to next file

---

## 💡 Tips

1. **Passive vs Active** - Monitors never drive signals. They only observe (`wait`, `@(posedge clk)`).
2. **TLM Ports** - Monitors have `analysis_port` (broadcast), Scoreboards have `analysis_export` or `tlm_analysis_fifo` (receive).
3. **Reference Models** - Keep scoreboard predictors simple and independent of RTL implementation details.

---

**Ready? Open axi_monitor.sv and let's begin! 🚀**
