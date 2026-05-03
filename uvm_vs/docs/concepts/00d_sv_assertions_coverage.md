# Concept 00d: Assertions and Coverage in SystemVerilog

Verification isn't just about driving signals; it's about checking rules (Assertions) and measuring progress (Coverage).

## 1. SystemVerilog Assertions (SVA)

Assertions check if the design meets its specification.
* **Immediate Assertions:** Executed procedurally like an `if` statement. Usually placed in procedural blocks (`always_comb`, `initial`).
* **Concurrent Assertions:** Continuously monitored alongside the clock. Defined using `property` blocks. They can describe complex temporal sequences over multiple clock cycles.

### Concurrent Assertion Example
"When `req` goes high, `ack` must arrive 1 to 3 cycles later."
```systemverilog
property p_req_ack;
  @(posedge clk) req |-> ##[1:3] ack;
endproperty
```

```mermaid
sequenceDiagram
    participant CLK
    participant REQ
    participant ACK
    CLK->>REQ: posedge (req=1)
    Note over REQ,ACK: Wait 1 to 3 cycles (##[1:3])
    CLK->>ACK: posedge (ack=1) - PASS!
```

## 2. Functional Coverage

Code coverage tells you what lines executed. **Functional coverage** tells you if the *features* were exercised.

* **Covergroup:** A container for coverage definitions, usually tied to a sampling event (like a clock edge or a custom `sample()` call).
* **Coverpoint:** An expression or variable being sampled.
* **Bins:** Specific values or ranges we care about.

```systemverilog
covergroup cg_address @(posedge clk);
  cp_addr: coverpoint address {
    bins zero  = {0};
    bins low   = {[1:100]};
    bins high  = {[101:255]};
  }
endgroup
```
By defining bins, we map abstract requirements ("Test low and high addresses") to concrete metric goals.
