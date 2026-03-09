//==============================================================================
// File: axi_virtual_seq.sv
// Description: Virtual Sequence - Coordinates multiple sequencers
// Author: [Your Name]
// Date: January 16, 2026
//==============================================================================
//
// KEY CONCEPT: Virtual Sequences
//
// Regular Sequence:                 Virtual Sequence:
// - Runs on ONE sequencer           - Controls MULTIPLE sequencers
// - Generates transactions          - Starts other sequences
// - Uses start_item/finish_item     - Uses seq.start(sequencer)
//
// USE CASE: Coordinate master + multiple slaves in SoC
//
//==============================================================================

class axi_virtual_seq extends uvm_sequence;
  `uvm_object_utils(axi_virtual_seq)
  
  //----------------------------------------------------------------------------
  // TODO 6: Declare sequencer handles
  //
  // CRITICAL: Virtual sequence needs handles to ALL sequencers it controls!
  //
  // HINTS:
  // - Master sequencer handle (for master sequences)
  // - Slave1 sequencer handle (for slave1 responses)
  // - Slave2 sequencer handle (for slave2 responses)
  //----------------------------------------------------------------------------
  
  // YOUR CODE HERE
  axi_sequencer       master_seqr;
  axi_slave_sequencer slave1_seqr;
  axi_slave_sequencer slave2_seqr;
  
  
  //----------------------------------------------------------------------------
  // Constructor
  //----------------------------------------------------------------------------
  function new(string name = "axi_virtual_seq");
    super.new(name);
  endfunction
  
  
  //----------------------------------------------------------------------------
  // TODO 7: Implement virtual sequence body
  //
  // GOAL: Coordinate master and slave sequences
  //
  // PATTERN 1: Sequential execution
  //   - Start slave sequences first (they run forever)
  //   - Then start master sequences
  //
  // PATTERN 2: Parallel execution
  //   - fork all sequences
  //   - Master sequences finish, slaves keep running
  //
  // HINTS:
  // - Use fork/join_none for reactive sequences (slaves)
  // - Use fork/join for synchronized sequences
  // - Slave sequences run forever, master sequences terminate
  //----------------------------------------------------------------------------
  
  virtual task body();
    axi_write_seq            master_wr_seq;
    axi_read_seq             master_rd_seq;
    axi_slave_response_seq   slave1_seq;
    axi_slave_response_seq   slave2_seq;
    
    `uvm_info(get_type_name(), 
              "\n╔═══════════════════════════════════════════════════════╗\n" +
              "║  Virtual Sequence: Multi-Agent Coordination          ║\n" +
              "╚═══════════════════════════════════════════════════════╝", 
              UVM_LOW)
    
    //--------------------------------------------------------------------------
    // STEP 1: Check sequencer handles are set
    //--------------------------------------------------------------------------
    if (master_seqr == null || slave1_seqr == null || slave2_seqr == null) begin
      `uvm_fatal(get_type_name(), "Sequencer handles not set!")
    end
    
    //--------------------------------------------------------------------------
    // STEP 2: Start slave sequences (reactive - run forever)
    //--------------------------------------------------------------------------
    `uvm_info(get_type_name(), "Starting slave response sequences...", UVM_MEDIUM)
    
    // YOUR CODE HERE
    // Hints:
    // 1. Create slave sequences
    // 2. Start them with fork/join_none (they run in background)
    
    fork
      begin
        slave1_seq = axi_slave_response_seq::type_id::create("slave1_seq");
        slave1_seq.start(slave1_seqr);
      end
      begin
        slave2_seq = axi_slave_response_seq::type_id::create("slave2_seq");
        slave2_seq.start(slave2_seqr);
      end
    join_none
    
    // Give slaves time to start
    #100ns;
    
    //--------------------------------------------------------------------------
    // STEP 3: Start master sequences (proactive - terminate after N trans)
    //--------------------------------------------------------------------------
    `uvm_info(get_type_name(), "Starting master sequences...", UVM_MEDIUM)
    
    // YOUR CODE HERE
    // Hints:
    // 1. Create master sequences
    // 2. Configure them (num_trans, etc.)
    // 3. Start them sequentially or in parallel
    
    // Example: Sequential execution
    master_wr_seq = axi_write_seq::type_id::create("master_wr_seq");
    master_wr_seq.num_trans = 10;
    master_wr_seq.start(master_seqr);
    
    master_rd_seq = axi_read_seq::type_id::create("master_rd_seq");
    master_rd_seq.num_reads = 5;
    master_rd_seq.start(master_seqr);
    
    // Or parallel execution:
    // fork
    //   master_wr_seq.start(master_seqr);
    //   master_rd_seq.start(master_seqr);
    // join
    
    //--------------------------------------------------------------------------
    // STEP 4: Done (slaves continue running until test ends)
    //--------------------------------------------------------------------------
    `uvm_info(get_type_name(), 
              "Master sequences completed. Slaves still responding.", 
              UVM_LOW)
    
  endtask
  
endclass

//==============================================================================
// ADVANCED: Synchronized Virtual Sequence
//==============================================================================

class axi_sync_virtual_seq extends uvm_sequence;
  `uvm_object_utils(axi_sync_virtual_seq)
  
  // Sequencer handles
  axi_sequencer       master_seqr;
  axi_slave_sequencer slave1_seqr;
  axi_slave_sequencer slave2_seqr;
  
  function new(string name = "axi_sync_virtual_seq");
    super.new(name);
  endfunction
  
  //----------------------------------------------------------------------------
  // TODO 8 (CHALLENGE): Implement synchronized scenario
  //
  // SCENARIO: Write-Read-Verify across multiple slaves
  // 1. Master writes to Slave1
  // 2. Master writes to Slave2
  // 3. Master reads from Slave1 (verify data)
  // 4. Master reads from Slave2 (verify data)
  //
  // REQUIREMENT: Precise coordination between sequences
  //----------------------------------------------------------------------------
  
  virtual task body();
    // YOUR CODE HERE (Challenge!)
    //lets start the slave sequences in background
    fork 
      begin
        slave1_seq=axi_slave_response_seq::type_id::create("slave1_seq");
        slave1_seq.start(slave1_seqr);   
      end
      begin 
        slave2_seq=axi_slave_response_seq::type_id::create("slave2_seq");
        slave2_seq.start(slave2_seqr);   
      end
    join_none

    #200ns;
    fork begin
    master_seq=axi_squencer::type_id::create("master_Seq");
    assert(master_seq.randomize() with {
      addr inside {slave1_addr_range;};
      write_enable ==1; 
    }) 
    master_seq.start(master_seqr);
    end
    begin
 master_seq=axi_squencer::type_id::create("master_Seq");
    assert(master_seq.randomize() with {
      addr inside {slave2_addr_range;};
      write_enable ==1; 
    }) 
    master_seq.start(master_seqr);
    end
  join
    // if we have master is okay to run the master sequence in parallel to write on both slave at item , i think
  //this won't work , may be master should write on slave 1 or next on slave 2 
  // becuase master will have 1 write channel only 
    
  endtask
  
endclass

//==============================================================================
// QUESTIONS FOR LEARNING:
//==============================================================================
// Q1: Why are sequencer handles needed in virtual sequence?
//     Answer: becuase we need to mention the sequence to which sequencer it has to start on and basically sequnece will have their m_sequencer which are generic sequencer , 
//in conncect phase be baically say which sequence need to conncct to which sequencer in test , but when using the virtual
//sequence it is need to mention the seqeunce which sequencer it need to run on 
//
// Q2: Why use fork/join_none for slave sequences?
//     Answer: beacuse it will start the slave sequence in backround and runs forever , unit it dedtct master transaction and reacts on that 

//
// Q3: How does test pass sequencer handles to virtual sequence?
//     Answer: as mentioned previously the the test start the virtual_sequencer and 
//vir_Seq.start(null); , so biscally the test is starting thevirtual sequence , which has the all sequence and sequencers handle , so
//takes care of the connection and looks which sequence should run on which sequencer 
//
// Q4: Can virtual sequence itself generate transactions?
//     Answer: no , becuase virtual sequence is only to coordinate multiple sequencers and sequences , so it start the other sequences on the respective sequencers
//
// Q5: What's the difference between virtual sequence and regular sequence?
//     Regular:  ________virtual seqeunce is to conrtol the generic sequence and provide the connect to sequence and sequencer _______
//     Virtual:  _______________
//
//==============================================================================

//==============================================================================
// VIRTUAL SEQUENCE PATTERNS
//==============================================================================
//
// PATTERN 1: Fire and Forget
// ═══════════════════════════
// fork
//   seq1.start(seqr1);
//   seq2.start(seqr2);
// join_none
// // Both run in background
//
//
// PATTERN 2: Sequential Execution
// ════════════════════════════════
// seq1.start(seqr1);  // Wait for seq1 to finish
// seq2.start(seqr2);  // Then start seq2
//
//
// PATTERN 3: Parallel with Join
// ══════════════════════════════
// fork
//   seq1.start(seqr1);
//   seq2.start(seqr2);
// join
// // Wait for BOTH to finish
//
//
// PATTERN 4: Mixed (Reactive + Proactive)
// ════════════════════════════════════════
// fork
//   reactive_seq.start(slave_seqr);  // Runs forever
// join_none
//
// proactive_seq.start(master_seqr);  // Runs N times, then done
//
//==============================================================================
