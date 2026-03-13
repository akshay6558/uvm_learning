# Phase 3: Intermediate Components - Monitors, Scoreboards, and Coverage

## 🎯 Learning Objectives

By the end of Phase 3, you will:
1. Understand monitor architecture and how to passively observe transactions.
2. Master TLM (Transaction Level Modeling) analysis ports for broadcasting data.
3. Design a UVM scoreboard to compare expected vs. actual behavior using FIFOs.
4. Implement functional coverage using SystemVerilog covergroups and coverpoints.

---

## 📁 Phase 3 File Structure

```
phase3_components/
├── README_PHASE3.md             # This file
│
├── Passive Components:
│   ├── axi_monitor.sv           # TODO 1: Monitor implementation
│   ├── axi_monitor_SOLUTION.sv  # Monitor reference solution
│
├── Verification Components:
│   ├── axi_scoreboard.sv          # TODO 2: Scoreboard implementation
│   ├── axi_scoreboard_SOLUTION.sv # Scoreboard reference solution
│
└── Coverage:
    ├── axi_coverage.sv          # TODO 3: Functional coverage
    └── axi_coverage_SOLUTION.sv # Coverage reference solution
```

---

## 🎓 Learning Path

### **Step 1: Monitor Design**
- Complete `axi_monitor.sv`
- Understand how monitors passively sample interface signals
- Learn how to broadcast transactions via `uvm_analysis_port`

### **Step 2: Scoreboard Design**
- Complete `axi_scoreboard.sv`
- Connect monitor analysis ports to scoreboard analysis exports
- Use `uvm_tlm_analysis_fifo` to buffer transactions
- Implement comparison logic

### **Step 3: Functional Coverage**
- Complete `axi_coverage.sv`
- Define `covergroup` and `coverpoint` for AXI transactions
- Cross coverpoints to define interaction coverage
- Sample coverage from the monitor

---

## 🔑 Key Concepts

### **Monitor Architecture**
Monitors strictly observe interface signals. They NEVER drive signals.
```systemverilog
class axi_monitor extends uvm_monitor;
  uvm_analysis_port#(axi_seq_item) ap; // Used to send data to scoreboard/coverage

  virtual task run_phase(uvm_phase phase);
    // 1. Wait for valid transaction on interface
    // 2. Capture signals into axi_seq_item
    // 3. ap.write(item) -> Send it out!
  endtask
endclass
```

### **Scoreboard Architecture**
Scoreboards use FIFOs to queue incoming items from multiple monitors (e.g., master and slave) before comparison.
```systemverilog
class axi_scoreboard extends uvm_scoreboard;
  uvm_tlm_analysis_fifo#(axi_seq_item) expected_fifo;
  uvm_tlm_analysis_fifo#(axi_seq_item) actual_fifo;

  virtual task run_phase(uvm_phase phase);
    forever begin
      expected_fifo.get(exp_item);
      actual_fifo.get(act_item);
      // compare exp_item and act_item
    end
  endtask
endclass
```

### **Functional Coverage**
Coverage tracks what parts of the design space have been exercised.
```systemverilog
covergroup axi_cg with function sample(axi_seq_item item);
  cp_addr: coverpoint item.addr {
    bins low_range = {[0:32'h0FFF]};
    bins mid_range = {[32'h1000:32'h8FFF]};
  }
  cp_rw: coverpoint item.write_enable;
  cross_addr_rw: cross cp_addr, cp_rw;
endgroup
```

---

## 📝 TODO Checklist

### Phase 3A: Monitor
- [ ] Read Theory: `docs/concepts/02_monitor_architecture.md`
- [ ] Complete TODOs in `axi_monitor.sv`
- [ ] **Complete Checkpoint 7** - `docs/checkpoints/checkpoint_07.md`

### Phase 3B: Scoreboard
- [ ] Read Theory: `docs/concepts/03_scoreboard_design.md`
- [ ] Complete TODOs in `axi_scoreboard.sv`
- [ ] **Complete Checkpoint 8** - `docs/checkpoints/checkpoint_08.md`

### Phase 3C: Coverage
- [ ] Read Theory: `docs/concepts/04_functional_coverage.md`
- [ ] Complete TODOs in `axi_coverage.sv`
- [ ] **Complete Checkpoint 9** - `docs/checkpoints/checkpoint_09.md`

---

**Ready? Start with `axi_monitor.sv`! 🚀**
