# Checkpoint 7: UVM RAL - SOLUTIONS

## Task 1: RAL Architecture

1. What is the hierarchical relationship between `uvm_reg_field`, `uvm_reg`, `uvm_reg_map`, and `uvm_reg_block`?
   - Answer: `uvm_reg_field`s are grouped into a `uvm_reg`. `uvm_reg`s are contained within a `uvm_reg_block`. The `uvm_reg_block` also contains a `uvm_reg_map`, which defines the addresses and bus attributes for the registers.

2. What is the difference between frontdoor and backdoor access?
   - Answer: Frontdoor uses the standard bus interface (e.g., AXI transactions taking time), exercising the actual hardware path. Backdoor uses HDL paths (e.g., hierarchical reference in Verilog) to access the register instantly (0-time), bypassing the bus.

3. What is the role of a `uvm_reg_adapter`?
   - Answer: It translates generic UVM register operations (like a RAL write) into specific bus transactions (like an AXI write `axi_seq_item`) and vice versa.

## Task 2: RAL Operations

Describe what each of the following RAL methods does:

1. `write()`:
   - Answer: Sends a write transaction to the DUT (via frontdoor or backdoor) and updates the mirrored value upon completion.

2. `read()`:
   - Answer: Sends a read transaction to the DUT (via frontdoor or backdoor) and updates the mirrored value with the read data.

3. `set()`:
   - Answer: Updates the *desired* value of the register in the RAL model *only*. It does NOT send any transaction to the DUT.

4. `get()`:
   - Answer: Retrieves the *desired* value of the register from the RAL model *only*. It does NOT send any transaction to the DUT.

5. `update()`:
   - Answer: Compares the *desired* value with the *mirrored* value in the RAL model. If they are different, it calls `write()` to update the DUT.

6. `mirror()`:
   - Answer: Calls `read()` to fetch the current value from the DUT and updates the mirrored value. Optionally, it can check the read value against an expected value.

## Task 3: Building a RAL Model

1. In which method of a `uvm_reg` do you configure its fields?
   - Answer: `build()`

2. What parameters do you pass to `uvm_reg_field::configure()`? (Give the most important ones)
   - Answer:
     - `parent`: The parent register.
     - `size`: Number of bits.
     - `lsb_pos`: Least significant bit position in the register.
     - `access`: Access policy (e.g., "RW", "RO", "W1C").
     - `volatile`: Whether the hardware can change the value independently.
     - `reset`: Reset value.
     - `has_reset`: Whether the field has a reset value.
     - `is_rand`: Whether the field is randomizable.
     - `individually_accessible`: Whether the field can be accessed individually (usually 0).
