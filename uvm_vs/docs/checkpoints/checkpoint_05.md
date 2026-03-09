# Checkpoint 5: Slave Components & Reactive Sequences

## Task 1: Understanding Master vs Slave

### Question 1: Fill in the comparison table

| Aspect | Master Sequence Item | Slave Sequence Item |
|--------|---------------------|---------------------|
| What fields are randomized? | addr, data, write_enable | ? |
| What fields are received? | bresp, rdata, rresp | ? |
| Who initiates transaction? | ? | ? |
| Sequence type? | Proactive | ? |

---

## Task 2: Implement Slave Response Sequence

### Instructions:
Complete the slave sequence that responds to master requests.

### Your Implementation:

```systemverilog
virtual task body();
  axi_slave_seq_item rsp;
  
  // YOUR CODE HERE
  
  
  
endtask
```

---

## Questions to Answer:

### 1. **Why does slave sequence run forever?**
- Your answer:

### 2. **How does slave know what address master is accessing?**
- Your answer:

### 3. **What happens if slave sequence doesn't call start_item()?**
- Your answer:

### 4. **Difference between master sequence and slave sequence?**
- Master: 
- Slave:

---

## Task 3: Implement Slave Driver Logic

### Requirement:
Complete the slave driver that:
1. Waits for master request
2. Gets response from sequence
3. Populates addr/wdata from master
4. Drives response back

### Your Implementation:

```systemverilog
virtual task run_phase(uvm_phase phase);
  axi_slave_seq_item rsp;
  
  forever begin
    // YOUR CODE HERE
    
    
    
  end
endtask
```

---

## Task 4: Master vs Slave Driver Comparison

### Fill in the table:

| Step | Master Driver | Slave Driver |
|------|--------------|--------------|
| 1. Wait for? | Sequence ready | ? |
| 2. Get item from? | Sequencer | ? |
| 3. What to drive? | Request (addr, data) | ? |
| 4. When to respond? | After DUT responds | ? |

---

## Conceptual Questions:

### 1. **Why does slave driver populate rsp.addr AFTER get_next_item()?**
- Your reasoning:

### 2. **In real hardware, how would slave driver detect master request?**
- Your answer:

### 3. **Can a slave driver drive transactions proactively?**
- Your answer:

### 4. **Draw the reactive sequence flow:**

```
MASTER              SLAVE DRIVER         SLAVE SEQUENCE
  |                      |                      |
  |                      |                      |
  |                      |                      |
```

---

## Challenge:

Implement a slave sequence that:
1. Stores write data in memory
2. Returns stored data for reads
3. Returns SLVERR for addresses > 0x1000
4. Adds random delay (0-5 cycles)

```systemverilog
class smart_slave_seq extends uvm_sequence#(axi_slave_seq_item);
  bit [31:0] memory [bit[31:0]];
  
  virtual task body();
    // YOUR IMPLEMENTATION
    
    
    
  endtask
endclass
```
