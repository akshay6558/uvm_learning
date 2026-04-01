# Concept 5: Assertions and Coverage

Verification is incomplete without checking if the design behaves correctly over time (Assertions) and measuring how much of the design space we actually tested (Coverage).

## 1. SystemVerilog Assertions (SVA)
Assertions continuously monitor design signals to check for rule violations.

### Immediate Assertions
Execute like regular procedural statements (if-else).
```systemverilog
always_comb begin
  if (req) begin
    assert (ack == 1) else $error("Req without Ack!");
  end
end
```

### Concurrent Assertions
Evaluated across clock cycles. Excellent for protocol checking (like AXI).
Syntax: `assert property (...)`

```systemverilog
// Property: If valid goes high, it must stay high until ready is high.
property valid_stays_high_until_ready;
  @(posedge clk) disable iff (!resetn)
  valid && !ready |=> valid;
endproperty

// Assert the property
A_VALID_HOLD: assert property(valid_stays_high_until_ready)
              else $error("VALID dropped before READY!");
```

## 2. Functional Coverage (Covergroups)
While code coverage measures what lines of RTL executed, **Functional Coverage** measures what *features* of your test plan were exercised (e.g., "Did we generate back-to-back writes?", "Did we hit the maximum burst length?").

### Components:
- **Covergroup**: The container.
- **Coverpoint**: Specifies a specific variable/expression to track.
- **Bins**: The specific values or ranges we care about.

```systemverilog
class axi_transaction;
  rand bit [31:0] addr;
  rand bit [1:0]  burst_type;

  // Define covergroup
  covergroup cg_axi;
    // Coverpoint for burst types
    cp_burst: coverpoint burst_type {
      bins fixed = {2'b00};
      bins incr  = {2'b01};
      bins wrap  = {2'b10};
    }

    // Coverpoint for address ranges
    cp_addr: coverpoint addr {
      bins low_mem  = {[32'h0 : 32'hFFFF]};
      bins high_mem = {[32'hFFFF0000 : 32'hFFFFFFFF]};
    }
  endgroup

  function new();
    cg_axi = new(); // Instantiate covergroup
  endfunction

  function void post_randomize();
    cg_axi.sample(); // Sample data after randomization
  endfunction
endclass
```

## Why is this important for UVM?
- **Assertions** are typically placed in the `interface` (e.g., `axi_if.sv`) to catch protocol violations immediately.
- **Coverage** is usually collected in a dedicated UVM Subscriber or Monitor, sampling every transaction that passes through to ensure the generator (sequences) hits all corner cases.

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.