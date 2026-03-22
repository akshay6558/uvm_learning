# Concept 4: SystemVerilog Assertions & Coverage

## SystemVerilog Assertions (SVA)

Assertions check if the design is operating correctly over time. They are crucial for interface verification (like AXI).

### Types of Assertions:
1. **Immediate Assertions:** Executed procedurally (like an `if` statement).
2. **Concurrent Assertions:** Evaluated continuously, spanning multiple clock cycles.

```systemverilog
// Immediate Assertion
always_comb begin
  if (enable) begin
    assert(data != 0) else $error("Data is zero when enabled!");
  end
end

// Concurrent Assertion (Checking AXI AWVALID to AWREADY)
property p_awvalid_awready;
  @(posedge clk) disable iff(!resetn)
  awvalid |=> ##[0:10] awready;
endproperty

assert_awvalid_awready: assert property(p_awvalid_awready)
  else $error("AWREADY didn't assert within 10 cycles of AWVALID");
```

```mermaid
sequenceDiagram
    participant AWVALID
    participant Clock
    participant AWREADY

    AWVALID->>Clock: Valid Asserts (Cycle 0)
    Clock-->>AWREADY: Ready Must Assert (Cycle 0 to 10)
    Note over AWVALID,AWREADY: If >10 cycles, Assertion Fails!
```

## Functional Coverage

Functional coverage measures *what* parts of the design intent have been exercised by the testbench.

### Coverage Groups & Points
- **Covergroup:** Contains one or more coverage points.
- **Coverpoint:** Specifies a variable or expression to track.
- **Bins:** Categories within a coverpoint (e.g., specific values or ranges).
- **Cross:** Tracks combinations of coverpoints.

```systemverilog
class AXI_Coverage;
  bit [31:0] addr;
  bit [2:0]  size;
  bit [1:0]  burst;

  covergroup cg_axi @(posedge clk);
    cp_addr: coverpoint addr {
      bins low = {[0:32'h0FFF]};
      bins mid = {[32'h1000:32'hEFFF]};
      bins high = {[32'hF000:32'hFFFF]};
    }
    cp_size: coverpoint size {
      bins b1 = {3'b000}; // 1 byte
      bins b2 = {3'b001}; // 2 bytes
      bins b4 = {3'b010}; // 4 bytes
    }
    cp_burst: coverpoint burst {
      bins fixed = {2'b00};
      bins incr = {2'b01};
      bins wrap = {2'b10};
    }
    cross_size_burst: cross cp_size, cp_burst;
  endgroup

  function new();
    cg_axi = new();
  endfunction

  function void sample(bit [31:0] a, bit [2:0] s, bit [1:0] b);
    addr = a; size = s; burst = b;
    cg_axi.sample();
  endfunction
endclass
```
