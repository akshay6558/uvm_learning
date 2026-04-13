# SystemVerilog Fundamentals: Copy, Clone, Assertions & Coverage

## Object Copying and Cloning
When dealing with objects, simply doing `obj_b = obj_a` just copies the **handle** (pointer), not the actual data.
- **Shallow Copy:** `obj_b = new obj_a`. Copies the top-level properties. If `obj_a` contains handles to other objects, those handles are copied, so both point to the same sub-objects.
- **Deep Copy:** Recursively copies all properties and any sub-objects. Requires a custom `copy()` method.
- **Clone:** Creates a new object and deep-copies the data in one step (often implemented using a virtual `clone()` method).

## SystemVerilog Assertions (SVA)
Assertions check that a design behaves correctly.
- **Immediate Assertions:** Checked continuously like an `if` statement.
- **Concurrent Assertions:** Checked at clock edges. Look for sequences of events over time.

Example:
```systemverilog
property req_ack_prop;
  @(posedge clk) req |-> ##[1:3] ack;
endproperty
assert_req_ack: assert property(req_ack_prop);
```

## Functional Coverage
Measures how much of the design functionality has been exercised by the testbench.
- **Covergroup:** Defines what to measure.
- **Coverpoint:** Specifies a variable or expression to sample.
- **Bins:** Defined ranges or values within a coverpoint.
