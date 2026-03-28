# Concept 5: SystemVerilog Assertions & Coverage

SystemVerilog Assertions (SVA) and Functional Coverage are two of the most critical features that differentiate SystemVerilog from standard Verilog. SVA helps verify *how* the design behaves, while Coverage measures *how much* of the design's intended behavior has been tested.

## 1. SystemVerilog Assertions (SVA)

Assertions are rules that the design must obey. If an assertion fails, it indicates a bug in the design (or the assertion itself).

### Immediate Assertions

Immediate assertions check a condition at a specific moment in time (like an `if` statement). They execute sequentially within procedural blocks (e.g., `always` or `initial`).

```systemverilog
always @(posedge clk) begin
  if (req) begin
    // Check immediately: Is ack also high right now?
    assert (ack == 1) else $error("Req without Ack!");
  end
end
```

### Concurrent Assertions

Concurrent assertions describe behavior that spans across multiple clock cycles. They are evaluated continuously, concurrent with other design logic.

*   **Property:** Defines the temporal behavior to check.
*   **Sequence:** A building block of a property, describing a series of events over time.
*   **Implication (`|->` or `|=>`):** The core operator of concurrent assertions. It says: "If the antecedent (left side) occurs, then check the consequent (right side)."
    *   `|->` (Overlapping): Consequent checked on the *same* clock cycle.
    *   `|=>` (Non-overlapping): Consequent checked on the *next* clock cycle.
*   **Delay (`##`):** Specifies a delay of a certain number of clock cycles.

```mermaid
graph TD
    A[Clock Edge] --> B{Req High?}
    B -- Yes --> C[Wait 1-3 Cycles]
    C --> D{Ack High?}
    D -- Yes --> E[Pass]
    D -- No --> F[Fail - Error!]
    B -- No --> G[Assertion Ignored]
```

```systemverilog
// Property: If req goes high, ack MUST go high within 1 to 3 cycles
property req_ack_prop;
  @(posedge clk)
  $rose(req) |-> ##[1:3] $rose(ack);
endproperty

// Assertion: Attach the property to the design
assert property (req_ack_prop)
  else $error("Protocol Violation: Ack didn't follow Req within 3 cycles!");
```

## 2. Functional Coverage

Functional coverage is a user-defined metric that answers the question: "Did the testbench exercise all the required scenarios specified in the test plan?"

It is distinct from code coverage (which measures which lines of RTL were executed). Functional coverage measures *intent*.

### Covergroups

A `covergroup` encapsulates the coverage model. It defines what data variables to monitor and what specific values or transitions to track.

*   **Coverpoint:** Specifies a specific variable or expression to track.
*   **Bins:** Define the specific values or ranges of the coverpoint that you care about. SystemVerilog can auto-generate bins, or you can specify them manually.
*   **Cross Coverage:** Tracks the interaction between two or more coverpoints.

```systemverilog
class packet;
  rand bit [3:0] addr;
  rand bit [1:0] cmd; // 0=NOP, 1=READ, 2=WRITE

  // Define Covergroup
  covergroup cg_packet @(posedge clk);

    // Coverpoint for Address
    cp_addr: coverpoint addr {
      bins low    = {[0:3]};
      bins medium = {[4:11]};
      bins high   = {[12:15]};
      // Track specific transitions
      bins trans_low_to_high = (0 => 15);
    }

    // Coverpoint for Command
    cp_cmd: coverpoint cmd {
      bins valid_cmds = {1, 2}; // Only care about READ and WRITE
      illegal_bins nop = {0};   // NOP should never happen in this test
    }

    // Cross Coverage: Did we do a READ and WRITE to every address range?
    cr_addr_cmd: cross cp_addr, cp_cmd;

  endgroup

  function new();
    cg_packet = new(); // Instantiate covergroup
  endfunction

endclass
```

### Coverage Collection

The covergroup must be sampled to collect data. You can sample explicitly by calling the `sample()` method or implicitly using an event trigger (like `@(posedge clk)`).

```systemverilog
packet p = new();

initial begin
  repeat(100) begin
    assert(p.randomize());
    p.cg_packet.sample(); // Explicitly tell covergroup to collect data now
  end
  $display("Coverage: %0f%%", p.cg_packet.get_coverage());
end
```
