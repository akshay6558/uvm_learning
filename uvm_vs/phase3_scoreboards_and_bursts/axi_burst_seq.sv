//==============================================================================
// File: axi_burst_seq.sv
// Description: AXI Burst Sequence - Generates burst transactions
// Author: [Your Name]
// Date: [Current Date]
//==============================================================================
//
// LEARNING OBJECTIVES:
// 1. Generate multi-beat burst transactions.
// 2. Control burst type (INCR vs WRAP).
// 3. Control burst length and size.
//
//==============================================================================

class axi_burst_seq extends uvm_sequence#(axi_seq_item);
  `uvm_object_utils(axi_burst_seq)

  // Configuration
  int num_bursts = 5;

  function new(string name = "axi_burst_seq");
    super.new(name);
  endfunction

  virtual task body();
    axi_seq_item req;

    `uvm_info(get_type_name(), "Starting Burst Sequence...", UVM_MEDIUM)

    //--------------------------------------------------------------------------
    // TODO 1: Generate INCR bursts
    // HINT: We need to set the burst_type, burst_length, and burst_size
    // In our simplified axi_seq_item, burst_length is already defined (1-16).
    // Let's assume burst_type is an added field: rand bit [1:0] burst_type;
    // (For this exercise, imagine it exists and 2'b01 is INCR)
    //--------------------------------------------------------------------------

    `uvm_info(get_type_name(), "--- Generating INCR Bursts ---", UVM_LOW)
    repeat(num_bursts) begin
      req = axi_seq_item::type_id::create("req");
      start_item(req);

      // YOUR CODE HERE: Randomize for INCR burst
      // Set write_enable = 1
      // Set burst_length to be exactly 8 (which means 9 beats, assuming AxLEN encoding)
      // Set burst_type to 2'b01 (INCR)


      finish_item(req);
    end

    //--------------------------------------------------------------------------
    // TODO 2: Generate WRAP bursts
    // HINT: WRAP bursts have specific alignment rules.
    // Length must be 2, 4, 8, or 16.
    //--------------------------------------------------------------------------

    `uvm_info(get_type_name(), "--- Generating WRAP Bursts ---", UVM_LOW)
    repeat(num_bursts) begin
      req = axi_seq_item::type_id::create("req");
      start_item(req);

      // YOUR CODE HERE: Randomize for WRAP burst
      // Set write_enable = 1
      // Set burst_length to be 4 or 8 or 16
      // Set burst_type to 2'b10 (WRAP)
      // Ensure address is aligned (for simplicity, just align to 16 bytes: addr[3:0] == 0)


      finish_item(req);
    end

  endtask
endclass

//==============================================================================
// QUESTIONS FOR LEARNING:
//==============================================================================
// Q1: What happens if you specify a WRAP burst length of 5?
//     Answer:
//
// Q2: In an INCR burst with length 4 and size 4 bytes, starting at 0x1000,
//     what are the addresses of the 4 beats?
//     Answer:
//==============================================================================
