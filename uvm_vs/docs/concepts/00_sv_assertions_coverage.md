# Concept 0: SystemVerilog Assertions & Functional Coverage

## Verification Triangle

The verification triangle represents the three pillars of a complete testbench:

1. **Stimulus:** Creating random transactions (Sequences, Sequences Items).
2. **Checking:** Verifying behavior (Scoreboard, Assertions).
3. **Coverage:** Measuring how much of the design/functionality was exercised.

### 1. SystemVerilog Assertions (SVA)

Assertions specify the expected behavior of a design and continuously check for violations during simulation. They are a form of "white-box" testing (placed inside the RTL) or "grey-box" (bound to interfaces).

#### Types of Assertions

- **Immediate Assertions:** Like `if` statements. Checked immediately at the point of execution.
  ```systemverilog
  always_comb begin
    assert (a == b) else $error("a does not equal b!");
  end
  ```

- **Concurrent Assertions:** Clock-based. They observe sequences of events over time.
  ```systemverilog
  property p_req_ack;
    @(posedge clk) req |=> ##[1:3] ack; // If req is high, ack must follow in 1 to 3 cycles.
  endproperty

  assert property(p_req_ack) else $error("ACK violation!");
  ```

#### Operators
- `|->` (Overlapping Implication): The consequent starts evaluating on the SAME cycle as the antecedent.
- `|=>` (Non-Overlapping Implication): The consequent starts evaluating on the NEXT cycle.
- `##[n:m]` (Delay): Wait between n and m cycles.

### 2. Functional Coverage

Functional coverage answers the question: "Did we test what we needed to test?" It is distinct from code coverage (which checks if every line/branch executed).

#### `covergroup`

A `covergroup` is the main construct for defining coverage models.

- **Coverpoints:** Specify which variables to track.
- **Bins:** Define specific values or ranges of values to group together.

```systemverilog
class packet;
  rand bit [3:0] size;
  rand bit [1:0] kind;

  // Define covergroup
  covergroup cg;
    cp_size: coverpoint size {
      bins small  = { [0:3] };
      bins medium = { [4:11] };
      bins large  = { [12:15] };
    }
    cp_kind: coverpoint kind; // Automatically creates bins 0, 1, 2, 3

    // Cross coverage: measures combinations
    cx_size_kind: cross cp_size, cp_kind;
  endgroup

  function new();
    cg = new(); // Instantiate the covergroup
  endfunction

  // Call sample() whenever new data is generated/received
  function void post_randomize();
    cg.sample();
  endfunction
endclass
```

## How to use in UVM?

- **Assertions** are usually written inside interfaces (`axi_if.sv`) or RTL directly. Monitors will capture the resulting state, but the SVA engine natively logs failures.
- **Coverage** models are typically instantiated inside the `uvm_subscriber` (like a coverage collector) or the monitor. The monitor receives transactions from the bus and calls `cg.sample()` on the extracted data.

## Notes Section (Fill as you learn):

### Questions I had:
1. What is the difference between code coverage and functional coverage?
   - Answer: Code coverage tells you if the RTL executed every line/state. Functional coverage tells you if the testbench actually generated all the meaningful *features/scenarios* defined in your test plan (e.g., did we ever see a read following a write to the exact same address?).

### Ah-ha moments:
1.

### Things to remember:
1. You must explicitly call `.sample()` on your covergroup for coverage to be collected!
