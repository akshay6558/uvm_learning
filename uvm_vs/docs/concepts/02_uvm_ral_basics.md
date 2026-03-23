# Concept 2: UVM Register Abstraction Layer (RAL) Basics

## What is UVM RAL?

UVM RAL provides a standardized way to model, access, and verify the memory-mapped registers of a Design Under Test (DUT).

### Why use RAL?
- **Abstraction:** Access registers by name (e.g., `ctrl_reg.write()`) instead of raw addresses.
- **Mirroring:** Maintains a "shadow" copy of the DUT's register state in the testbench.
- **Built-in Sequences:** UVM provides built-in sequences for testing register attributes (e.g., reset values, bit bash, access).

### Key Components

1.  **`uvm_reg_field`**: The smallest unit. Represents one or more contiguous bits in a register. Attributes like `RW` (Read/Write), `RO` (Read-Only), `W1C` (Write 1 to Clear) are defined here.
2.  **`uvm_reg`**: A collection of `uvm_reg_field`s. Represents a single memory-mapped register in the DUT.
3.  **`uvm_reg_map`**: Maps registers to specific addresses and defines the bus properties (data width, endianness).
4.  **`uvm_reg_block`**: A container for `uvm_reg`s, `uvm_reg_map`s, and potentially other `uvm_reg_block`s. It represents a module or the entire DUT.
5.  **`uvm_reg_adapter`**: Translates between standard RAL operations (read/write) and the specific bus transactions used by your agent (e.g., AXI).
6.  **`uvm_reg_predictor`**: Monitors the bus traffic and updates the RAL "mirror" to reflect the actual state of the DUT, even if the state changed due to non-RAL accesses.

## Visualizing the RAL Architecture

```mermaid
graph TD
    A[Sequence: ctrl_reg.write()] -->|uvm_reg_item| B(uvm_reg_block)
    B -->|uvm_reg_item| C(uvm_reg_map)
    C -->|uvm_reg_item| D(uvm_reg_adapter)
    D -->|axi_seq_item| E[AXI Sequencer]
    E --> F[AXI Driver]
    F --> G[DUT]

    H[AXI Monitor] -->|axi_seq_item| I(uvm_reg_predictor)
    I -->|uvm_reg_item| C
    C -.->|updates mirror| B
```

## Frontdoor vs. Backdoor Access

*   **Frontdoor:** Accesses the register via the standard bus interface (e.g., AXI). Takes time (clock cycles) and exercises the bus logic.
*   **Backdoor:** Accesses the register directly using HDL paths (e.g., hierarchical reference). It's instantaneous (0-time) and bypasses the bus logic. Useful for quick setup or checking.

## Common RAL Operations

*   `write()`: Writes a value to the DUT via frontdoor or backdoor.
*   `read()`: Reads a value from the DUT via frontdoor or backdoor.
*   `set()`: Updates the *desired* value in the RAL model (doesn't touch the DUT).
*   `get()`: Retrieves the *desired* value from the RAL model (doesn't touch the DUT).
*   `update()`: Writes the *desired* value to the DUT only if it differs from the mirrored value.
*   `mirror()`: Reads the value from the DUT and updates the mirrored value. Can also check against the expected value.

## Building a RAL Model

Usually, RAL models are generated automatically from specifications (like IP-XACT, CSV, or spreadsheets) using scripts or EDA tools. However, for learning, we will write one manually.

### Steps to build a Register:
1.  Extend `uvm_reg`.
2.  Declare `rand uvm_reg_field` members.
3.  In the `build()` function:
    *   Create fields using `type_id::create()`.
    *   Configure fields using `configure()`.

### Steps to build a Block:
1.  Extend `uvm_reg_block`.
2.  Declare `rand my_reg` members.
3.  In the `build()` function:
    *   Create the default map using `create_map()`.
    *   Create registers using `type_id::create()`.
    *   Call `configure()` and `build()` on each register.
    *   Add registers to the map using `default_map.add_reg()`.