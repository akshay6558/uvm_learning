# Checkpoint 7: Monitor Architecture (Solutions)

## Conceptual Questions

1. **What is the primary difference in behavior between a Driver and a Monitor?**
   - Answer: A Driver is an *active* component that converts transaction-level data into pin-level stimulus and drives it onto the interface. A Monitor is a *passive* component that only reads the pin-level activity, converts it back into transaction-level data, and broadcasts it.

2. **Why does a monitor use a `uvm_analysis_port` instead of a standard `uvm_put_port`?**
   - Answer: A `uvm_analysis_port` supports a publish-subscribe model (one-to-many broadcast), allowing multiple components (like scoreboards, coverage collectors) to receive the data simultaneously. A standard `uvm_put_port` is point-to-point and blocking, which could stall the monitor if the receiver is busy.

3. **In the AXI protocol, what is the specific condition that must be met to sample a valid data transfer?**
   - Answer: Both the `VALID` signal and the `READY` signal must be high (1) on the rising edge of the clock.

4. **If no components are connected to a monitor's `uvm_analysis_port`, what happens when the monitor calls `.write()`?**
   - Answer: Nothing happens. The data is simply dropped, and the monitor continues running without error or delay. This is a key feature of the analysis port design.

## Practical Exercise

```systemverilog
// Write your loop here:
forever begin
  @(posedge vif.sclk);

  if (vif.cs_n == 0) begin
    spi_item item = spi_item::type_id::create("item");

    // Sample the data lines
    item.mosi_bit = vif.mosi;
    item.miso_bit = vif.miso;

    // Broadcast the sampled bit
    item_collected_port.write(item);
  end
end
```
