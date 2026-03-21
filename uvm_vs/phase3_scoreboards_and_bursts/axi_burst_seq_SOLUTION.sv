//==============================================================================
// File: axi_burst_seq_SOLUTION.sv
// Description: SOLUTION - AXI Burst Sequence
// Author: [Your Name]
// Date: [Current Date]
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
    // SOLUTION 1: Generate INCR bursts
    //--------------------------------------------------------------------------

    `uvm_info(get_type_name(), "--- Generating INCR Bursts ---", UVM_LOW)
    repeat(num_bursts) begin
      req = axi_seq_item::type_id::create("req");
      start_item(req);

      // SOLUTION: Set parameters for INCR burst
      assert(req.randomize() with {
        write_enable == 1;
        burst_length == 8;  // 9 beats
        // burst_type == 2'b01; // Assuming 01 is INCR if field exists
      }) else `uvm_error(get_type_name(), "Randomization Failed for INCR")

      `uvm_info(get_type_name(),
                $sformatf("Generated INCR burst: Addr=0x%0h, Length=%0d",
                          req.addr, req.burst_length),
                UVM_LOW)

      finish_item(req);
    end

    //--------------------------------------------------------------------------
    // SOLUTION 2: Generate WRAP bursts
    //--------------------------------------------------------------------------

    `uvm_info(get_type_name(), "--- Generating WRAP Bursts ---", UVM_LOW)
    repeat(num_bursts) begin
      req = axi_seq_item::type_id::create("req");
      start_item(req);

      // SOLUTION: Set parameters for WRAP burst (Length must be 2, 4, 8, 16)
      assert(req.randomize() with {
        write_enable == 1;
        burst_length inside {1, 3, 7, 15}; // Which correspond to 2, 4, 8, 16 beats. (Remember Length = AxLen + 1)
        // burst_type == 2'b10; // Assuming 10 is WRAP
        addr[3:0] == 4'b0000; // Aligned to 16 bytes
      }) else `uvm_error(get_type_name(), "Randomization Failed for WRAP")

      `uvm_info(get_type_name(),
                $sformatf("Generated WRAP burst: Addr=0x%0h, Length=%0d",
                          req.addr, req.burst_length + 1),
                UVM_LOW)

      finish_item(req);
    end

  endtask
endclass

//==============================================================================
// QUESTIONS FOR LEARNING (ANSWERS):
//==============================================================================
// Q1: What happens if you specify a WRAP burst length of 5?
//     Answer: It violates the AXI protocol. WRAP bursts must have a length of
//             2, 4, 8, or 16 beats. The DUT or monitor will likely flag a protocol error.
//
// Q2: In an INCR burst with length 4 and size 4 bytes, starting at 0x1000,
//     what are the addresses of the 4 beats?
//     Answer: 0x1000, 0x1004, 0x1008, 0x100C.
//==============================================================================
