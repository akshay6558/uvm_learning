# 00c. SystemVerilog Assertions & Coverage

Verification is not just about driving stimulus; it's about checking correctness (Assertions) and measuring completeness (Coverage).

## 1. SystemVerilog Assertions (SVA)

Assertions check that a specific design property holds true.

- **Immediate Assertions:** Executed like a normal procedural statement (e.g., inside an `always` block).
- **Concurrent Assertions:** Evaluated continuously based on a clock edge.

```mermaid
graph TD
    A[Property Definition] --> B[Sequence Definition]
    B --> C[Assertion Directive 'assert property']
    C --> D{Pass/Fail/Vacuous}
```

Example Concurrent Assertion:
```systemverilog
property req_ack_prop;
  @(posedge clk) req |=> ##[1:3] ack;
endproperty
assert property (req_ack_prop) else $error("ACK did not follow REQ!");
```
*(If req is high, on the next clock, ack must be high within 1 to 3 cycles)*

## 2. Functional Coverage

Measures *what* features of the design have been exercised by the stimulus.

- **Covergroup:** Container for coverage elements.
- **Coverpoint:** Specifically targets a variable or expression.
- **Cross:** Tracks the combination of two or more coverpoints.

```systemverilog
covergroup cg_transaction @(posedge clk);
  cp_addr: coverpoint addr {
    bins low  = {[0:255]};
    bins high = {[256:511]};
  }
  cp_rw: coverpoint rw;

  cx_addr_rw: cross cp_addr, cp_rw; // Did we do a Read to low addr? Write to high addr?
endgroup
```
