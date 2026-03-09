//==============================================================================
// File: axi_driver.sv
// Description: AXI Driver - Drives transactions to DUT
// Author: [Your Name]
// Date: January 15, 2026
//==============================================================================

class axi_driver extends uvm_driver#(axi_seq_item);
  `uvm_component_utils(axi_driver)
  
  //----------------------------------------------------------------------------
  // Virtual Interface
  //----------------------------------------------------------------------------
  virtual axi_if vif;  // Will be connected to DUT signals
  
  
  //----------------------------------------------------------------------------
  // Constructor
  //----------------------------------------------------------------------------
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction
  
  
  //----------------------------------------------------------------------------
  // Build Phase: Get virtual interface from config_db
  //----------------------------------------------------------------------------
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif))
      `uvm_fatal("NOVIF", "Virtual interface not found!")
  endfunction
  
  
  //----------------------------------------------------------------------------
  // TODO 5-7: Main driver loop
  // Hints:
  // TODO 5: Get item from sequencer using seq_item_port.get_next_item(req)
  // TODO 6: Drive transaction based on req.write_enable
  // TODO 7: Signal completion using seq_item_port.item_done()
  //----------------------------------------------------------------------------
  
  virtual task run_phase(uvm_phase phase);
    axi_seq_item req;
    
    // Wait for reset
    wait_for_reset();
    
    forever begin
      
      // TODO 5: Get next item
      seq_item_port.get_next_item(req);
      
      // TODO 6: Drive transaction based on type
      if (req.write_enable == 1) begin
        drive_write(req);
      end else begin
        drive_read(req);
      end
      
      // TODO 7: Signal completion
      seq_item_port.item_done();
      
    end
  endtask
  
  
  //----------------------------------------------------------------------------
  // TODO 8: Implement drive_write task
  // AXI Write has 3 phases:
  // 1. Write Address Channel (AW)
  // 2. Write Data Channel (W)
  // 3. Write Response Channel (B)
  //----------------------------------------------------------------------------
  
  task drive_write(axi_seq_item req);
    
    `uvm_info(get_type_name(), 
              $sformatf("Driving WRITE: addr=0x%0h data=0x%0h", 
                        req.addr, req.data), 
              UVM_HIGH)
    
    // YOUR CODE HERE
    
    // TODO 8.1: Drive Write Address Channel
    // Hints:
     @(posedge vif.clk);
     vif.awvalid <= 1'b1;
     vif.awaddr  <= req.addr;
     wait(vif.awready);
     @(posedge vif.clk);
     vif.awvalid <= 1'b0;
    
    
    
    // TODO 8.2: Drive Write Data Channel
    // Hints:
    vif.wvalid <= 1'b1;
    vif.wdata  <= req.data;
    vif.wlast  <= 1'b1;  // Single beat transfer
    wait(vif.wready);
    @(posedge vif.clk);
    vif.wvalid <= 1'b0;
    
    
    
    // TODO 8.3: Wait for Write Response
    // Hints:
     vif.bready <= 1'b1;
     wait(vif.bvalid);
     req.bresp = vif.bresp;  // Capture response
     @(posedge vif.clk);
     vif.bready <= 1'b0;
    
    
    
  endtask
  
  
  //----------------------------------------------------------------------------
  // Helper: Wait for reset
  //----------------------------------------------------------------------------
  task wait_for_reset();
    `uvm_info(get_type_name(), "Waiting for reset...", UVM_MEDIUM)
    wait(vif.rst_n == 0);
    wait(vif.rst_n == 1);
    `uvm_info(get_type_name(), "Reset released", UVM_MEDIUM)
  endtask
  
  
  //----------------------------------------------------------------------------
  // TODO (Future): Implement drive_read task
  //----------------------------------------------------------------------------
  task drive_read(axi_seq_item req);
    // Will implement in Phase 2
    `uvm_info(get_type_name(), "Read transaction - TBD", UVM_LOW)
  endtask
  
endclass

//==============================================================================
// QUESTIONS FOR LEARNING:
//==============================================================================
// Q1: Why do we use @(posedge vif.clk) before driving signals?
//     Answer: to synchronize with the clock edge , and the data will be caputured at next clock edge so , data mismatch will be avoided
//
// Q2: What happens if you call item_done() before actually driving signals?
//     Answer: drive task won't start and no signals will be driven to dut , then the control wil be gone to sequence and generate next item 
//
// Q3: Why capture bresp into req.bresp?
//     Answer: to verifiy the write transaction is successfull or not 
//
// Q4: Draw the timing diagram for AXI write handshake
//     [Space for drawing]
// in ar channel we provide the address from the master 
// then we load the data in w channel , along we have data valid  
// type of write also we mention , incremt or burst or (still learning this part any help will be encouraging)
//
//==============================================================================
