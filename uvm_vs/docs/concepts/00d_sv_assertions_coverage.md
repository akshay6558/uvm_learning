# SystemVerilog Assertions & Functional Coverage

A complete testbench not only stimulates the DUT but also checks its behavior and measures what features were tested.

## 1. SystemVerilog Assertions (SVA)

Assertions continuously monitor signals to ensure design rules are never violated.

*   **Immediate Assertions:** Executed like a procedural statement (e.g., inside an `always` block). Useful for checking conditions at a specific instant.
    ```systemverilog
    always_ff @(posedge clk) begin
      if (req) begin
        assert (grant == 1) else $error("Grant not given upon request!");
      end
    end
    ```

*   **Concurrent Assertions:** Evaluated continuously over time, based on a clock. Useful for checking temporal behaviors (e.g., "Signal B must go high exactly 2 cycles after Signal A").
    ```systemverilog
    property req_gnt_prop;
      @(posedge clk) req |=> ##[1:3] grant;
      // If req is high, in the next cycle (|=>),
      // grant must be high within 1 to 3 cycles (##[1:3])
    endproperty

    assert property (req_gnt_prop) else $error("Protocol Violation!");
    ```

## 2. Functional Coverage

Code coverage tells you what lines of code were executed. **Functional coverage** tells you what *features* of the design were tested.

*   **Covergroup:** A container for coverage definitions.
*   **Coverpoint:** A specific variable or expression to track.
*   **Bins:** The specific values or ranges of values you want to see the variable hit.

```systemverilog
class Packet;
  rand bit [3:0] addr;
  rand bit [1:0] cmd; // 0=Read, 1=Write, 2=Reset, 3=Idle

  // Define Covergroup
  covergroup cg_packet;
    // Track address values
    cp_addr: coverpoint addr {
      bins low  = {[0:7]};
      bins high = {[8:15]};
    }

    // Track command types
    cp_cmd: coverpoint cmd {
      bins read_op  = {0};
      bins write_op = {1};
      ignore_bins idle = {3}; // We don't care if idle is hit
    }

    // Cross coverage: did we test reads/writes to both high/low addrs?
    cx_addr_cmd: cross cp_addr, cp_cmd;
  endgroup

  function new();
    cg_packet = new(); // Instantiate covergroup
  endfunction

  function void post_randomize();
    cg_packet.sample(); // Sample values after randomization
  endfunction
endclass
```
