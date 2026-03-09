//==============================================================================
// File: axi_read_seq.sv
// Description: AXI Read Sequence - Generates read transactions
// Author: [Your Name]
// Date: January 16, 2026
//==============================================================================
// 
// LEARNING OBJECTIVES:
// 1. Create read sequences (vs write sequences from Phase 1)
// 2. Use get_response() to capture read data (MANDATORY for reads!)
// 3. Verify read data
// 4. Handle read errors
//
//==============================================================================

class axi_read_seq extends uvm_sequence#(axi_seq_item);
  `uvm_object_utils(axi_read_seq)
  
  //----------------------------------------------------------------------------
  // TODO 1: Add configuration parameters
  // How many read transactions should this sequence generate?
  //----------------------------------------------------------------------------
  
  // YOUR CODE HERE
  int num_reads = 10;
  
  // Optional: Specific address range for reads
  bit [31:0] start_addr = 32'h0000_0000;
  bit [31:0] end_addr   = 32'h0000_0FFF;
  
  
  //----------------------------------------------------------------------------
  // Statistics tracking (optional but good practice)
  //----------------------------------------------------------------------------
  int successful_reads = 0;
  int failed_reads = 0;
  
  
  //----------------------------------------------------------------------------
  // Constructor
  //----------------------------------------------------------------------------
  function new(string name = "axi_read_seq");
    super.new(name);
  endfunction
  
  
  //----------------------------------------------------------------------------
  // Pre-body: Setup before sequence starts
  //----------------------------------------------------------------------------
  virtual task pre_body();
    super.pre_body();
    `uvm_info(get_type_name(), 
              $sformatf("Starting %0d read transactions", num_reads), 
              UVM_MEDIUM)
  endtask
  
  
  //----------------------------------------------------------------------------
  // TODO 2: Main sequence logic - Generate read transactions
  // 
  // HINTS:
  // 1. Use repeat(num_reads) loop
  // 2. Create req using type_id::create()
  // 3. start_item(req)
  // 4. Randomize with write_enable == 0 (READ!)
  // 5. finish_item(req)
  // 6. **MUST** use get_response(rsp) to get read data!
  // 7. Check rsp.rresp for errors
  // 8. Use rsp.rdata to get the data
  //
  // CRITICAL: For reads, you MUST call get_response()!
  //           Otherwise you won't get the read data!
  //----------------------------------------------------------------------------
  
  virtual task body();
    axi_seq_item req, rsp;
    
    // CORRECTED CODE:
    repeat(num_reads) begin
      // 1. Create request (fixed case: axi_seq_item)
      req = axi_seq_item::type_id::create("req");
      start_item(req);
      
      // 2. Randomize with read constraint
      assert(req.randomize() with {
        write_enable == 0;
        addr >= start_addr;
        addr <= end_addr;
      }) else `uvm_error(get_type_name(), "Randomization failed")
      
      finish_item(req);
      
      // 3. Get response - Driver creates rsp, we just receive it!
      //    FIXED: Removed manual rsp creation
      get_response(rsp);
      
      // 4. Check response (fixed: $sformatf not $formatf)
      if (rsp.rresp == 2'b00) begin 
        successful_reads++;
        `uvm_info(get_type_name(), 
                  $sformatf("Read SUCCESS: Addr=0x%0h, Data=0x%0h, Resp=%s",
                            rsp.addr, rsp.rdata, rsp.get_resp_name(rsp.rresp)), 
                  UVM_LOW)
      end else begin
        failed_reads++;
        `uvm_error(get_type_name(), 
                   $sformatf("Read FAILED: Addr=0x%0h, Resp=%s",
                             rsp.addr, rsp.get_resp_name(rsp.rresp)))
      end
    end
    
  end
    
    
    
    
    
    
    
    
    
  endtask
  
  
  //----------------------------------------------------------------------------
  // Post-body: Print statistics after sequence completes
  //----------------------------------------------------------------------------
  virtual task post_body();
    super.post_body();
    
    `uvm_info(get_type_name(), 
              $sformatf("\n" +
                        "========================================\n" +
                        "  READ SEQUENCE SUMMARY\n" +
                        "========================================\n" +
                        "Total Reads:     %0d\n" +
                        "Successful:      %0d (%.1f%%)\n" +
                        "Failed:          %0d (%.1f%%)\n" +
                        "========================================", 
                        num_reads,
                        successful_reads, (successful_reads * 100.0) / num_reads,
                        failed_reads, (failed_reads * 100.0) / num_reads), 
              UVM_LOW)
  endtask
  
endclass

//==============================================================================
// QUESTIONS FOR LEARNING:
//==============================================================================
// Q1: Why is get_response() MANDATORY for read transactions?
//     Answer:because the slave sends the read data , if the data sent by the slave has eroor , then slave send the information to master is that
// data is curroputed so handle accordingly , or else if the slave if the slave did properly reieved the master request then slave send the error information 
// to master which imply transaction failed , this response will be present on the vif , we need to caputure this by get_response() in sequence , which is
//sent by the driver to replicate the behaviour of the master , which reacts on the slave response to generate next sequence on the present outputs provided by the slave
//get response provide the fucntionality to capture the response and react on that which comes handy when debugging the design and we can track the outputs and write sequence for extensive testing 
//
// Q2: What's the difference between req and rsp in a read transaction?
//     Answer:req and rsp are the transaction item , which acts like data_holders
//the req is on which generated sequence is pushed to driver to drive on the bus , and rsp is the response which is captured from the driver after driving the req on the bus
//
// Q3: What does rresp == 2'b00 mean?
//     Answer: there is no error in the read transaction
//
// Q4: Can you have a read sequence without get_response()?
//     YOUR ANSWER: For high bandwidth/AI units where errors can be neglected,
//                  or for faster testbench, or for debug without monitor.
//     ❌ WRONG! This misunderstands the purpose:
//     ✅ CORRECT: NO! Without get_response() for reads:
//        - You NEVER get rdata from memory!
//        - Sequence doesn't know what was read
//        - Response stuck in driver queue → memory leak
//        - For high bandwidth: Use pipelining (multiple outstanding reads)
//          NOT skipping get_response()!
//
// Q5: Write code to read from 3 consecutive addresses (0x1000, 0x1004, 0x1008):
//     YOUR CODE: Had typos but logic was correct!
//     ✅ CORRECTED VERSION:
//task body();
//  axi_seq_item req, rsp;
//  for(int i = 0; i < 3; i++) begin
//    req = axi_seq_item::type_id::create("req");  // Create req!
//    start_item(req);
//    assert(req.randomize() with {
//      write_enable == 0;
//      addr == 32'h1000 + i*4;  // 0x1000, 0x1004, 0x1008
//    }) else `uvm_error(get_type_name(), "Randomization failed")
//    finish_item(req);
//    get_response(rsp);
//    `uvm_info(get_type_name(),
//              $sformatf("Read Addr=0x%0h, Data=0x%0h, Resp=%s",
//                        rsp.addr, rsp.rdata, rsp.get_resp_name(rsp.rresp)),
//              UVM_LOW)
//  end
//endtask
//==============================================================================

//==============================================================================
// COMPARISON: Read vs Write Sequence
//==============================================================================
//
// WRITE SEQUENCE:                    READ SEQUENCE:
// ═══════════════                    ══════════════
//
// req.write_enable = 1               req.write_enable = 0
// req.addr = ...                     req.addr = ...
// req.data = <random>                req.data = <don't care>
//                                    
// finish_item(req)                   finish_item(req)
//                                    
// get_response() is OPTIONAL         get_response() is MANDATORY!
// (only if checking bresp)           (to get rsp.rdata)
//                                    
// Use: rsp.bresp                     Use: rsp.rdata, rsp.rresp
//
//==============================================================================
