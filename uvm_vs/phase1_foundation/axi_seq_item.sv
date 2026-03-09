//==============================================================================
// File: axi_seq_item.sv
// Description: AXI Transaction Sequence Item
// Author: [Your Name]
// Date: January 15, 2026
//==============================================================================

class axi_seq_item extends uvm_sequence_item;
  
  //----------------------------------------------------------------------------
  // TODO 1: Declare randomizable fields
  // Hints: 
  // - addr (32-bit)
  // - data (32-bit) 
  // - write_enable (1-bit)
  // - burst_length (4-bit, 1-16 beats)
  //----------------------------------------------------------------------------
  
  // YOUR CODE HERE
  rand bit [31:0] addr;
  rand bit [31:0] data;
  rand bit        write_enable;  // 1=write, 0=read
  rand bit [3:0]  burst_length;  // 1-16
  
  
  //----------------------------------------------------------------------------
  // Response fields (not randomized)
  //----------------------------------------------------------------------------
  bit [1:0] bresp;  // Write response: 0=OKAY, 1=EXOKAY, 2=SLVERR, 3=DECERR
  bit [31:0] rdata; // Read data
  bit [1:0] rresp;  // Read response
  
  
  //----------------------------------------------------------------------------
  // TODO 2: Add constraints
  // Hint: Valid address range 0x0000_0000 to 0x0000_FFFF
  //       Burst length 1-16
  //----------------------------------------------------------------------------
  
  constraint valid_addr_c {
    // YOUR CODE HERE
    addr inside {[32'h0000_0000:32'h0000_FFFF]};
  }
  
  constraint valid_burst_c {
    // YOUR CODE HERE
    burst_length inside {[1:16]};
  }
  
  // TODO (Optional): Add constraint for 4-byte alignment
  constraint addr_alignment_c {
    // YOUR CODE HERE
    // Hint: addr[1:0] == 2'b00 makes it 4-byte aligned
  addr[1:0] == 2'b00;
  }
  
  
  //----------------------------------------------------------------------------
  // UVM Automation Macros
  //----------------------------------------------------------------------------
  `uvm_object_utils_begin(axi_seq_item)
    `uvm_field_int(addr, UVM_ALL_ON)
    `uvm_field_int(data, UVM_ALL_ON)
    `uvm_field_int(write_enable, UVM_ALL_ON)
    `uvm_field_int(burst_length, UVM_ALL_ON)
    `uvm_field_int(bresp, UVM_ALL_ON)
    `uvm_field_int(rdata, UVM_ALL_ON)
    `uvm_field_int(rresp, UVM_ALL_ON)
  `uvm_object_utils_end
  
  
  //----------------------------------------------------------------------------
  // Constructor
  //----------------------------------------------------------------------------
  function new(string name = "axi_seq_item");
    super.new(name);
  endfunction
  
  
  //----------------------------------------------------------------------------
  // Optional: Custom print method for better debugging
  //----------------------------------------------------------------------------
  function void do_print(uvm_printer printer);
    super.do_print(printer);
    // TODO (Optional): Add custom print format
    // printer.print_field("addr", addr, 32, UVM_HEX);
    printer.print_field("addr", addr, 32, UVM_HEX);
    printer.print_field("data", data, 32, UVM_HEX);
    printer.print_field("write_enable", write_enable, 1, UVM_DEC);      
    printer.print_field("burst_length", burst_length, 4, UVM_DEC);
    printer.print_field("bresp", bresp, 2, UVM_DEC);
    printer.print_field("rdata", rdata, 32, UVM_HEX);
    printer.print_field("rresp", rresp, 2, UVM_DEC);    
  endfunction
  
endclass

//==============================================================================
// NOTES FOR LEARNING:
//==============================================================================
// 1. Why use 'rand' keyword?
//    - Answer: to generate the random data 
//
// 2. Why are bresp, rdata, rresp NOT randomized?
//    - Answer: we need bresp - beacuse after write operation we need to know whether the operation is succes ful or not. , 
//but read operation if there is any error master wil get error signal from slave which is kind of response only , so need for extra channel for read resposne
//
// 3. What does `uvm_object_utils_begin do?
//    - Answer: it register the class with uvm_factory , which can later be used for over riding and when creating class we need to use create_id method , then only we can use facory over rides 
//
//==============================================================================
