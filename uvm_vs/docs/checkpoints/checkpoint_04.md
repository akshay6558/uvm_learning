# Checkpoint 4: Read Sequences & Mixed Sequences

## Task 1: Implement Read Sequence

### Instructions:
Complete the `axi_read_seq.sv` file by implementing the body() task.

### Your Implementation:

```systemverilog
// Paste your body() task implementation here:




```

---

## Questions to Answer:

### 1. **Why is get_response() MANDATORY for read transactions?**
- Your answer:

### 2. **What's the difference between req and rsp in a read transaction?**
- Your answer:

### 3. **What does rresp == 2'b00 mean?**
- Your answer:

### 4. **Can you have a read sequence without get_response()?**
- Your answer:

### 5. **Write code to read from 3 consecutive addresses (0x1000, 0x1004, 0x1008):**

```systemverilog
// Your code:




```

---

## Task 2: Mixed Read/Write Sequence

### Requirement:
Generate transactions with:
- 70% writes
- 30% reads
- Use `dist` constraint

### Your Solution:

```systemverilog
virtual task body();
  axi_seq_item req, rsp;
  
  // YOUR CODE HERE
  
  
  
endtask
```

---

## Task 3: Write-Read-Back Verification

### Requirement:
1. Write random data to address 0x2000
2. Read from address 0x2000
3. Verify data matches

### Your Solution:

```systemverilog
virtual task body();
  axi_seq_item req, rsp;
  bit [31:0] written_data;
  
  // YOUR CODE HERE
  
  
  
endtask
```

---

## Verification Questions:

### 1. **Draw the flow for a read transaction:**

```
SEQUENCE              DRIVER              DUT
   |                     |                  |
   |                     |                  |
   |                     |                  |
```

### 2. **Why do we need get_response() for reads but not writes?**
- Your reasoning:

### 3. **In mixed sequence, how do you ensure 70/30 distribution?**
- Your approach:

---

## Challenge:

Implement a sequence that:
1. Writes to 5 random addresses
2. Reads from those same 5 addresses
3. Verifies all data matches
4. Prints pass/fail summary

```systemverilog
// Your implementation:




```
