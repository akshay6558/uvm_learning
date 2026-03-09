//==============================================================================
// File: axi_write_seq.sv
// Description: AXI Write Sequence - Generates write transactions
// Author: [Your Name]
// Date: January 15, 2026
//==============================================================================

class axi_write_seq extends uvm_sequence#(axi_seq_item);
  `uvm_object_utils(axi_write_seq)

  //----------------------------------------------------------------------------
  // TODO 3: Add configuration parameters
  //----------------------------------------------------------------------------
  
  // YOUR CODE HERE
  // How many transactions should this sequence generate?
  int num_trans = 10;
  
  // (Optional) Add base address, address increment, etc.
  
  
  //----------------------------------------------------------------------------
  // Constructor
  //----------------------------------------------------------------------------
  function new(string name = "axi_write_seq");
    super.new(name);
  endfunction
  
  
  //----------------------------------------------------------------------------
  // Pre-body: Runs before main sequence logic
  //----------------------------------------------------------------------------
  virtual task pre_body();
    super.pre_body();
    // TODO (Optional): Add any setup code
    `uvm_info(get_type_name(), 
              $sformatf("Starting %0d write transactions", num_trans), 
              UVM_MEDIUM)
  endtask
  
  
  //----------------------------------------------------------------------------
  // TODO 4: Main sequence logic - Generate write transactions
  // Hints:
  // 1. Use repeat() loop for num_trans iterations
  // 2. Create item: req = axi_seq_item::type_id::create("req")
  // 3. start_item(req)
  // 4. Randomize with inline constraint: 
  //    assert(req.randomize() with {write_enable == 1;})
  // 5. finish_item(req)
  //----------------------------------------------------------------------------
  
  virtual task body();
    axi_seq_item req;
    
    // YOUR CODE HERE
    for (int i = 0; i < num_trans; i++) begin
      req = axi_seq_item::type_id::create("req");
      start_item(req);
      assert(req.randomize() with {write_enable == 1;}) 
      else `uvm_error(get_type_name(), "Randomization failed")
      finish_item(req);
      `uvm_info(get_type_name(), $sformatf("Generated Write Transaction %0d: Addr=0x%0h, Data=0x%0h, Burst Length=%0d", 
                i, req.addr, req.data, req.burst_length), UVM_MEDIUM)
    
    end
    
    
    
  endtask
  
  
  //----------------------------------------------------------------------------
  // Post-body: Runs after main sequence logic
  //----------------------------------------------------------------------------
  virtual task post_body();
    super.post_body();
    // TODO (Optional): Add cleanup code
    `uvm_info(get_type_name(), "Write sequence completed", UVM_MEDIUM)
  endtask
  
endclass

//==============================================================================
// QUESTIONS FOR LEARNING:
//==============================================================================
// Q1: Why do we use type_id::create() instead of new()?
//     Answer:  for uvm factory creation and over riding purpose
//
// Q2: What happens if randomize() fails?
//     Answer: default values will be passed basically don't cares will be passed , so avoid this problem we use assert to check for randomization success 

//
// Q3: Can you call finish_item() without start_item()?
//     Answer: if we call this finsih_item the the created item will be passed without any values , and we don't know whether the sequencer is ready or not 
//
// Q4: How would you force specific address in randomization?
//     Hint: req.randomize() with {addr == 32'h1000;}
//     Your code why randomizing we inster constraints {inside {[range]}
// fix some address bases == 2'b00;
// or set some signals high by directly giving values after randomization }
//so in this way we control the randomization 
//==============================================================================
