# Assertions & Functional Coverage

## 🧠 Core Concepts

Verification relies on two critical questions:
1. "Is the behavior correct?" (**Assertions**)
2. "Did we test everything?" (**Coverage**)

## 🛡️ SystemVerilog Assertions (SVA)

Assertions continuously monitor signals to ensure they obey protocol rules.

### Immediate vs Concurrent
- **Immediate Assertions:** Executed like procedural code (e.g., inside an `always` block). They check conditions right now. `assert (a == b);`
- **Concurrent Assertions:** Evaluated across multiple clock cycles. Crucial for protocols (like AXI).

```mermaid
graph TD
    subgraph SVA Flow
        A[Start Condition: Request] -->|Wait 1-5 Cycles| B{Check Condition: Grant?}
        B -->|Yes| C[Pass]
        B -->|No| D[Fail -> Error]
    end
```

Example SVA syntax:
```systemverilog
// Property: If REQ goes high, ACK must go high within 1 to 3 clock cycles.
property req_ack_prop;
  @(posedge clk) req |-> ##[1:3] ack;
endproperty

// Assert the property
assert property(req_ack_prop) else $error("ACK timeout!");
```

## 📊 Functional Coverage

Functional coverage measures which *features* of the design have been stimulated. Unlike code coverage (which tools do automatically), functional coverage requires writing a `covergroup`.

### Covergroups and Coverpoints
- **covergroup:** A container holding coverage definitions.
- **coverpoint:** A specific variable or expression to track.
- **bins:** Specific values or ranges of a coverpoint you want to hit.

```systemverilog
covergroup mem_cg @(posedge clk);
  // Track address ranges
  cp_addr: coverpoint addr {
    bins low  = {[0:255]};
    bins high = {[256:511]};
  }

  // Track specific control signals
  cp_rw: coverpoint rw_enable {
    bins read  = {0};
    bins write = {1};
  }

  // Cross coverage: Track reads AND writes to ALL address ranges
  cross_rw_addr: cross cp_rw, cp_addr;
endgroup
```
