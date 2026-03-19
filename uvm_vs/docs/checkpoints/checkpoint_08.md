# Checkpoint 8: Coverage Concepts

## Task 1: Understanding Functional Coverage

### Question 1: What is the primary purpose of functional coverage?
- Your answer:

### Question 2: How is functional coverage different from code coverage?
- Your answer:

---

## Task 2: Implement Coverage Collection

### Requirement:
You need to collect coverage on an AXI transaction (`axi_seq_item`) address and write enable signals.

### Your Implementation:

```systemverilog
class axi_coverage extends uvm_subscriber #(axi_seq_item);
  `uvm_component_utils(axi_coverage)

  axi_seq_item req;

  // TODO: Define covergroup for address and write enable




  function new(string name, uvm_component parent);
    super.new(name, parent);
    // TODO: Instantiate the covergroup

  endfunction

  virtual function void write(axi_seq_item t);
    // TODO: Copy transaction and sample the covergroup


  endfunction
endclass
```

---

## Task 3: Coverage Definition Questions

### 1. **What is a `coverpoint`?**
- Your answer:

### 2. **What does a `cross` coverage point measure?**
- Your answer:

### 3. **If a bin specifies `bins my_bin = { [10:20] };`, when is this bin hit?**
- Your answer:

---

## Task 4: Advanced Coverage Definitions

### Write a coverpoint for `burst_len` that covers:
- Single transfers (length 1)
- Short bursts (lengths 2-4)
- Medium bursts (lengths 5-8)
- Long bursts (lengths 9-16)

```systemverilog
// Inside covergroup axi_cg:
  coverpoint req.burst_len {
    // YOUR CODE HERE




  }
```

---

## Integration Questions:

### 1. **How does a `uvm_subscriber` receive transactions?**
- Your answer:

### 2. **When defining a covergroup, what does `option.per_instance = 1;` do?**
- Your answer:
