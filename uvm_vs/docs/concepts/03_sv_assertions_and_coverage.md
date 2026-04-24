# SystemVerilog Assertions & Coverage

To verify that a design works properly, we must check that it obeys rules (Assertions) and ensure we've tested all its features (Functional Coverage).

## SystemVerilog Assertions (SVA)

Assertions check the behavior of the design over time.

- **Immediate Assertions:** Executed sequentially like normal procedural code (`assert (a == b)`).
- **Concurrent Assertions:** Evaluated continuously over time, synchronized to a clock.

### Sequence and Property Structure

```mermaid
graph LR
    A[Boolean Expression] -->|Forms| B[Sequence]
    B -->|Time/Dependencies| C[Property]
    C -->|Evaluation| D[Assertion/Coverage]
```

### Example SVA Flow: Request-Grant
If a Request (`req`) goes high, a Grant (`grant`) must go high within 1 to 3 clock cycles.

```mermaid
sequenceDiagram
    participant CLK
    participant REQ
    participant GRANT

    CLK->>REQ: Assert REQ
    Note over REQ,GRANT: |-> (Implication) starts checking
    CLK->>GRANT: cycle 1: 0
    CLK->>GRANT: cycle 2: 1 (Match!)
    Note over REQ,GRANT: Assertion Passes
```

Syntax:
```systemverilog
property req_grant;
  @(posedge clk) req |-> ##[1:3] grant;
endproperty
```

## Functional Coverage

Coverage measures *what* we have tested, acting as a metric for testbench quality.

- **Covergroup:** A block that encapsulates coverage specifications. Can be instantiated.
- **Coverpoint:** Specifies an integral expression to be covered.
- **Bins:** Groupings of values for a coverpoint.
- **Cross:** Measures the combination of two or more coverpoints.

```mermaid
mindmap
  root((Covergroup))
    Coverpoint A (State)
      Bin IDLE
      Bin ACTIVE
    Coverpoint B (Command)
      Bin READ
      Bin WRITE
    Cross (State x Cmd)
      IDLE x READ
      IDLE x WRITE
```
