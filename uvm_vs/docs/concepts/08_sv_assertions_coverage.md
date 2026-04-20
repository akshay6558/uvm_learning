# Concept 8: Assertions and Coverage in SystemVerilog

Verification isn't just about driving stimulus; it's about checking correctness (Assertions) and measuring progress (Coverage).

## 1. SystemVerilog Assertions (SVA)

Assertions monitor design behavior and flag an error if a specific condition or sequence of events is violated.

### Immediate Assertions

Checked immediately when the statement is executed (like an `if` statement). Usually placed in procedural blocks (`always`, `initial`, tasks/functions).

```systemverilog
always_comb begin
  if (enable) begin
    assert (data != 0) else $error("Data cannot be zero when enabled!");
  end
end
```

### Concurrent Assertions

Checked continuously over time, synchronized to a clock edge. They use property blocks to describe temporal behavior (sequences).

```systemverilog
// Property definition
property p_req_ack;
  @(posedge clk)
  req |=> ##[1:3] ack; // If req is high, ack must be high 1 to 3 cycles later
endproperty

// Assertion instance
a_req_ack: assert property(p_req_ack)
  else $error("Protocol Violation: Ack did not arrive in time!");
```

```mermaid
sequenceDiagram
    participant CLK
    participant REQ
    participant ACK

    CLK->>REQ: Cycle 1: req=1
    Note over REQ,ACK: Assertion triggered: expects ack within 3 cycles
    CLK->>ACK: Cycle 2: ack=0
    CLK->>ACK: Cycle 3: ack=1
    Note over REQ,ACK: Assertion PASS!
```

## 2. Functional Coverage

Measures *what* conditions and data values have been tested, ensuring the verification plan has been met.

### Covergroups and Coverpoints

Defined inside a class (usually a subscriber/monitor).

```systemverilog
class AXI_Coverage;
  axi_transaction req;

  covergroup cg_axi_addr;
    // Define coverage point for address
    cp_addr: coverpoint req.addr {
      bins low_mem = {[32'h0000_0000 : 32'h0000_FFFF]};
      bins mid_mem = {[32'h0001_0000 : 32'h7FFF_FFFF]};
      bins high_mem = {[32'h8000_0000 : 32'hFFFF_FFFF]};
    }

    // Coverage point for write enable
    cp_we: coverpoint req.write_en;

    // Cross coverage: Ensure writes and reads happen to all memory regions
    cx_addr_we: cross cp_addr, cp_we;
  endgroup

  function new();
    cg_axi_addr = new(); // Instantiate covergroup
  endfunction

  function void sample(axi_transaction tr);
    this.req = tr;
    cg_axi_addr.sample(); // Sample the data when a transaction occurs
  endfunction
endclass
```
