# Concept 6: Scoreboard Design

## 🧠 What is a Scoreboard?

The scoreboard is the primary checking mechanism in a UVM testbench. It determines if the Device Under Test (DUT) is behaving correctly by comparing expected results against actual results.

### Key Responsibilities:
1. **Maintain State:** Keep track of the expected state of the DUT (e.g., what data is stored at which address in a memory).
2. **Predict Expected Behavior:** Based on inputs (e.g., write operations), predict what the outputs should be (e.g., read responses).
3. **Compare and Report:** Compare predicted outputs with actual outputs from the DUT and report any mismatches (errors).

## 📥 Receiving Data via TLM

Scoreboards receive data from monitors using `uvm_analysis_export` and `uvm_tlm_analysis_fifo`.

```mermaid
graph LR
    MON[Monitor AP] -->|item| EXP[Scoreboard Export]
    EXP --> FIFO[TLM FIFO]
    FIFO -->|get()| CHK[Scoreboard Checking Task]
```

### Setting up the connections:

```systemverilog
class my_scoreboard extends uvm_scoreboard;
  // Declare the export and FIFO
  uvm_analysis_export #(axi_seq_item) ap_export;
  uvm_tlm_analysis_fifo #(axi_seq_item) ap_fifo;

  function void build_phase(uvm_phase phase);
    ap_export = new("ap_export", this);
    ap_fifo = new("ap_fifo", this);
  endfunction

  function void connect_phase(uvm_phase phase);
    // Connect export to FIFO
    ap_export.connect(ap_fifo.analysis_export);
  endfunction
endclass
```

## 🔍 The Checking Logic

A simple memory scoreboard uses an associative array (hash map) to model the memory.

```systemverilog
virtual task run_phase(uvm_phase phase);
  axi_seq_item item;
  bit [31:0] expected_mem [bit [31:0]]; // Associative array: mem[addr] = data

  forever begin
    // Get next transaction from FIFO
    ap_fifo.get(item);

    if (item.write_enable) begin
      // It's a Write: Update our internal memory model
      expected_mem[item.addr] = item.wdata;
      `uvm_info("SB", $sformatf("Stored Write: Addr=0x%0h, Data=0x%0h", item.addr, item.wdata), UVM_LOW)
    end
    else begin
      // It's a Read: Check actual read data against expected
      if (expected_mem.exists(item.addr)) begin
        if (expected_mem[item.addr] == item.rdata) begin
          `uvm_info("SB", "MATCH! Read data matches expected.", UVM_LOW)
        end else begin
          `uvm_error("SB", $sformatf("MISMATCH! Addr=0x%0h: Expected=0x%0h, Actual=0x%0h",
                                     item.addr, expected_mem[item.addr], item.rdata))
        end
      end else begin
        `uvm_warning("SB", $sformatf("Read from uninitialized address: 0x%0h", item.addr))
      end
    end
  end
endtask
```

## 📝 Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
