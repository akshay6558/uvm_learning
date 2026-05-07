# Concept 0d: Assertions & Coverage

Verification involves driving stimulus and checking results. Assertions and coverage are the two primary mechanisms for checking logic and measuring test completeness.

## 1. SystemVerilog Assertions (SVA)
Assertions check that a specific property or design rule holds true during simulation.

### Immediate Assertions
- Evaluated like a procedural statement (inside `always_comb`, `initial`, tasks, etc.).
- Does not span across clock cycles.

```systemverilog
always_comb begin
  check_valid: assert (enable == 1 || data == 0) else
    $error("Data non-zero when disabled!");
end
```

### Concurrent Assertions
- Evaluated continuously over time, synchronized to a clock.
- Ideal for checking complex protocols (like AXI handshakes).

```systemverilog
// Property definition
property req_ack_handshake;
  @(posedge clk) req |=> ##[1:5] ack;
  // If req, then ack must occur within 1 to 5 cycles
endproperty

// Assertion execution
assert property (req_ack_handshake) else $error("Timeout waiting for Ack");
```

## 2. Functional Coverage
Measures *what* conditions and data values have been exercised by the testbench. It proves your tests actually did what they were supposed to do.

- **Covergroup:** A container for coverage metrics.
- **Coverpoint:** A specific variable or expression to track.
- **Bins:** Specific values or ranges to hit.

```systemverilog
covergroup cg_transaction @(posedge clk);
  // Track the 'type' variable
  cp_type: coverpoint pkt.type {
    bins read = {READ};
    bins write = {WRITE};
  }

  // Track address ranges
  cp_addr: coverpoint pkt.addr {
    bins low = {[0:100]};
    bins high = {[1000:$]};
  }

  // Cross coverage: did we see reads AND writes at ALL addresses?
  cross cp_type, cp_addr;
endcovergroup

cg_transaction cg_inst = new(); // Instantiate to start collecting
```
