# Phase 3: Verification Components (Monitors & Scoreboards)

## 🎯 Learning Objectives

By the end of Phase 3, you will:
1. ✅ Understand passive vs active agents and their roles
2. ✅ Build an AXI monitor to observe bus activity without driving it
3. ✅ Learn to capture AXI handshakes and convert signals to transactions
4. ✅ Understand TLM (Transaction Level Modeling) Analysis Ports
5. ✅ Build a UVM scoreboard to compare expected vs actual transactions
6. ✅ Implement basic checking logic for AXI read and write operations

---

## 📁 Phase 3 File Structure

```
phase3_verification/
├── README_PHASE3.md             # This file
│
├── Passive Components:
│   ├── axi_monitor.sv           # TODO 1-4: Observation & Data collection
│   └── axi_monitor_solution.sv  # Complete solution for reference
│
└── Checking Components:
    ├── axi_scoreboard.sv        # TODO 5-8: Verification & Checking
    └── axi_scoreboard_solution.sv # Complete solution for reference
```

---

## 🎓 Learning Path

### **Step 1: Monitor Implementation** (Observing the Bus)
- Read concept file: `docs/concepts/05_monitor_implementation.md`
- Complete `axi_monitor.sv`
- Learn how to detect AXI valid/ready handshakes
- Practice packing signals into a `uvm_sequence_item`
- Broadcast the captured item via TLM Analysis Port

### **Step 2: Scoreboard Design** (Verification Logic)
- Read concept file: `docs/concepts/06_scoreboard_design.md`
- Complete `axi_scoreboard.sv`
- Understand how to receive data from monitors via Analysis Exports
- Implement simple memory model to track writes
- Compare read responses against expected data

---

## 🔑 Key Concepts

### **Monitor's Role (Passive Observation)**

```mermaid
graph LR
    DUT[DUT Signals] --> |Valid/Ready Handshake| MON[AXI Monitor]
    MON --> |Analysis Port| TLM[TLM Port]
    TLM --> SB[Scoreboard]
    TLM --> COV[Coverage]
```

A monitor NEVER drives signals. It only samples them on the active clock edge, checking for handshakes.

### **Scoreboard's Role (Checking)**

```mermaid
graph TD
    M_MON[Master Monitor] --> |TLM Write| SB[Scoreboard]
    S_MON[Slave Monitor] --> |TLM Read Response| SB

    subgraph Scoreboard
        MEM[(Internal Memory Model)]
        CMP{Comparator}
    end

    SB --> MEM
    SB --> CMP
```

The scoreboard is the brain of the testbench. It maintains the expected state and checks actual responses against it.

---

## 📝 TODO Checklist

### Phase 3A: Monitor
- [ ] Read `05_monitor_implementation.md`
- [ ] Complete TODO 1-4: `axi_monitor.sv`
- [ ] **Complete Checkpoint 7** - `docs/checkpoints/checkpoint_07.md`
- [ ] Compare implementation with `axi_monitor_solution.sv`

### Phase 3B: Scoreboard
- [ ] Read `06_scoreboard_design.md`
- [ ] Complete TODO 5-8: `axi_scoreboard.sv`
- [ ] **Complete Checkpoint 8** - `docs/checkpoints/checkpoint_08.md`
- [ ] Compare implementation with `axi_scoreboard_solution.sv`

---

## 🎯 Current Focus: Start with Monitor Concepts

Open `docs/concepts/05_monitor_implementation.md` and read the theory before starting the hands-on practice.

---

**Ready? Open the concepts and let's begin! 🚀**
