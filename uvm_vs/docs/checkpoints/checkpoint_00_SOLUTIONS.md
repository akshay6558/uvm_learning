# Checkpoint 00: SOLUTIONS

## Q1: OOP Basics
What is the difference between a class, an object, and a handle in SystemVerilog?

**Solution:**
- **Class:** A template/blueprint defining properties and methods.
- **Object:** An actual instance of the class existing in memory.
- **Handle:** A pointer/reference used to access the object in memory.

## Q2: Copy vs. Clone
Given the code below:
```systemverilog
Packet p1, p2;
p1 = new();
p2 = new p1;
```
If `p1` contains a handle `hdr` pointing to a `Header` object, what happens to `hdr` when `p2` is created? Are there two `Header` objects or one?

**Solution:**
Because `p2 = new p1` performs a **shallow copy**, only the properties of `p1` are copied to the new `p2` object. The handle `hdr` is copied, meaning `p1.hdr` and `p2.hdr` both point to the **same, single `Header` object**.

## Q3: Data Structures
Which SystemVerilog data structure is most appropriate for a large sparse memory where only a few addresses are actually written to?

**Solution:**
An **Associative Array**. It allocates memory only when a key (address) is accessed, preventing the need to allocate millions of empty entries. Example: `bit [31:0] mem [int];`

## Q4: Assertions
Write a simple concurrent assertion property (in pseudo-code or SV) that checks: "If signal `valid` goes high, signal `ready` must be high in the exact same clock cycle."

**Solution:**
```systemverilog
property valid_ready_prop;
  @(posedge clk) valid |-> ready;
  // |-> is the overlapping implication operator (same cycle)
  // |=> is non-overlapping (next cycle)
endproperty
```

## Q5: Coverage
What is the purpose of `cross` coverage in a covergroup?

**Solution:**
Cross coverage is used to track the combination of two or more coverpoints simultaneously. For example, ensuring that a "Write" operation happened to both "High" and "Low" address ranges, rather than just knowing that "Writes" happened and "High/Low" addresses were accessed independently.
