# SystemVerilog Assertions and Coverage

## 1. SystemVerilog Assertions (SVA)

Assertions are used to verify the temporal behavior of a design. They continuously monitor signals and trigger an error if a specified sequence of events does not occur.

### Immediate vs. Concurrent Assertions

*   **Immediate Assertions:** Executed like procedural statements. Used for simple checks within `always` blocks or tasks.
    ```systemverilog
    always_comb begin
      if (en) assert (data != 0) else $error("Data is zero when enabled!");
    end
    ```

*   **Concurrent Assertions:** Evaluated continuously based on a clock. They describe temporal sequences.
    ```systemverilog
    // Property: If request goes high, grant must go high 1 to 3 cycles later
    property req_gnt_prop;
      @(posedge clk) req |-> ##[1:3] gnt;
    endproperty

    // Assert the property
    assert_req_gnt: assert property (req_gnt_prop)
      else $error("Grant did not arrive in time!");
    ```

### Key Operators
*   `|->` (Overlapping Implication): If antecedent is true, check consequent on the *same* clock cycle.
*   `|=>` (Non-overlapping Implication): If antecedent is true, check consequent on the *next* clock cycle.
*   `##n` (Delay): Wait `n` clock cycles.

## 2. Functional Coverage

While code coverage measures what lines of RTL were executed, functional coverage measures what *features* of the design were exercised by the testbench.

*   **Covergroup:** Encapsulates the coverage model.
*   **Coverpoint:** Defines a specific variable or expression to monitor.
*   **Bins:** Define the specific values or ranges of a coverpoint to track.

```systemverilog
class packet;
  rand bit [1:0] mode;
  rand bit [3:0] addr;

  // Define a covergroup
  covergroup cg_packet;
    // Coverpoint for mode
    cp_mode: coverpoint mode {
      bins read  = {0};
      bins write = {1};
      bins idle  = {2, 3};
    }

    // Coverpoint for address ranges
    cp_addr: coverpoint addr {
      bins low  = {[0:7]};
      bins high = {[8:15]};
    }

    // Cross coverage: mode AND address combinations
    cross_mode_addr: cross cp_mode, cp_addr;
  endgroup

  function new();
    cg_packet = new(); // Instantiate covergroup
  endfunction

  function void post_randomize();
    cg_packet.sample(); // Sample data after randomization
  endfunction
endclass
```
