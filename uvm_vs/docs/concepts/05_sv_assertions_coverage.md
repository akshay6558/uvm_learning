# SystemVerilog Assertions & Coverage

## 1. SystemVerilog Assertions (SVA)

Assertions check that the design behaves correctly over time. They act as automated monitors.

### Immediate Assertions
Evaluated immediately like an `if` statement.

```systemverilog
always_comb begin
  if (req) begin
    assert (ack == 1) else $error("Ack not high when req is high!");
  end
end
```

### Concurrent Assertions
Evaluated over clock cycles. They use the `property` block.

```mermaid
sequenceDiagram
    participant CLK
    participant REQ
    participant ACK
    CLK->>REQ: @(posedge clk) req=1
    Note right of REQ: Start evaluating property
    CLK->>ACK: 1 to 3 cycles later
    ACK-->>REQ: ack=1 (Pass)
```

```systemverilog
property req_ack_prop;
  @(posedge clk) req |-> ##[1:3] ack;
endproperty

assert property (req_ack_prop)
  else $error("Protocol Violation: ack did not follow req.");
```

## 2. Functional Coverage

Coverage measures *what* has been tested. It doesn't check correctness, just that a specific scenario occurred.

### Covergroups and Coverpoints

```systemverilog
class Transaction;
  rand bit [1:0] mode;
  rand bit [3:0] addr;

  covergroup cg;
    cp_mode: coverpoint mode {
      bins read  = {0};
      bins write = {1};
      bins idle  = {2, 3};
    }
    cp_addr: coverpoint addr; // Auto-creates bins for all values

    cross cp_mode, cp_addr;   // Cross coverage
  endgroup

  function new();
    cg = new();
  endfunction
endclass
```

### Coverage vs Assertions
- **Assertions:** "Did the design do the right thing?" (Checking correctness)
- **Coverage:** "Did we test this specific scenario?" (Checking completeness)
