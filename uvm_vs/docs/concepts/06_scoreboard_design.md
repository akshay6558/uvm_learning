# Concept 3: Scoreboard Design

## What is a Scoreboard?

A **scoreboard** is the brain of the verification environment. It is a UVM component that verifies the functional correctness of the DUT by comparing actual behavior against expected behavior.

### The Scoreboard's Job:
1. **Receive Actual Results:** Get observed transactions from the DUT monitor.
2. **Determine Expected Results:** Calculate what *should* have happened. This is often done by receiving transactions from a reference model or by keeping an internal memory/state model.
3. **Compare:** Check if Actual == Expected.
4. **Report:** Flag errors (`uvm_error`) if there's a mismatch, or report success (`uvm_info`) if they match.

## Scoreboard Architecture Diagram

```mermaid
graph LR
    A[Reference Model / Predictor] -->|Expected Item| B(Scoreboard exp_port)
    C[DUT Monitor] -->|Actual Item| D(Scoreboard act_port)
    B --> E[TLM FIFO - Expected]
    D --> F[TLM FIFO - Actual]
    E -.->|get| G{Comparator}
    F -.->|get| G
    G -->|Match| H((Pass))
    G -->|Mismatch| I((Fail / uvm_error))
```

## Anatomy of a UVM Scoreboard

### 1. Analysis Exports (`uvm_analysis_export`)
The scoreboard receives transactions via analysis exports. It usually has at least two: one for expected data and one for actual data.
*Note: We use exports instead of ports because the scoreboard is the receiver (destination), not the sender.*

### 2. TLM FIFOs (`uvm_tlm_analysis_fifo`)
Because expected and actual transactions might arrive at different times (e.g., pipelined designs), the scoreboard uses Transaction Level Modeling (TLM) FIFOs to buffer the incoming items.

### 3. Connection Phase
In the `connect_phase`, the scoreboard connects its external analysis exports directly to the internal FIFOs' exports.
`exp_port.connect(exp_fifo.analysis_export);`

### 4. Run Phase Loop
The `run_phase` contains an infinite loop that retrieves (`get()`) items from the FIFOs. The `get()` method is blocking; it will wait until an item is available in the FIFO. Once it has both expected and actual items, it compares them.

```systemverilog
task run_phase(uvm_phase phase);
  forever begin
    // Block until both items are available
    exp_fifo.get(exp_item);
    act_fifo.get(act_item);

    // Compare
    if (act_item.rdata !== exp_item.rdata) begin
      `uvm_error("SCBD", "Data mismatch!")
    end
  end
endtask
```

## Memory Modeling in Scoreboards

For protocols like AXI that perform reads and writes to memory, the scoreboard often acts as its own reference model. It maintains an internal data structure (like an associative array) to represent the memory state.

- **On a Write:** The scoreboard updates its internal memory array with the data.
- **On a Read:** The scoreboard looks up the address in its internal array to see what *should* be there, and compares it to the `rdata` returned by the DUT.
