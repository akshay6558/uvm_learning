# Concept 5: SystemVerilog Coverage

## What is Coverage in SystemVerilog?

Coverage is a quantitative metric measuring how much of the design intent has been exercised by the verification environment. Unlike assertions (which tell you if the test passed or failed), coverage tells you *what* has been tested. High coverage gives you confidence that the verification process is complete.

### 1. Covergroups

A `covergroup` is an encapsulation of the variables to be sampled for coverage, defined usually within classes or modules. It groups related signals and defines when they should be observed.

```systemverilog
class my_packet;
  rand bit [3:0] address;
  rand bit [7:0] data;

  // Define a covergroup
  covergroup cg_packet @(posedge clk);
    // Observe variables defined within the class or its scope
    coverpoint address;
    coverpoint data;
  endgroup

  function new();
    cg_packet = new(); // Instantiate the covergroup
  endfunction

endclass
```

### 2. Coverpoints

A `coverpoint` defines specific values or ranges to track within a variable. SystemVerilog automatically creates default "bins" (categories) for the possible values. You can manually specify bins to group values or focus on interesting combinations.

```systemverilog
covergroup cg_detailed @(posedge clk);
  // Manual bins
  cp_addr: coverpoint address {
    bins low_addr  = {[0:3]};
    bins mid_addr  = {[4:11]};
    bins high_addr = {[12:15]};
    // ignore_bins   = {4'hF}; // Ignore specific values
    // illegal_bins  = {4'hA}; // Flag errors if these are hit
  }
endgroup
```

### 3. Cross Coverage

Cross coverage tracks the combinations of values from two or more coverpoints. This ensures that interactions between different signals are tested (e.g., verifying that a specific address receives all possible data patterns).

```systemverilog
covergroup cg_cross @(posedge clk);
  cp_a: coverpoint address;
  cp_d: coverpoint data {
    bins zero_data = {0};
    bins max_data = {8'hFF};
  }

  // Cross coverage between address and data
  cross_a_d: cross cp_a, cp_d;
endgroup
```

### 4. Sampling

Sampling dictates when the variables defined in coverpoints should be evaluated.

- **Event-Based Sampling**: Triggered implicitly by events like clock edges (e.g., `@(posedge clk)`).
- **Explicit Sampling**: Triggered manually by calling the `sample()` method on a covergroup instance. This gives precise control over when data is recorded.

```systemverilog
covergroup cg_manual;
  coverpoint data;
endgroup

// Later in code:
cg_manual = new();
data = 8'hA5;
cg_manual.sample(); // Record coverage now
```

## Check Your Understanding

- Explain the difference between `ignore_bins` and `illegal_bins`.
- Why would you use explicit `.sample()` instead of event-based sampling?
- What is the benefit of defining cross coverage between two variables?
