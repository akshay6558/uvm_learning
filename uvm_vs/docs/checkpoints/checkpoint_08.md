# Checkpoint 8: Scoreboards and Predictors

## Questions

**Q1: What are the two main conceptual components inside a typical scoreboard?**
*Answer here*

**Q2: A monitor uses `uvm_analysis_port`. What does a scoreboard typically use to receive transactions?**
*Answer here*

**Q3: If a scoreboard needs to receive transactions from both a Master Agent and a Slave Agent, how does it handle the two different input streams?**
*Answer here*

**Q4: Why do we often use `uvm_tlm_analysis_fifo` inside a scoreboard instead of implementing the `write()` function directly via `uvm_analysis_imp`?**
*Answer here*

---

## Code Practice
Identify the logical error in this basic memory predictor:

```systemverilog
task run_phase(uvm_phase phase);
  axi_seq_item m_item, s_item;
  forever begin
    // Read from master (Input to DUT)
    master_fifo.get(m_item);

    // Read from slave (Output from DUT)
    slave_fifo.get(s_item);

    if (m_item.write_enable) begin
       // Write transaction: update memory
       ref_mem[m_item.addr] = m_item.data;
    end else begin
       // Read transaction: check output
       if (s_item.data !== ref_mem[m_item.addr])
         `uvm_error("SCB", "Data mismatch!")
    end
  end
endtask
```

**What happens if the Master sends 5 consecutive Write transactions before the Slave responds? Why does this code fail?**
*Answer here*
