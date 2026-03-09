//==============================================================================
// File: axi_slave_seq.sv
// Description: AXI Slave Response Sequence - Reactive sequence
// Author: [Your Name]
// Date: January 16, 2026
//==============================================================================
//
// KEY CONCEPT: Slave sequences are REACTIVE!
//
// MASTER sequence (proactive):      SLAVE sequence (reactive):
// - Generates transactions          - Waits for master requests
// - Decides what/when to send       - Responds to requests
// - Controls flow                   - Follows master's timing
//
//==============================================================================

class axi_slave_response_seq extends uvm_sequence#(axi_slave_seq_item);
  `uvm_object_utils(axi_slave_response_seq)
  
  //----------------------------------------------------------------------------
  // Optional: Memory model for slave
  //----------------------------------------------------------------------------
  bit [31:0] memory [bit[31:0]];  // Associative array for sparse memory
  
  
  //----------------------------------------------------------------------------
  // Configuration
  //----------------------------------------------------------------------------
  bit enable_errors = 0;  // If 1, randomly inject errors
  int error_rate = 5;     // 5% error rate
  
  
  //----------------------------------------------------------------------------
  // Constructor
  //----------------------------------------------------------------------------
  function new(string name = "axi_slave_response_seq");
    super.new(name);
  endfunction
  
  
  //----------------------------------------------------------------------------
  // TODO 4: Implement reactive slave sequence
  //
  // CONCEPT: Slave sequence runs FOREVER, waiting for master requests
  //
  // FLOW:
  // 1. Create response item
  // 2. start_item(rsp)  ← Waits for driver to be ready
  // 3. Randomize response (bresp, rdata, delay)
  // 4. For reads: populate rdata from memory
  // 5. For writes: update memory
  // 6. finish_item(rsp) ← Sends response to driver
  // 7. Loop forever
  //
  // HINTS:
  // - Use forever begin ... end
  // - Slave driver will provide master's request via TLM
  // - Response item will have addr, wdata, write_enable already set by driver
  //----------------------------------------------------------------------------
  
  virtual task body();
    axi_slave_seq_item rsp;
    
    `uvm_info(get_type_name(), "Slave response sequence started", UVM_MEDIUM)
    
    // CORRECTED CODE:
    forever begin
      // 1. Create response item
      rsp = axi_slave_seq_item::type_id::create("rsp");
      
      // 2. Wait for driver to be ready
      //    CRITICAL FIX: Removed get_response()!
      //    OLD (WRONG): get_response(rsp);
      //    WHY WRONG: Slave sequences DON'T GET responses, they CREATE them!
      //               Driver fills addr/wdata/write_enable during start_item()
      start_item(rsp);
      //    ↑ This blocks until driver calls get_next_item()
      //    ↑ When it returns, rsp has: addr, wdata, write_enable from master
      
      // 3. Generate response based on request type
      if (rsp.write_enable == 1) begin
        handle_write(rsp);  // Store data, generate bresp
      end else begin
        handle_read(rsp);   // Load data, generate rdata/rresp
      end
      
      // 4. Send response to driver (fixed typo)
      finish_item(rsp);
      
    end
  endtask
  
  
  //----------------------------------------------------------------------------
  // Helper: Handle read request
  //----------------------------------------------------------------------------
  task handle_read(axi_slave_seq_item rsp);
    // CORRECTED CODE:
    // FIXES:
    // 1. Use memory.exists() not inside operator
    // 2. Add bit width 2'b to response codes
    // 3. Close constraint block properly with });
    // 4. Add else for randomization failure
    
    if (memory.exists(rsp.addr)) begin
      // Address exists in memory - return stored data
      assert(rsp.randomize() with {
        rdata == memory[rsp.addr];
        rresp == 2'b00;  // OKAY response
      }) else `uvm_error(get_type_name(), "Read randomization failed")
    end else begin
      // Address doesn't exist - return error
      assert(rsp.randomize() with {
        rdata == 32'hDEAD_BEEF;  // Debug pattern
        rresp inside {2'b10, 2'b11};  // SLVERR or DECERR
      }) else `uvm_error(get_type_name(), "Read randomization failed")
    end
    
    
    
    `uvm_info(get_type_name(), 
              $sformatf("READ: addr=0x%0h data=0x%0h resp=%s", 
                        rsp.addr, rsp.rdata, rsp.get_resp_name(rsp.rresp)), 
              UVM_HIGH)
  endtask
  
  
  //----------------------------------------------------------------------------
  // Helper: Handle write request
  //----------------------------------------------------------------------------
  task handle_write(axi_slave_seq_item rsp);
    // CORRECTED CODE:
    // FIXES:
    // 1. Add bit width to bresp values
    // 2. Add else clause for randomization failure
    
    // 1. Store write data in memory
    memory[rsp.addr] = rsp.wdata;
    
    // 2. Generate write response (fixed: added 2'b prefix)
    assert(rsp.randomize() with {
      bresp == 2'b00;  // OKAY - write successful
    }) else `uvm_error(get_type_name(), "Write randomization failed")
    
    
    `uvm_info(get_type_name(), 
              $sformatf("WRITE: addr=0x%0h data=0x%0h resp=%s", 
                        rsp.addr, rsp.wdata, rsp.get_resp_name(rsp.bresp)), 
              UVM_HIGH)
  endtask
  
endclass

//==============================================================================
// QUESTIONS FOR LEARNING:
//==============================================================================
// Q1: Why does slave sequence run forever?
//     YOUR ANSWER: Master controls transactions, slave responds whenever called.
//     ✅ CORRECT! Slave is REACTIVE, must always be ready.
//
// Q2: How does slave know what address master is accessing?
//     YOUR ANSWER: get_response from master driver captured by slave sequencer.
//     ❌ WRONG! This is your critical mistake!
//     ✅ CORRECT: Driver fills rsp fields DURING start_item():
//        1. start_item(rsp) blocks
//        2. Driver calls get_next_item(rsp)
//        3. Driver populates: rsp.addr, rsp.wdata, rsp.write_enable
//        4. start_item() returns
//        5. Sequence now sees master's request in rsp
//        NO get_response()! That's for master sequences!
//
// Q3: What happens if slave sequence doesn't call start_item()?
//     YOUR ANSWER: Sequence not sent to sequencer, driver gets nothing, fails.
//     ✅ MOSTLY CORRECT! More precisely:
//        - Driver calls get_next_item() and BLOCKS forever
//        - Master requests never get responses
//        - System hangs/times out
//
// Q4: Difference between master sequence and slave sequence?
//     Master: - Fixed number of transactions (repeat N)
//             - Generates REQUEST (addr, wdata)
//             - Uses get_response() to receive responses
//             - Proactive (initiates)
//     Slave:  - Runs forever
//             - Generates RESPONSE (rdata, bresp, rresp)
//             - NEVER uses get_response() - creates responses!
//             - Reactive (responds) 
//==============================================================================

//==============================================================================
// REACTIVE vs PROACTIVE SEQUENCES
//==============================================================================
//
// PROACTIVE (Master):               REACTIVE (Slave):
// ═══════════════════               ═════════════════
//
// repeat(N) begin                   forever begin
//   req = create()                    rsp = create()
//   start_item(req)                   start_item(rsp)
//   randomize(req)                    // Driver fills addr, wdata
//   finish_item(req)                  randomize(rsp)  // Only response fields
// end                                 finish_item(rsp)
//                                   end
//
// - Decides WHAT to send            - Reacts to WHAT it receives
// - Decides WHEN to send            - Responds WHEN asked
// - Finite (N transactions)         - Infinite (always ready)
//
//==============================================================================
