# Checkpoint 08: SystemVerilog Assertions and Coverage - Solutions

## Question 1: Immediate vs. Concurrent Assertions
Describe the primary difference between an immediate assertion and a concurrent assertion. Where is each typically used?

**Solution:**
- **Immediate Assertions:** Evaluated immediately and sequentially, just like an `if` statement. They do not depend on clock cycles and check instantaneous values. Typically used in functions, tasks, or procedural blocks (like `always_comb` or `initial`) to validate arguments, static constraints, or unexpected immediate states.
- **Concurrent Assertions:** Evaluated over time, continuously triggered by a clock edge. They check temporal behavior and sequence patterns spanning multiple cycles. Typically used in modules or interfaces to verify protocol rules, timing relationships, and state machine transitions.

## Question 2: Property Syntax
Write a concurrent assertion property named `p_grant_after_req` that checks: If signal `req` goes high, signal `gnt` must go high exactly 2 clock cycles later. Assume a `clk` signal is available.

**Solution:**
```systemverilog
property p_grant_after_req;
  @(posedge clk) req |-> ##2 gnt;
endproperty
```

## Question 3: Functional Coverage Purpose
In an AXI testbench, you have tested thousands of random write and read transactions, and the test passes without any data mismatches. However, the functional coverage report shows only 30% coverage. What does this indicate, and why is coverage important?

**Solution:**
It indicates that while your test ran successfully, the *stimulus* was not diverse enough. You have only exercised 30% of the features or scenarios defined in your verification plan (the covergroups). You might be testing the same narrow address range or single burst type repeatedly.
Coverage is crucial because passing tests without coverage provides false confidence; coverage tells you *what you haven't tested yet* (coverage holes), driving you to write directed tests or tweak random constraints to hit those edge cases.

## Question 4: Covergroups and Coverpoints
You have a transaction with a 2-bit `burst_type` signal. You define a covergroup with a coverpoint for `burst_type` but do not specify any bins. What bins will SystemVerilog automatically create for this coverpoint?

**Solution:**
SystemVerilog will automatically create a default set of bins covering every possible value for a variable up to a default limit (usually 64 bins for integers). For a 2-bit signal, it will create exactly 4 bins:
- `auto[0]` for value `2'b00` (0)
- `auto[1]` for value `2'b01` (1)
- `auto[2]` for value `2'b10` (2)
- `auto[3]` for value `2'b11` (3)

## Question 5: Defining Bins
You have a 32-bit `address` in your transaction. You want to track coverage specifically for three scenarios:
1. The lowest address block (`0x0000_0000` to `0x0000_FFFF`).
2. The middle address block (`0x8000_0000` to `0x8000_FFFF`).
3. The highest address block (`0xFFFF_0000` to `0xFFFF_FFFF`).
Write the coverpoint definition within a covergroup, including the explicit bins for these ranges.

**Solution:**
```systemverilog
covergroup cg_axi_addr;
  cp_addr: coverpoint address {
    bins low_addr  = {[32'h0000_0000 : 32'h0000_FFFF]};
    bins mid_addr  = {[32'h8000_0000 : 32'h8000_FFFF]};
    bins high_addr = {[32'hFFFF_0000 : 32'hFFFF_FFFF]};
  }
endgroup
```
