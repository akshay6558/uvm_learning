# Checkpoint 6: Virtual Sequences & Multi-Agent Coordination

## Task 1: Understanding Virtual Sequences

### Question 1: What is a virtual sequence?
- Your answer:

### Question 2: Fill in the comparison

| Aspect | Regular Sequence | Virtual Sequence |
|--------|-----------------|------------------|
| Runs on? | One sequencer | ? |
| Generates transactions? | Yes | ? |
| Uses start_item/finish_item? | Yes | ? |
| Uses seq.start()? | No | ? |
| Purpose? | Generate traffic | ? |

---

## Task 2: Implement Virtual Sequence

### Requirement:
Create a virtual sequence that coordinates:
- 1 master sequencer
- 2 slave sequencers

### Your Implementation:

```systemverilog
class axi_virtual_seq extends uvm_sequence;
  `uvm_object_utils(axi_virtual_seq)
  
  // TODO: Declare sequencer handles
  
  
  
  virtual task body();
    // YOUR CODE HERE
    
    
    
  endtask
endclass
```

---

## Questions to Answer:

### 1. **Why are sequencer handles needed in virtual sequence?**
- Your answer:

### 2. **Why use fork/join_none for slave sequences?**
- Your answer:

### 3. **How does test pass sequencer handles to virtual sequence?**
- Your answer:

### 4. **Can virtual sequence itself generate transactions?**
- Your answer:

### 5. **Why does virtual sequence start with null?**
```systemverilog
vseq.start(null);  // Why null?
```
- Your answer:

---

## Task 3: Sequencer Handle Passing

### Show how to pass handles from test to virtual sequence:

```systemverilog
// In test:
virtual task run_phase(uvm_phase phase);
  axi_virtual_seq vseq;
  
  vseq = axi_virtual_seq::type_id::create("vseq");
  
  // YOUR CODE HERE - Pass handles
  
  
  
  vseq.start(?);  // What goes here?
endtask
```

---

## Task 4: Execution Patterns

### Pattern 1: Sequential Execution
```systemverilog
// Start seq1, wait for it to finish, then start seq2
// YOUR CODE:


```

### Pattern 2: Parallel Execution
```systemverilog
// Start both sequences, wait for both to finish
// YOUR CODE:


```

### Pattern 3: Fire and Forget
```systemverilog
// Start both sequences in background, don't wait
// YOUR CODE:


```

### Pattern 4: Reactive + Proactive
```systemverilog
// Start slave (runs forever) in background, master in foreground
// YOUR CODE:


```

---

## Scenario-Based Questions:

### Scenario 1: Write to Slave1, Read from Slave2

**Requirement:** Master writes 0xDEADBEEF to address 0x0000 (Slave1), then reads from address 0x1000 (Slave2).

```systemverilog
// How would you implement this in virtual sequence?
// YOUR CODE:




```

### Scenario 2: Synchronized Multi-Slave Access

**Requirement:** Master writes to both slaves simultaneously, then reads from both.

```systemverilog
// YOUR CODE:




```

---

## Verification Questions:

### 1. **Draw the component hierarchy:**

```
Test
 └── Environment
      └── ?
           └── ?
```

### 2. **Why can't virtual sequence use start_item()/finish_item()?**
- Your answer:

### 3. **What happens if you forget to set sequencer handles?**
- Your answer:

### 4. **Can you have nested virtual sequences?**
- Your answer:

---

## Challenge:

Implement a virtual sequence that:
1. Starts 2 slave sequences (run forever)
2. Master writes to 10 addresses (alternating Slave1/Slave2)
3. Master reads back all 10 addresses
4. Verifies all data matches
5. Stops slaves and prints summary

```systemverilog
class advanced_virtual_seq extends uvm_sequence;
  axi_sequencer       master_seqr;
  axi_slave_sequencer slave1_seqr;
  axi_slave_sequencer slave2_seqr;
  
  virtual task body();
    // YOUR IMPLEMENTATION
    
    
    
  endtask
endclass
```

---

## Integration Questions:

### 1. **Complete the connection flow:**

```
Test
 └── Creates: ?
      └── Contains: ?
           └── Contains: ?
                └── start() called on: ?
```

### 2. **What's the role of each component?**
- Test: 
- Environment: 
- Agent: 
- Sequencer: 
- Driver: 
- Virtual Sequence: 

### 3. **Why do we need virtual sequences in SoC verification?**
- Your answer:
