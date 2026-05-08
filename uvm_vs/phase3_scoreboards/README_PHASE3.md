# Phase 3: Scoreboards, Monitors, and Analysis

## 🎯 Learning Objectives

By the end of Phase 3, you will:
1. ✅ Build an `axi_monitor` to observe interface activity non-intrusively.
2. ✅ Understand and implement UVM TLM (Transaction Level Modeling) Analysis Ports and Exports.
3. ✅ Create an `axi_scoreboard` to verify functional correctness by comparing expected vs. actual transactions.
4. ✅ Implement an `axi_subscriber` to collect functional coverage.
5. ✅ Connect all components within the UVM Environment.

---

## 📁 Phase 3 File Structure

```
phase3_scoreboards/
├── README_PHASE3.md             # This file
│
├── Observers:
│   ├── axi_monitor.sv           # TODO 1-2: Capture signals, broadcast to analysis port
│   └── axi_subscriber.sv        # TODO 5-6: Coverage collection
│
├── Verification:
│   └── axi_scoreboard.sv        # TODO 3-4: Compare transactions
│
└── Integration:
    └── env_integration.sv       # TODO 7-8: TLM Connections
```

---

## 🎓 Learning Path

### **Step 1: The Monitor (Observer)**
- Complete `axi_monitor.sv`
- Learn how to convert interface signals back into sequence items.
- Broadcast items using `uvm_analysis_port.write()`.

### **Step 2: The Scoreboard (Checker)**
- Complete `axi_scoreboard.sv`
- Receive items using `uvm_analysis_export` and `uvm_tlm_analysis_fifo`.
- Compare expected results against actual responses.

### **Step 3: The Subscriber (Coverage)**
- Complete `axi_subscriber.sv`
- Understand the `uvm_subscriber` base class.
- Sample functional coverage based on received transactions.

### **Step 4: Environment Integration (Connections)**
- Complete `env_integration.sv`
- Learn the connect_phase().
- Connect monitor ports to scoreboard and subscriber exports.

---

## 🔑 Key Concepts

### **Monitors & Analysis Ports**

```systemverilog
class my_monitor extends uvm_monitor;
  uvm_analysis_port#(my_item) item_port; // Broadcaster

  function void build_phase(uvm_phase phase);
    item_port = new("item_port", this);
  endfunction

  task run_phase(uvm_phase phase);
    my_item item;
    forever begin
      // ... capture signals into item ...
      item_port.write(item); // Broadcast to anyone listening
    end
  endtask
endclass
```

### **Scoreboards & FIFO Connections**

Scoreboards often receive data from multiple sources (e.g., master and slave). FIFOs are used to store incoming items until the scoreboard is ready to compare them.

```systemverilog
class my_scoreboard extends uvm_scoreboard;
  uvm_analysis_export#(my_item)   item_export;
  uvm_tlm_analysis_fifo#(my_item) item_fifo;

  function void build_phase(uvm_phase phase);
    item_export = new("item_export", this);
    item_fifo   = new("item_fifo", this);
  endfunction

  function void connect_phase(uvm_phase phase);
    // Connect export to FIFO's analysis export
    item_export.connect(item_fifo.analysis_export);
  endfunction
endclass
```

---

## 📝 TODO Checklist

### Phase 3A: Monitor Implementation
- [ ] Read `03_analysis_ports_tlm.md` in docs/concepts.
- [ ] Complete TODO 1-2: `axi_monitor.sv`
- [ ] **Complete Checkpoint 7** - `docs/checkpoints/checkpoint_07.md`

### Phase 3B: Scoreboard & Coverage
- [ ] Read `04_scoreboards_coverage.md` in docs/concepts.
- [ ] Complete TODO 3-4: `axi_scoreboard.sv`
- [ ] Complete TODO 5-6: `axi_subscriber.sv`
- [ ] **Complete Checkpoint 8** - `docs/checkpoints/checkpoint_08.md`

### Phase 3C: Integration
- [ ] Complete TODO 7-8: `env_integration.sv`
- [ ] Review all Phase 3 solutions.

---

**Ready? Open axi_monitor.sv and let's begin! 🚀**