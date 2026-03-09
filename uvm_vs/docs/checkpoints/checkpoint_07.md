# Checkpoint 7: TLM & Monitor Basics

## Task 1: Understanding Monitors vs Drivers

### Question 1: Fill in the comparison table

| Aspect | Monitor | Driver |
|--------|---------|--------|
| Drives signals? | No | Yes |
| Needs virtual interface? | ? | ? |
| Modifies transaction objects? | ? | ? |
| Contains analysis port? | ? | ? |
| Blocks execution waiting for sequencer?| ? | ? |

---

## Task 2: Implement AXI Monitor

### Instructions:
Complete the `axi_monitor.sv` file by implementing the `run_phase` logic to observe AXI write transactions and broadcast them via the analysis port.

### Your Implementation:

```systemverilog
virtual task run_phase(uvm_phase phase);
  axi_seq_item trans;

  // YOUR CODE HERE



endtask
```

---

## Questions to Answer:

### 1. **Why does the Monitor use an `analysis_port` instead of returning data to the sequencer?**
- Your answer:

### 2. **What happens if no one is connected to the Monitor's `analysis_port`?**
- Your answer:

### 3. **Should a Monitor wait for a specific number of clock cycles before sampling data?**
- Your answer:

### 4. **How does the Monitor handle concurrent transactions (e.g., overlapping address and data phases)?**
- Your answer:

---

## Task 3: Passive vs Active Agents

### Requirement:
Explain the difference between configuring an agent as `UVM_ACTIVE` vs `UVM_PASSIVE`. What components are instantiated in each case?

### Your Answer:

```systemverilog
// UVM_ACTIVE Components:
//
//
//

// UVM_PASSIVE Components:
//
//
```

---

## Verification Questions:

### 1. **Draw the data flow from Monitor to Scoreboard:**

```
MONITOR             ENVIRONMENT          SCOREBOARD
   |                     |                  |
   |                     |                  |
   |                     |                  |
```

### 2. **Can a single Monitor be connected to multiple Scoreboards/Coverage collectors?**
- Your answer:

---

## Challenge:

Implement a monitor that detects AXI read transactions instead of writes.

```systemverilog
// Your implementation:




```
