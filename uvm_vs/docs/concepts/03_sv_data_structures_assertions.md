# SystemVerilog Data Structures, Assertions, and Coverage

This document covers essential SystemVerilog features used heavily in testbench development and verification.

## 1. Data Structures

### Queues
Queues are dynamic, ordered collections that can grow and shrink automatically. They are heavily used in UVM for storing transactions (e.g., in monitors and scoreboards).

```systemverilog
int my_queue[$]; // Declaration
my_queue.push_back(10);
my_queue.push_front(5);
int val = my_queue.pop_front();
```

### Dynamic Arrays
Useful when the size of the array is not known at compile time but is fixed once determined during execution (e.g., payload data sizes).

```systemverilog
int d_array[];
d_array = new[10]; // Allocate space for 10 elements
```

### Associative Arrays
Key-value pairs, similar to dictionaries in Python. Excellent for modeling sparse memories or keeping track of transactions by ID.

```systemverilog
int mem_model[int]; // Associative array with int key and int value
mem_model[32'h00A0_0000] = 8'hFF;
if (mem_model.exists(32'h00A0_0000)) ...
```

## 2. SystemVerilog Assertions (SVA)

Assertions are used to verify design intent and protocol rules.

### Immediate vs. Concurrent Assertions

*   **Immediate:** Evaluated like procedural statements. Used in procedural blocks.
*   **Concurrent:** Evaluated on clock edges. Can span multiple cycles. Used for temporal relationships (protocols).

### SVA Flowchart (Concurrent)

```mermaid
flowchart LR
    Clock[Clock Event] --> Sample[Sample Variables]
    Sample --> Evaluate[Evaluate Property Sequence]
    Evaluate -- Match --> Pass[Assertion Pass]
    Evaluate -- Fail --> Fail_Action[Assertion Fail / Error]
```

### Example: AXI Valid/Ready Handshake

A critical rule in AXI: Once `VALID` is asserted, it must remain asserted until `READY` is asserted.

```systemverilog
property p_axi_valid_ready;
    @(posedge clk) disable iff (!reset_n)
    valid && !ready |=> valid;
endproperty

assert_axi_handshake: assert property(p_axi_valid_ready)
    else $error("AXI Protocol Violation: VALID deasserted before READY");
```

## 3. Functional Coverage

Coverage measures *what* has been tested. Functional coverage is user-defined and measures if specific scenarios, values, or transitions have occurred.

### Covergroups and Coverpoints

*   **Covergroup:** Encapsulates the coverage model. Usually instantiated in a monitor or subscriber.
*   **Coverpoint:** Defines a specific variable or expression to monitor.
*   **Bins:** Define specific values or ranges within a coverpoint to track.

```systemverilog
covergroup cg_axi_transfer @(posedge clk);
    // Coverpoint for burst type
    cp_burst: coverpoint axburst {
        bins fixed = {2'b00};
        bins incr  = {2'b01};
        bins wrap  = {2'b10};
    }

    // Coverpoint for address alignment
    cp_addr_align: coverpoint axaddr[1:0] {
        bins aligned   = {2'b00};
        bins unaligned = {2'b01, 2'b10, 2'b11};
    }

    // Cross coverage: Check all burst types with aligned/unaligned addresses
    cx_burst_align: cross cp_burst, cp_addr_align;
endgroup
```
