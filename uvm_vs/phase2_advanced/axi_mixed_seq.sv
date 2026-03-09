//==============================================================================
// File: axi_mixed_seq.sv
// Description: Mixed Read/Write Sequence - Real-world traffic pattern
// Author: [Your Name]
// Date: January 16, 2026
//==============================================================================
//
// LEARNING OBJECTIVES:
// 1. Combine reads and writes in one sequence
// 2. Implement write-then-read-back verification pattern
// 3. Use weighted randomization for realistic traffic
// 4. Practice data checking
//
//==============================================================================

class axi_mixed_seq extends uvm_sequence#(axi_seq_item);
  `uvm_object_utils(axi_mixed_seq)
  
  //----------------------------------------------------------------------------
  // TODO 3: Add configuration
  //----------------------------------------------------------------------------
  
  // YOUR CODE HERE
  int num_transactions = 20;
  
  // Traffic distribution (70% writes, 30% reads is realistic)
  int write_weight = 70;
  int read_weight = 30;
  
  
  //----------------------------------------------------------------------------
  // Statistics
  //----------------------------------------------------------------------------
  int write_count = 0;
  int read_count = 0;
  
  
  //----------------------------------------------------------------------------
  // Constructor
  //----------------------------------------------------------------------------
  function new(string name = "axi_mixed_seq");
    super.new(name);
  endfunction
  
  
  //----------------------------------------------------------------------------
  // TODO 4: Main sequence - Generate mixed read/write traffic
  //
  // HINTS:
  // 1. Use repeat() loop
  // 2. Use weighted randomization (dist constraint)
  // 3. For WRITES: get_response() optional
  // 4. For READS: get_response() MANDATORY
  // 5. Track statistics
  //
  // CHALLENGE: Use inline constraint with dist operator!
  //----------------------------------------------------------------------------
  
  virtual task body();
    axi_seq_item req, rsp;
    
    `uvm_info(get_type_name(), 
              $sformatf("Starting %0d mixed transactions (%0d%% W, %0d%% R)", 
                        num_transactions, write_weight, read_weight), 
              UVM_MEDIUM)
    
    // YOUR CODE HERE
    repeat(num_transactions) begin
      req = axi_seq_item::type_id::create("req");
      start_item(req);
      assert(req.randomize with {
        write_enable dist {write_weight :=1; read_weight :=0;}
      })
      finsih_item(req);
    if (req.write_enable ==1) begin
      write_count++;
      `uvm_info(get_type_name(),$sformatf("generated write transaction : Addr=0x%0h, Data=0x%0h",req.addr,req.data),UVM_LOW)

    end
    else begin
      rsp= axi_seq_item::type_id::create("rsp");
      read_count++;
      get_response(rsp);
      if (rsp.rresp == 2'b00) begin
        `uvm_info(get_type_name(),$sformatf("Read successful : Addr=0x%0h, Data=0x%0h, Resp=%s",rsp.addr,rsp.rdata,rsp.get_resp_name(rsp.rresp)),UVM_LOW)
      end else begin
        `uvm_error(get_type_name(),$sformatf("Read failed : Addr=0x%0h, Resp=%s",rsp.addr,rsp.get_resp_name(rsp.rresp)))
      end
    end
    end
    
    
    
    
    
    
    
    
    
    
  endtask
  
  
  //----------------------------------------------------------------------------
  // Post-body: Print statistics
  //----------------------------------------------------------------------------
  virtual task post_body();
    super.post_body();
    
    `uvm_info(get_type_name(), 
              $sformatf("\n" +
                        "========================================\n" +
                        "  MIXED SEQUENCE SUMMARY\n" +
                        "========================================\n" +
                        "Total:      %0d\n" +
                        "Writes:     %0d (%.1f%%)\n" +
                        "Reads:      %0d (%.1f%%)\n" +
                        "========================================", 
                        num_transactions,
                        write_count, (write_count * 100.0) / num_transactions,
                        read_count, (read_count * 100.0) / num_transactions), 
              UVM_LOW)
  endtask
  
endclass

//==============================================================================
// ADVANCED: Write-then-Read-Back Sequence
//==============================================================================

class axi_write_read_back_seq extends uvm_sequence#(axi_seq_item);
  `uvm_object_utils(axi_write_read_back_seq)
  
  int num_locations = 5;
  
  function new(string name = "axi_write_read_back_seq");
    super.new(name);
  endfunction
  
  //----------------------------------------------------------------------------
  // TODO 5 (CHALLENGE): Implement write-read-verify pattern
  //
  // REQUIREMENT:
  // 1. Write random data to address
  // 2. Read from same address
  // 3. Verify data matches
  // 4. Repeat for num_locations addresses
  //
  // HINTS:
  // - Save written data before reading
  // - Use get_response() for both write and read
  // - Compare written vs read data
  //----------------------------------------------------------------------------
  
  virtual task body();
    axi_seq_item req, rsp;
    bit [31:0] written_data;
    bit [31:0] test_addr;
    int pass_count = 0;
    int fail_count = 0;
    
    `uvm_info(get_type_name(), 
              $sformatf("Testing %0d write-read-back locations", num_locations), 
              UVM_LOW)
    
    // CORRECTED CODE:
    repeat(num_locations) begin
      //---------------------------------------------------
      // WRITE PHASE
      //---------------------------------------------------
      req = axi_seq_item::type_id::create("req");
      start_item(req);
      
      assert(req.randomize() with {
        write_enable == 1;
      }) else `uvm_error(get_type_name(), "Write randomization failed")
      
      finish_item(req);
      
      // CRITICAL FIXES:
      // 1. req.wdata not req.data (field name)
      // 2. test_addr not test_Addr (consistent case)
      written_data = req.wdata;
      test_addr = req.addr;
      
      `uvm_info(get_type_name(), 
                $sformatf("WRITE: Addr=0x%0h, Data=0x%0h", 
                          test_addr, written_data), 
                UVM_LOW)
      
      //---------------------------------------------------
      // READ PHASE
      //---------------------------------------------------
      req = axi_seq_item::type_id::create("req");
      start_item(req);
      
      assert(req.randomize() with {
        write_enable == 0;
        addr == test_addr;  // Read from SAME address
      }) else `uvm_error(get_type_name(), "Read randomization failed")
      
      finish_item(req);
      
      // FIXED: Don't create rsp - driver creates it
      get_response(rsp);
      
      //---------------------------------------------------
      // VERIFY
      //---------------------------------------------------
      if (rsp.rdata == written_data) begin
        pass_count++;
        `uvm_info(get_type_name(), 
                  $sformatf("✓ PASS: Addr=0x%0h, Data=0x%0h matches", 
                            rsp.addr, rsp.rdata), 
                  UVM_LOW)
      end else begin
        fail_count++;
        `uvm_error(get_type_name(), 
                   $sformatf("✗ FAIL: Addr=0x%0h, Expected=0x%0h, Got=0x%0h",
                             rsp.addr, written_data, rsp.rdata))
      end
    end
    
    // Print final results
    `uvm_info(get_type_name(), 
              $sformatf("\n" +
                        "========================================\n" +
                        "  WRITE-READ-BACK RESULTS\n" +
                        "========================================\n" +
                        "Total Tests:    %0d\n" +
                        "Passed:         %0d\n" +
                        "Failed:         %0d\n" +
                        "========================================", 
                        num_locations, pass_count, fail_count), 
              UVM_LOW)
  endtask
  
endclass

//==============================================================================
// QUESTIONS FOR LEARNING:
//==============================================================================
// Q1: Why use 70/30 split for write/read in realistic traffic?
//     YOUR ANSWER: Generic scenario where both are present, reads are less,
//                  status/control flags based on reads, so more writes needed.
//     ✅ CORRECT! In real systems:
//        - Writes (configuration, data input) are frequent
//        - Reads (status checks, data retrieval) are less frequent
//        - 70/30 mimics real-world processor/DMA traffic patterns
//
// Q2: In write-read-back, why save written_data?
//     YOUR ANSWER: Write data is random, need to save for comparison with read.
//     ✅ CORRECT! Random stimulus must be captured for verification.
//        Alternative: Use predictor/scoreboard to track expected values.
//
// Q3: What if read data doesn't match written data?
//     YOUR ANSWERS:
//     1. Data corrupted during write or read
//     2. Other process wrote to same address
//     3. Bridge error occurred
//     ✅ ALL CORRECT! Additional reasons:
//     4. CRITICAL: Variable mismatch (test_Addr vs test_addr) - YOUR BUG!
//     5. Address decode error in DUT
//     6. Memory initialization issue
//     7. Timing violation in design
//
// Q4: How would you modify this to test burst reads/writes?
//     YOUR ANSWER: Use fork/join for AXI duplex, control with burst signals.
//     ❌ PARTIALLY WRONG:
//        - Burst ≠ fork/join! Burst is SINGLE transaction with MULTIPLE beats
//        - fork/join is for PARALLEL independent transactions
//     ✅ CORRECT APPROACH:
//        1. Add burst fields to seq_item:
//           rand bit [7:0] burst_length;  // 1-256 beats
//           rand burst_type_e burst_type; // FIXED, INCR, WRAP
//        2. Randomize burst parameters:
//           assert(req.randomize() with {
//             burst_length inside {[1:16]};
//             burst_type == INCR;
//           });
//        3. Driver handles multiple data beats in ONE transaction
//        4. Use fork/join ONLY for parallel independent bursts 
//
//==============================================================================
