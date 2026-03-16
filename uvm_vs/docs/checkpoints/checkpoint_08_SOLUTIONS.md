# Checkpoint 08 Solutions

**Goal:** Verify your understanding of UVM Coverage and Subscribers.

## Questions

1. **What is functional coverage in UVM?**
   - [ ] Measuring how much code was executed during simulation
   - [x] Measuring what aspects of the design functionality have been exercised
   - [ ] Verifying that the DUT produced the correct answer
   - [ ] Checking for syntax errors in the RTL

2. **In UVM, what component is typically used to collect functional coverage?**
   - [ ] `uvm_scoreboard`
   - [ ] `uvm_monitor`
   - [x] `uvm_subscriber`
   - [ ] `uvm_driver`

3. **What is the purpose of `.sample()` in a covergroup?**
   - [ ] To automatically generate test vectors
   - [x] To record coverage data when valid data is present
   - [ ] To print coverage reports
   - [ ] To reset the coverage metrics

4. **Which type of bins are manually defined to track specific ranges or values?**
   - [ ] Implicit Bins
   - [x] Explicit Bins
   - [ ] Illegal Bins
   - [ ] Ignore Bins

5. **Write a SystemVerilog covergroup snippet with explicit bins for `item.addr` representing three ranges: `low` (0-255), `mid` (256-1023), and `high` (1024-MAX).**

```systemverilog
covergroup axi_cg;
  cp_addr: coverpoint item.addr {
    bins low  = {[0:255]};
    bins mid  = {[256:1023]};
    bins high = {[1024:$]};
  }
endgroup
```
