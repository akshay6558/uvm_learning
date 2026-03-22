# Checkpoint 8 Solutions: UVM Scoreboard

## ✅ Correct Implementation for Task 1 (Write Check Logic)

```systemverilog
// Inside the run_phase forever loop:

ap_fifo.get(item); // Get item from FIFO

if (item.write_enable) begin
  // Update internal memory model for Write
  expected_mem[item.addr] = item.wdata;
  `uvm_info("SB", $sformatf("Stored Write: Addr=0x%0h, Data=0x%0h", item.addr, item.wdata), UVM_LOW)
end else begin
  // Check Read data against expected memory
  if (expected_mem.exists(item.addr)) begin
    if (expected_mem[item.addr] == item.rdata) begin
      `uvm_info("SB", "MATCH! Read data matches expected.", UVM_LOW)
    end else begin
      `uvm_error("SB", $sformatf("MISMATCH! Addr=0x%0h: Expected=0x%0h, Actual=0x%0h", item.addr, expected_mem[item.addr], item.rdata))
    end
  end else begin
    `uvm_warning("SB", $sformatf("Read from uninitialized address: 0x%0h", item.addr))
  end
end
```

---

## ✅ Answers to Questions

### 1. **Why does the scoreboard need an internal memory model (like an associative array)?**
- **Correct Answer:** The scoreboard needs to predict the expected output of the DUT based on previous inputs. For a memory interface like AXI, it must remember what data was written to which address so it can verify that subsequent reads to those addresses return the correct data. An associative array is perfect because it efficiently handles sparse address spaces without allocating memory for the entire range.

### 2. **What is the purpose of the `uvm_tlm_analysis_fifo` in the scoreboard?**
- **Correct Answer:** The monitor's `ap.write()` is a non-blocking function that executes in zero time. The scoreboard needs to process transactions sequentially and might take some time to do so (or might be busy). The FIFO acts as a buffer to safely store incoming transactions until the scoreboard's `run_phase` thread can retrieve them using the blocking `get()` method.

### 3. **If the scoreboard receives a read transaction for an address that has NOT been written to yet, how should it handle it?**
- **Correct Answer:** The scoreboard cannot definitively say the read data is correct or incorrect because it has no expected data for that address. The best approach is to flag it with a `uvm_warning` to alert the user that a read occurred on an uninitialized address. This might indicate a problem in the test sequence (e.g., reading before writing).

### 4. **How are `uvm_analysis_export` and `uvm_analysis_port` different?**
- **Correct Answer:**
  - `uvm_analysis_port`: Used to **send/broadcast** transactions OUT of a component (e.g., from a Monitor). It provides the `write()` method.
  - `uvm_analysis_export`: Used to **receive** transactions INTO a component (e.g., into a Scoreboard). It requires a connected component (like a FIFO) to actually implement the `write()` method to handle the incoming data.

---

## ✅ Challenge Solution: Add Statistics

```systemverilog
int successful_reads = 0;
int failed_reads = 0;
int total_writes = 0;

// Update counts in run_phase based on checks

virtual function void report_phase(uvm_phase phase);
  super.report_phase(phase);
  `uvm_info(get_type_name(), "---------------------------------------", UVM_NONE)
  `uvm_info(get_type_name(), "SCOREBOARD SUMMARY STATISTICS", UVM_NONE)
  `uvm_info(get_type_name(), "---------------------------------------", UVM_NONE)
  `uvm_info(get_type_name(), $sformatf("Total Writes Processed: %0d", total_writes), UVM_NONE)
  `uvm_info(get_type_name(), $sformatf("Successful Reads:       %0d", successful_reads), UVM_NONE)
  `uvm_info(get_type_name(), $sformatf("Failed Reads:           %0d", failed_reads), UVM_NONE)
  `uvm_info(get_type_name(), "---------------------------------------", UVM_NONE)

  if (failed_reads > 0) begin
    `uvm_error(get_type_name(), "Test failed due to read mismatches!")
  end else if (successful_reads > 0) begin
    `uvm_info(get_type_name(), "All reads matched expected data!", UVM_NONE)
  end
endfunction
```
