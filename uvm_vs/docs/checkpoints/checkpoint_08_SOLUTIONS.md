# Checkpoint 8 Solutions

## Task 1: Shallow vs Deep Copy
**Question 1:** At the end of the `initial` block, what are the values of `pkt_orig.data` and `pkt_orig.hdr.id`?

**Answer:**
- `pkt_orig.data` is `10`.
- `pkt_orig.hdr.id` is `2`.

**Explanation:** A shallow copy creates a new `packet` object (`pkt_copy`), so modifying `pkt_copy.data` does not affect `pkt_orig.data`. However, the inner `header` object is NOT copied; the handle `pkt_copy.hdr` points to the exact same inner object as `pkt_orig.hdr`. Modifying `pkt_copy.hdr.id` changes the shared object.

---

## Task 2: UVM Clone
**Question 2:** In UVM, why do we use `clone()` instead of writing a manual shallow copy, and what two steps does `clone()` perform internally?

**Answer:**
We use `clone()` because it handles UVM factory registration and guarantees that new objects are created with the correct subclass type, even if the user implemented factory overrides.

Internally, `clone()` performs:
1. `create()`: Allocates memory for a new object using the factory.
2. `copy()`: Copies the properties from the original object to the newly created object by executing the `do_copy()` method.

---

## Task 3: Assertions
**Question 3:** Write a concurrent assertion for the following behavior: If `REQ` goes high, `ACK` must go high exactly 3 clock cycles later.

**Answer:**
```systemverilog
property p_req_ack;
  @(posedge clk) disable iff(!rst_n)
  REQ |-> ##3 ACK;
endproperty

A_REQ_ACK_CHK: assert property(p_req_ack)
  else $error("ACK did not go high 3 cycles after REQ");
```

---

## Task 4: Coverage
**Question 4:** If `data` hits the value `50` multiple times during the simulation, will that increase the coverage percentage for `cp_data`? Why or why not?

**Answer:**
No. `50` does not fall into any explicitly defined bins (`low` is 0-10, `high` is 90-100). Therefore, it is ignored by the coverpoint and does not contribute to the coverage metric.