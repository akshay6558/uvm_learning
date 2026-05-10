# Concept 7: Assertions (SVA) & Coverage

## SystemVerilog Assertions (SVA)

Assertions are used to verify design intent (properties) automatically. They fail immediately if the condition is not met, saving debugging time.

### Immediate Assertions
Used like an `if` statement within procedural blocks (`always`, `initial`, `task`, `function`). They evaluate instantly without waiting for a clock edge.

```systemverilog
always_comb begin
  if (enable) begin
    assert (data != 0) else $error("Data should not be 0 when enabled");
  end
end
```

### Concurrent Assertions
Evaluated continuously over time, synchronized to a clock. They track sequences of events across multiple cycles.

```systemverilog
// Property definition: If request goes high, grant must go high 1 to 3 cycles later
property req_grant_prop;
  @(posedge clk) req |-> ##[1:3] grant;
endproperty

// Assert the property
assert_req_grant: assert property (req_grant_prop)
  else $error("Grant did not arrive in time!");
```
* `|->` (Overlapping implication): Check RHS on the *same* cycle LHS is true.
* `|=>` (Non-overlapping implication): Check RHS on the *next* cycle after LHS is true.
* `##N`: Delay of N clock cycles.

---

## Functional Coverage

Coverage measures *what* scenarios have been exercised by your tests.

### 1. Covergroups and Coverpoints
A `covergroup` encapsulates coverage definitions. It is instantiated like a class. Inside, `coverpoints` define specific variables to observe.

```systemverilog
class Transaction;
  rand bit [1:0] addr;
  rand bit [7:0] data;

  covergroup cg_trans;
    // Coverpoint for address (automatically creates 4 bins: 0,1,2,3)
    cp_addr: coverpoint addr;

    // Coverpoint with custom bins
    cp_data: coverpoint data {
      bins low = {[0:127]};
      bins high = {[128:255]};
    }

    // Cross coverage: did we see all addresses with both low and high data?
    cx_addr_data: cross cp_addr, cp_data;
  endgroup

  function new();
    cg_trans = new(); // Must instantiate the covergroup!
  endfunction

  function void sample_cov();
    cg_trans.sample(); // Trigger coverage collection when data is valid
  endfunction
endclass
```
