//==============================================================================
// File: multi_agent_test.sv
// Description: Test using Virtual Sequence with Multiple Agents
// Author: [Your Name]
// Date: January 16, 2026
//==============================================================================

class multi_agent_test extends uvm_test;
  `uvm_component_utils(multi_agent_test)
  
  //----------------------------------------------------------------------------
  // Environment
  //----------------------------------------------------------------------------
  multi_agent_env env;
  
  
  //----------------------------------------------------------------------------
  // Constructor
  //----------------------------------------------------------------------------
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction
  
  
  //----------------------------------------------------------------------------
  // Build Phase
  //----------------------------------------------------------------------------
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    env = multi_agent_env::type_id::create("env", this);
  endfunction
  
  
  //----------------------------------------------------------------------------
  // Run Phase: Start Virtual Sequence
  //----------------------------------------------------------------------------
  virtual task run_phase(uvm_phase phase);
    axi_virtual_seq vseq;
    
    phase.raise_objection(this);
    
    `uvm_info(get_type_name(), 
              "\n\n" +
              "╔═══════════════════════════════════════════════════════════╗\n" +
              "║  Multi-Agent Test with Virtual Sequence                  ║\n" +
              "║  Master: 1 AXI Master Agent                               ║\n" +
              "║  Slaves: 2 AXI Slave Agents                               ║\n" +
              "╚═══════════════════════════════════════════════════════════╝\n", 
              UVM_LOW)
    
    #100ns;  // Initialization delay
    
    //--------------------------------------------------------------------------
    // Create and configure virtual sequence
    //--------------------------------------------------------------------------
    vseq = axi_virtual_seq::type_id::create("vseq");
    
    //--------------------------------------------------------------------------
    // CRITICAL: Pass sequencer handles to virtual sequence!
    //--------------------------------------------------------------------------
    vseq.master_seqr = env.master_agent.sequencer;
    vseq.slave1_seqr = env.slave1_agent.sequencer;
    vseq.slave2_seqr = env.slave2_agent.sequencer;
    
    //--------------------------------------------------------------------------
    // Start virtual sequence (NOTE: Virtual sequences don't need a sequencer!)
    //--------------------------------------------------------------------------
    vseq.start(null);  // ← null because virtual seq doesn't run on sequencer!
    
    #1000ns;  // Let simulation run
    
    `uvm_info(get_type_name(), 
              "\n╔═══════════════════════════════════════════════════════════╗\n" +
              "║  Test Completed Successfully!                             ║\n" +
              "╚═══════════════════════════════════════════════════════════╝\n", 
              UVM_LOW)
    
    phase.drop_objection(this);
  endtask
  
endclass

//==============================================================================
// KEY LEARNING POINTS
//==============================================================================
//
// 1. Virtual Sequence Creation:
//    vseq = axi_virtual_seq::type_id::create("vseq");
//
// 2. Pass Sequencer Handles (CRITICAL!):
//    vseq.master_seqr = env.master_agent.sequencer;
//    vseq.slave1_seqr = env.slave1_agent.sequencer;
//
// 3. Start Virtual Sequence with null:
//    vseq.start(null);  ← Because it doesn't run ON a sequencer
//
// 4. Virtual sequence STARTS other sequences:
//    master_seq.start(master_seqr);  ← Inside virtual sequence
//    slave_seq.start(slave_seqr);    ← Inside virtual sequence
//
//==============================================================================
