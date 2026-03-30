# Concept 4: SystemVerilog Assertions

## What are Assertions in SystemVerilog?

Assertions are mechanisms for verifying that a specific property or condition within your design or testbench holds true during execution. They allow you to define rules and automatically monitor them, halting simulation or logging errors when violations occur.

### 1. Immediate Assertions

Immediate assertions check a condition at the exact moment the assertion statement is executed (usually within procedural blocks like `initial` or `always`).

- Syntax: `assert (expression) [pass_statement] [else fail_statement];`
- They are evaluated immediately and sequentially, like an `if` statement.

```systemverilog
initial begin
  int a = 5, b = 10;
  // Immediate assertion
  assert (a < b) else $error("a is NOT less than b!");
end
```

### 2. Concurrent Assertions

Concurrent assertions verify conditions over time, typically tied to a clock edge. They monitor sequences of events and are evaluated continuously throughout the simulation.

- Syntax: `assert property (property_name) [pass_statement] [else fail_statement];`
- Used outside procedural blocks or within specific concurrent blocks.

#### Anatomy of a Concurrent Assertion

1.  **Properties**: Define complex rules, often involving time delays (`##`).
2.  **Sequences**: Building blocks for properties, describing patterns of events.
3.  **Assertions**: The actual check of a property.

```systemverilog
module my_design (input clk, req, ack);

  // Define a sequence: req goes high, then ack goes high 1-3 cycles later
  sequence req_ack_seq;
    req ##[1:3] ack;
  endsequence

  // Define a property using the sequence
  property p_req_ack;
    @(posedge clk) req |-> req_ack_seq; // 'req |->' means "if req is true, then..."
  endproperty

  // Assert the property
  assert property (p_req_ack)
    else $error("Protocol Violation: ack did not follow req within 3 cycles!");

endmodule
```

#### Key Operators

- `##n`: Delay of `n` clock cycles.
- `##[min:max]`: Delay between `min` and `max` clock cycles.
- `|->` (Overlapped Implication): If the left side is true, the right side must be true *on the same clock cycle*.
- `|=>` (Non-overlapped Implication): If the left side is true, the right side must be true *on the next clock cycle*.

## Check Your Understanding

- What is the fundamental difference between immediate and concurrent assertions?
- Explain the difference between overlapped (`|->`) and non-overlapped (`|=>`) implication.
- Write a simple sequence that checks if a `valid` signal stays high for exactly 3 clock cycles.
