# Concept: SystemVerilog Assertions and Coverage

## Assertions
Assertions check that your design behavior matches your intent.

1. **Immediate Assertions:** Executed like a procedural statement (inside `initial` or `always` blocks).
   ```systemverilog
   assert(a == b) else $error("Mismatch!");
   ```
2. **Concurrent Assertions:** Continuously monitored over clock cycles. Used heavily in formal verification and dynamic simulation.
   ```systemverilog
   property req_ack;
     @(posedge clk) req |-> ##1 ack;
   endproperty
   assert property(req_ack);
   ```

## Functional Coverage
Measures *what* features of the design were exercised during simulation (unlike code coverage which just checks what lines of code ran).

- **Covergroup:** Container for coverage.
- **Coverpoint:** Specific variable/expression to track.
- **Cross:** Tracks combinations of multiple coverpoints.

```systemverilog
covergroup cg_bus @(posedge clk);
  cp_addr: coverpoint addr {
    bins low = {[0:100]};
    bins high = {[101:255]};
  }
endgroup
```
