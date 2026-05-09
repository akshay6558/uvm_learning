# Checkpoint 7: Monitor Architecture

## Conceptual Questions

1. **What is the primary difference in behavior between a Driver and a Monitor?**
   - Answer:

2. **Why does a monitor use a `uvm_analysis_port` instead of a standard `uvm_put_port`?**
   - Answer:

3. **In the AXI protocol, what is the specific condition that must be met to sample a valid data transfer?**
   - Answer:

4. **If no components are connected to a monitor's `uvm_analysis_port`, what happens when the monitor calls `.write()`?**
   - Answer:

## Practical Exercise

Assume you are monitoring a simple SPI interface with signals `cs_n` (chip select, active low), `sclk` (clock), `mosi` (master out), and `miso` (master in). Data is sampled on the rising edge of `sclk` when `cs_n` is 0.

Write the core logic inside the `forever` block of a monitor's `run_phase` to sample this interface and broadcast a 1-bit transaction.

```systemverilog
// Write your loop here:

```
