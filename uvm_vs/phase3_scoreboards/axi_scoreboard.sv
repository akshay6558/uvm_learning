`include "uvm_macros.svh"
import uvm_pkg::*;

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 2.1: Declare a uvm_analysis_imp parameterized with your transaction item and this component.
  // Example: uvm_analysis_imp #(transaction_type, component_type) export_name;


  // A memory map to store the expected data
  // Using an associative array for sparse memory representation
  bit [31:0] mem_map [bit [31:0]];

  function new(string name = "axi_scoreboard", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 2.2: Instantiate the uvm_analysis_imp export you declared above.
    // Hint: export_name = new("export_name", this);

  endfunction

  // TODO 2.3: Implement the 'write' function that the analysis_imp expects.
  // The signature MUST be: virtual function void write(transaction_type item);

  // Inside the write function:
  // 1. If it's a WRITE transaction (item.write_enable == 1):
  //    Save the data into mem_map at the given address.
  //    Log an info message indicating data was stored.

  // 2. If it's a READ transaction (item.write_enable == 0):
  //    Check if the address exists in mem_map.
  //    If it does, compare the stored data with item.rdata.
  //    If it matches, log a success message using `uvm_info.
  //    If it mismatches, log an error message using `uvm_error.
  //    If the address is NOT in mem_map, log a warning that a read occurred on uninitialized memory.


  // Example check structure:
  // if (item.write_enable) begin
  //   mem_map[item.addr] = item.wdata;
  //   // info log
  // end else begin
  //   if (mem_map.exists(item.addr)) begin
  //     if (mem_map[item.addr] == item.rdata) begin
  //       // info success
  //     end else begin
  //       // error mismatch
  //     end
  //   end else begin
  //     // warning uninitialized
  //   end
  // end

endclass
