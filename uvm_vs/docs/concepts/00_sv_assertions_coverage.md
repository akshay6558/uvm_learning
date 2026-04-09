# Assertions and Coverage in SystemVerilog

These two features are the pillars of verification: Assertions ensure the design operates correctly (checking), while Coverage ensures you have tested all required scenarios (measuring).

## 1. Assertions

Assertions are statements about the design's intended behavior. If the behavior is violated, the assertion fails and reports an error.

### Immediate Assertions
Used in procedural blocks (`always`, `initial`, tasks, functions). They execute like a regular procedural statement.

```systemverilog
always_ff @(posedge clk) begin
  if (req) begin
    assert (ack == 1) else $error("Ack not received when requested!");
  end
end
```

### Concurrent Assertions
Continuously monitor signals across clock cycles. They are evaluated based on a clocking event.

```systemverilog
property p_req_ack;
  @(posedge clk) req |=> ack; // If req is high, ack must be high next cycle
endproperty

assert property (p_req_ack);
```

## 2. Functional Coverage

Functional coverage measures *what* features of the design have been stimulated. It is user-defined, unlike code coverage (which tools generate automatically).

### Covergroups and Coverpoints
A `covergroup` encapsulates the coverage model. A `coverpoint` defines specific variables or expressions to measure.

```systemverilog
covergroup cg_packet @(posedge clk);
  // Measure the address range
  cp_addr: coverpoint pkt.addr {
    bins low_range  = {[0:15]};
    bins high_range = {[16:31]};
  }

  // Measure specific packet types
  cp_type: coverpoint pkt.ptype {
    bins data = {DATA_PKT};
    bins ctrl = {CTRL_PKT};
  }

  // Measure combinations (Cross coverage)
  cx_addr_type: cross cp_addr, cp_type;
endgroup

// Instantiation
cg_packet cg = new();
```

## The Verification Loop

```mermaid
flowchart TD
    A[Generate Stimulus\n(Sequences)] --> B[Drive to DUT]
    B --> C{Assertions Check\nBehavior}
    C -->|Pass| D[Monitor Collects\nTransactions]
    C -->|Fail| E[Report Error]
    D --> F[Coverage Collector]
    F --> G{Coverage Met?}
    G -->|No| A
    G -->|Yes| H[Verification Complete]
```
