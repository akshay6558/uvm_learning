# Checkpoint 8: Copy/Clone, SVA & Coverage

## Task 1: Shallow vs Deep Copy
Look at the following SystemVerilog code and answer the questions.

```systemverilog
class header;
  int id;
endclass

class packet;
  int data;
  header hdr;

  function new();
    hdr = new();
  endfunction
endclass

initial begin
  packet pkt_orig = new();
  packet pkt_copy;

  pkt_orig.data = 10;
  pkt_orig.hdr.id = 1;

  pkt_copy = new pkt_orig; // Shallow copy

  pkt_copy.data = 20;
  pkt_copy.hdr.id = 2;
end
```

**Question 1:** At the end of the `initial` block, what are the values of:
- `pkt_orig.data`?
- `pkt_orig.hdr.id`?

Your Answer:
[Type your answer here]

---

## Task 2: UVM Clone
**Question 2:** In UVM, why do we use `clone()` instead of writing a manual shallow copy, and what two steps does `clone()` perform internally?

Your Answer:
[Type your answer here]

---

## Task 3: Assertions
Write a concurrent assertion for the following behavior:
- If `REQ` goes high, `ACK` must go high exactly 3 clock cycles later.

**Question 3:** Write the property or assertion.

Your Answer:
[Type your answer here]

---

## Task 4: Coverage
```systemverilog
covergroup cg_example;
  cp_data: coverpoint data {
    bins low = {[0:10]};
    bins high = {[90:100]};
  }
endgroup
```

**Question 4:** If `data` hits the value `50` multiple times during the simulation, will that increase the coverage percentage for `cp_data`? Why or why not?

Your Answer:
[Type your answer here]