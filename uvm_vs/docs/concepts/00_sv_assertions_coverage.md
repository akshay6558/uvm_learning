# Concept 00: Assertions and Coverage

Verification is about ensuring the design does what it should (Coverage) and doesn't do what it shouldn't (Assertions).

## 🛡️ SystemVerilog Assertions (SVA)

Assertions are used to validate design behavior. If an assertion fails, it usually points to a bug in the RTL.

### Immediate Assertions
Checked immediately like an `if` statement. Usually used inside procedural blocks (like inside classes or testbenches).
```systemverilog
always_comb begin
  assert(a != 0) else $error("Division by zero!");
  c = b / a;
end
```

### Concurrent Assertions
Checked over time (clock cycles). Used to verify protocols.
```systemverilog
// If req is high, ack must go high within 1 to 3 cycles
property req_ack_prop;
  @(posedge clk) req |-> ##[1:3] ack;
endproperty

assert property(req_ack_prop);
```

## 🎯 Functional Coverage

Coverage measures *what* we have tested. While code coverage tells us what lines of RTL were executed, Functional Coverage tells us if specific features/values were exercised.

### Covergroups, Coverpoints, and Bins

- **Covergroup:** A container for coverage metrics.
- **Coverpoint:** A specific variable or expression you are tracking.
- **Bins:** Specific values or ranges of values within a coverpoint.

```systemverilog
class Packet;
  rand bit [3:0] addr;

  covergroup cg_addr;
    cp_addr: coverpoint addr {
      bins low = {[0:3]};
      bins mid = {[4:11]};
      bins high = {[12:15]};
    }
  endgroup

  function new();
    cg_addr = new(); // Instantiate covergroup
  endfunction

  function void sample();
    cg_addr.sample(); // Collect coverage
  endfunction
endclass
```
