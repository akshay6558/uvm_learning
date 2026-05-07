# Phase 3: Scoreboards, Coverage & Analysis Ports

## 🎯 Learning Objectives

By the end of Phase 3, you will:
1. Understand the role of Scoreboards in the UVM environment.
2. Master `uvm_analysis_port` and `uvm_analysis_export` for TLM communication.
3. Learn how to implement `uvm_tlm_analysis_fifo` to store transactions.
4. Build an `axi_scoreboard` to predict and compare AXI read/write transactions.
5. Understand how functional coverage fits into the verification plan.

---

## 📁 Phase 3 File Structure

```
phase3_scoreboards/
├── README_PHASE3.md                  # This file
│
├── Scoreboard Implementation:
│   ├── axi_scoreboard.sv             # TODO 1-4: Scoreboard implementation
│   └── axi_scoreboard_SOLUTIONS.sv   # Reference solution
│
```

---

## 🎓 Learning Path

### **Step 1: TLM Communication & Scoreboard Basics**
- Read `../docs/concepts/02_scoreboard_basics.md`.
- Understand the difference between `uvm_analysis_port` (broadcasting) and `uvm_analysis_export` / `uvm_tlm_analysis_fifo` (receiving).

### **Step 2: AXI Scoreboard Implementation**
- Complete `axi_scoreboard.sv`.
- Learn how to instantiate and connect analysis FIFOs in the `build_phase`.
- Implement `run_phase` logic to retrieve expected and actual transactions.
- Compare memory data for write/read sequences.

### **Step 3: Verification & Review**
- **Complete Checkpoint 7** - `../docs/checkpoints/checkpoint_07.md`.
- Compare your implementation with `axi_scoreboard_SOLUTIONS.sv`.

---

## 🔑 Key Concepts

### **Analysis Ports and FIFOs**

```systemverilog
// Components broadcasting data
uvm_analysis_port #(axi_seq_item) item_collected_port;

// Scoreboard receiving data
uvm_analysis_export #(axi_seq_item) item_collected_export;
uvm_tlm_analysis_fifo #(axi_seq_item) item_collected_fifo;
```

### **Comparing Transactions**

```systemverilog
// In run_phase:
forever begin
  actual_fifo.get(actual_item);
  expected_fifo.get(expected_item);

  if (actual_item.data != expected_item.data) begin
    `uvm_error("SCB_FAIL", "Data mismatch!")
  end else begin
    `uvm_info("SCB_PASS", "Data match!", UVM_LOW)
  end
end
```

---

## 📝 TODO Checklist

- [ ] Read Scoreboard Concepts documentation.
- [ ] Complete TODO 1: Declare Analysis Exports and FIFOs.
- [ ] Complete TODO 2: Instantiate FIFOs in `build_phase` and connect exports.
- [ ] Complete TODO 3: Implement memory model/expected queue logic.
- [ ] Complete TODO 4: Implement comparison logic in `run_phase`.
- [ ] Complete Checkpoint 7.

---

**Ready? Let's start building the Scoreboard! 🚀**
