# Concept 5: Assertions and Coverage

## Assertions (SVA)
Assertions check that your design obeys the rules. If a rule is broken, the assertion fails.

### Immediate Assertions
Used in procedural blocks (like `always` or `initial`). They evaluate immediately like an `if` statement.

```systemverilog
always_comb begin
  assert (req == 1'b1) else $error("Req must be 1!");
end
```

### Concurrent Assertions
Tied to a clock. They evaluate behavior over time (multiple cycles). This is the power of SVA (SystemVerilog Assertions).

```systemverilog
property req_ack_handshake;
  @(posedge clk) req |=> ##[1:3] ack; // If req is high, ack must follow in 1 to 3 cycles
endproperty

assert property(req_ack_handshake);
```

```mermaid
sequenceDiagram
    participant CLK
    participant REQ
    participant ACK
    Note over CLK,ACK: |=> (next cycle) ##[1:3] (within 3 cycles)
    CLK->>REQ: Cycle 1: High
    CLK->>ACK: Cycle 2,3,4: High (Valid)
```

## Functional Coverage
While Code Coverage measures what lines of RTL were executed, Functional Coverage measures *what features were tested*.

### Covergroups and Coverpoints
- **Covergroup**: The container for coverage models.
- **Coverpoint**: A specific variable you want to measure.
- **Bins**: The specific values (or ranges) a coverpoint must hit to be 100% covered.

```systemverilog
covergroup mem_cg @(posedge clk);
  // Measure addresses accessed
  cp_addr: coverpoint addr {
    bins low_mem  = {[0:99]};
    bins high_mem = {[100:255]};
  }
  // Measure if we did both reads and writes
  cp_rw: coverpoint write_enable;
endgroup

mem_cg cg_inst = new(); // Must instantiate the covergroup!
```

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1. Assertions find bugs (checking). Coverage proves you looked for bugs (completeness).
