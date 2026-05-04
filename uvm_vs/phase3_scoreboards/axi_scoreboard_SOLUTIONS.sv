class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // Declare a uvm_analysis_imp port to receive transactions
  uvm_analysis_imp #(axi_seq_item, axi_scoreboard) item_export;

  // Associative array to act as simulated memory
  logic [31:0] memory [logic [31:0]];

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // Create the analysis imp port
    item_export = new("item_export", this);
  endfunction

  // Implement the write() function which is called by the analysis port
  function void write(axi_seq_item item);

    `uvm_info("SCB", $sformatf("Received Transaction: Addr=0x%0h, Data=0x%0h, Write=%0b", item.addr, item.data, item.write_enable), UVM_LOW)

    // Implement the comparison logic inside the write function
    if (item.write_enable) begin
      // Write operation: store data in simulated memory
      memory[item.addr] = item.data;
      `uvm_info("SCB", $sformatf("Stored Data 0x%0h at Addr 0x%0h", item.data, item.addr), UVM_HIGH)
    end else begin
      // Read operation: compare data
      if (memory.exists(item.addr)) begin
        if (memory[item.addr] == item.data) begin
          `uvm_info("SCB", $sformatf("MATCH: Addr 0x%0h has expected data 0x%0h", item.addr, item.data), UVM_LOW)
        end else begin
          `uvm_error("SCB", $sformatf("MISMATCH: Addr 0x%0h. Expected 0x%0h, Actual 0x%0h", item.addr, memory[item.addr], item.data))
        end
      end else begin
         `uvm_warning("SCB", $sformatf("Read from uninitialized memory address 0x%0h. Actual data: 0x%0h", item.addr, item.data))
      end
    end
  endfunction

endclass