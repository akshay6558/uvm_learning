# Checkpoint 9: Functional Coverage

## Task 1: Understanding Coverage Concepts

### Question 1: Code Coverage vs Functional Coverage

| Aspect | Code Coverage | Functional Coverage |
|--------|---------------|---------------------|
| What it measures | ? | ? |
| How it is defined | ? | ? |
| Meaning of 100% | ? | ? |
| Focus | RTL Lines/Branches | ? |

---

## Task 2: Implement AXI Functional Coverage

### Instructions:
Complete the `axi_coverage.sv` file by defining a covergroup for AXI transactions (address ranges, operation types).

### Your Implementation:

```systemverilog
class axi_coverage extends uvm_subscriber #(axi_seq_item);
  `uvm_component_utils(axi_coverage)

  axi_seq_item cov_tr;

  covergroup axi_cg;
    // YOUR CODE HERE
    // Define coverpoints for address and op_type
    // Define bins
    // Define cross coverage
  endgroup

  // Implement required write function
  virtual function void write(axi_seq_item t);
    // YOUR CODE HERE
  endfunction

endclass
```

---

## Questions to Answer:

### 1. **Why does the Coverage class extend `uvm_subscriber`?**
- Your answer:

### 2. **What does `option.per_instance = 1` do inside a covergroup?**
- Your answer:

### 3. **When does the `sample()` function get called?**
- Your answer:

### 4. **How do bins limit the size of the coverage database?**
- Your answer:

---

## Task 3: Cross Coverage Implementation

### Requirement:
Implement a cross-coverage definition that verifies every operation type (read/write) has occurred in every defined address range (low, medium, high).

### Your Solution:

```systemverilog
covergroup cross_cg;
  // Address coverpoint
  cp_addr: coverpoint cov_tr.addr {
    // Define bins
  }

  // Op type coverpoint
  cp_type: coverpoint cov_tr.op_type {
    // Define bins
  }

  // Cross coverage
  // YOUR CODE HERE
endgroup
```

---

## Verification Questions:

### 1. **If cross coverage is missing a specific bin, what should you do?**
- Your answer:

### 2. **Can coverage be collected by a Monitor directly? Why or why not?**
- Your reasoning:

---

## Challenge:

Implement functional coverage for burst transactions, measuring burst lengths (1, 4, 8, 16) crossed with burst types (FIXED, INCR, WRAP).

```systemverilog
// Your implementation outline:




```
