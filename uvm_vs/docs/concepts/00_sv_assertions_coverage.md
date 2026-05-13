# SystemVerilog Assertions (SVA) and Functional Coverage

## 1. SystemVerilog Assertions (SVA)

Assertions are used to verify that a specific behavior or property holds true during simulation. They are a core component of Assertion-Based Verification (ABV).

### 1.1 Immediate vs. Concurrent Assertions

*   **Immediate Assertions:** Executed procedurally like an `if` statement. They check the condition at the exact moment they are evaluated.
    ```systemverilog
    always_comb begin
      if (en) assert (data != 0) else $error("Data is zero when enabled!");
    end
    ```

*   **Concurrent Assertions:** Evaluated continuously over time, based on a clock. They describe behavior across multiple clock cycles.
    ```systemverilog
    property p_req_ack;
      @(posedge clk) req |=> ack; // If req is high, ack must be high next cycle
    endproperty

    assert_req_ack: assert property (p_req_ack);
    ```

### 1.2 Common SVA Operators

*   `|->` (Overlapping Implication): If antecedent is true, check consequent on the *same* clock cycle.
*   `|=>` (Non-overlapping Implication): If antecedent is true, check consequent on the *next* clock cycle.
*   `##n` (Cycle Delay): Wait for `n` clock cycles. `A ##2 B` means A is followed by B two cycles later.
*   `[*n:m]` (Consecutive Repetition): Signal remains true for `n` to `m` consecutive cycles.

### 1.3 Example: AXI Handshake Assertion

Verifying that once `VALID` is asserted, it must not drop until `READY` is asserted.

```systemverilog
property p_valid_holds_until_ready;
  @(posedge clk) disable iff (!rst_n)
    (valid && !ready) |=> valid;
endproperty

assert_valid_holds: assert property(p_valid_holds_until_ready)
  else $error("VALID dropped before READY!");
```

## 2. Functional Coverage

Functional coverage measures *what* features of the design have been exercised by the tests, ensuring the testbench generated all required scenarios.

### 2.1 Covergroups and Coverpoints

*   **Covergroup:** A container for coverage definitions. Can be instantiated like a class.
*   **Coverpoint:** Specifies a specific variable or expression to be tracked.
*   **Bins:** Define the specific values or ranges for a coverpoint that we want to observe.

```systemverilog
class Transaction;
  rand bit [1:0] addr_type; // 0: Normal, 1: Boundary, 2: Illegal
  rand bit [7:0] length;

  covergroup cg_axi_trans;
    // Coverpoint for address type
    cp_addr_type: coverpoint addr_type {
      bins normal = {0};
      bins boundary = {1};
      bins illegal = {2};
    }

    // Coverpoint for burst length
    cp_length: coverpoint length {
      bins short = {[1:4]};
      bins medium = {[5:15]};
      bins long = {16};
    }

    // Cross coverage: Checking combinations
    cross cp_addr_type, cp_length;
  endgroup

  function new();
    cg_axi_trans = new();
  endfunction

  function void sample();
    cg_axi_trans.sample();
  endfunction
endclass
```

### 2.2 Coverage Goals and Analysis
The goal is typically to reach 100% functional coverage on all defined bins. If coverage is low, it means the random stimulus generator needs to be constrained differently (or weighted) to hit the missing corner cases.
