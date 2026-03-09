//==============================================================================
// File: axi_slave_driver.sv
// Description: AXI Slave Driver - Responds to master transactions
// Author: [Your Name]
// Date: January 16, 2026
//==============================================================================
//
// KEY CONCEPT: Slave driver is REACTIVE!
//
// Master driver:                    Slave driver:
// - Gets transaction from sequence  - Waits for master on bus
// - Drives to DUT                   - Responds when master requests
// - Sends response back             - Gets response from sequence
//
//==============================================================================

class axi_slave_driver extends uvm_driver#(axi_slave_seq_item);
  `uvm_component_utils(axi_slave_driver)
  
  // Virtual interface (would connect to DUT)
  // virtual axi_if vif;
  
  //----------------------------------------------------------------------------
  // Constructor
  //----------------------------------------------------------------------------
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction
  
  
  //----------------------------------------------------------------------------
  // TODO 5: Implement slave driver
  //
  // FLOW (Reactive!):
  // 1. Wait for master transaction on bus (simulated here)
  // 2. Get response from sequencer (get_next_item)
  // 3. Populate response fields (addr, wdata from master)
  // 4. Drive response on bus
  // 5. Signal done (item_done)
  //
  // NOTE: In real HW, steps 1 and 2 happen in parallel!
  //       Here we simulate master request, then get sequence response
  //----------------------------------------------------------------------------
  
  virtual task run_phase(uvm_phase phase);
    axi_slave_seq_item rsp;
    
    forever begin
      //------------------------------------------------------------------------
      // STEP 1: Simulate receiving master request (in real HW, monitor bus)
      //------------------------------------------------------------------------
      bit [31:0] master_addr;
      bit [31:0] master_wdata;
      bit        master_write_en;
      
      // Simulate master transaction arrival
      wait_for_master_request(master_addr, master_wdata, master_write_en);
      
      `uvm_info(get_type_name(), 
                $sformatf("Received master request: %s addr=0x%0h data=0x%0h", 
                          master_write_en ? "WRITE" : "READ",
                          master_addr, master_wdata), 
                UVM_MEDIUM)
      
      //------------------------------------------------------------------------
      // STEP 2: Get response from sequence
      //------------------------------------------------------------------------
      seq_item_port.get_next_item(rsp);
      
      //------------------------------------------------------------------------
      // STEP 3: Fill in master's request info (sequence doesn't know this!)
      //------------------------------------------------------------------------
      rsp.addr = master_addr;
      rsp.wdata = master_wdata;
      rsp.write_enable = master_write_en;
      
      `uvm_info(get_type_name(), 
                $sformatf("Sequence generated response: %s", 
                          rsp.write_enable ? 
                          $sformatf("bresp=%s", rsp.get_resp_name(rsp.bresp)) :
                          $sformatf("rdata=0x%0h rresp=%s", 
                                    rsp.rdata, rsp.get_resp_name(rsp.rresp))), 
                UVM_MEDIUM)
      
      //------------------------------------------------------------------------
      // STEP 4: Drive response on bus
      //------------------------------------------------------------------------
      if (rsp.write_enable) begin
        drive_write_response(rsp);
      end else begin
        drive_read_response(rsp);
      end
      
      //------------------------------------------------------------------------
      // STEP 5: Signal sequence that response is done
      //------------------------------------------------------------------------
      seq_item_port.item_done();
      
    end
  endtask
  
  
  //----------------------------------------------------------------------------
  // Simulate waiting for master request (in real HW, this monitors bus signals)
  //----------------------------------------------------------------------------
  task wait_for_master_request(output bit [31:0] addr,
                                output bit [31:0] wdata,
                                output bit write_en);
    // Simulate random master requests
    #($urandom_range(10, 50)); // Random delay
    
    addr = $urandom_range(32'h0000_0000, 32'h0000_0FFF);
    wdata = $urandom();
    write_en = $urandom_range(0, 1);
  endtask
  
  
  //----------------------------------------------------------------------------
  // Drive write response on bus
  //----------------------------------------------------------------------------
  task drive_write_response(axi_slave_seq_item rsp);
    // Simulate response delay
    repeat(rsp.delay) #10ns;
    
    // In real HW: Drive bresp on B channel
    `uvm_info(get_type_name(), 
              $sformatf("Driving WRITE response: bresp=%s after %0d cycles", 
                        rsp.get_resp_name(rsp.bresp), rsp.delay), 
              UVM_HIGH)
  endtask
  
  
  //----------------------------------------------------------------------------
  // Drive read response on bus
  //----------------------------------------------------------------------------
  task drive_read_response(axi_slave_seq_item rsp);
    // Simulate response delay
    repeat(rsp.delay) #10ns;
    
    // In real HW: Drive rdata, rresp on R channel
    `uvm_info(get_type_name(), 
              $sformatf("Driving READ response: rdata=0x%0h rresp=%s after %0d cycles", 
                        rsp.rdata, rsp.get_resp_name(rsp.rresp), rsp.delay), 
              UVM_HIGH)
  endtask
  
endclass

//==============================================================================
// QUESTIONS FOR LEARNING:
//==============================================================================
// Q1: Why does slave driver call get_next_item() AFTER receiving master request?
//     Answer: to send the response behavior to master if read transaction sequence is present 
//if master is the dut we are trying to verify , then we replicate the behaviour of the slave to master module
//
// Q2: Who fills in rsp.addr and rsp.wdata?
//     Answer: this we get from the master 
//
// Q3: Why does sequence randomize only bresp/rdata, not addr?
//     Answer: addr is provided by the master , and data is stored in slave ,and response , so we randomize rresp and rdata not addr
//
// Q4: In real hardware, how would you detect master request?
//     Answer: axi we follow handshake mechanism , so when master isput the data , addr , control signals , it asserts the valid signal , then the slave has to responsd with ready depending on the process slave is involved 
// Q5: What if slave driver doesn't call item_done()?
// if slave doesn't call item_done the data is not passed ton the driver sidde and simulation will get struct and new sequence won't be genrated 
//
//==============================================================================

//==============================================================================
// MASTER vs SLAVE DRIVER COMPARISON
//==============================================================================
//
// MASTER DRIVER:                    SLAVE DRIVER:
// ══════════════                    ═════════════
//
// forever begin                     forever begin
//   get_next_item(req)                wait_for_master()  ← NEW!
//   drive_to_bus(req)                 get_next_item(rsp)
//   item_done()                       populate_rsp()     ← NEW!
// end                                 drive_to_bus(rsp)
//                                     item_done()
//                                   end
//
// - PROACTIVE (initiates)           - REACTIVE (responds)
// - Sequence controls timing        - Master controls timing
// - Drives requests                 - Drives responses
//
//==============================================================================
