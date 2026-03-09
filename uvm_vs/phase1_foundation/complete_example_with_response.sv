//==============================================================================
// Complete UVM Testbench Example with get_response() Flow
// File: complete_example_with_response.sv
// 
// This file contains ALL UVM components in one place for learning:
// - Sequence Item (transaction)
// - Sequencer
// - Driver (WITH response handling)
// - Monitor (simplified)
// - Agent
// - Environment
// - Sequence (with get_response examples)
// - Test
// - Top module
//
// Purpose: Demonstrate the complete flow of get_response() mechanism
//==============================================================================

`include "uvm_macros.svh"
import uvm_pkg::*;

//==============================================================================
// 1. SEQUENCE ITEM - Transaction Object
//==============================================================================
class axi_seq_item extends uvm_sequence_item;
  
  // Randomizable fields (inputs to DUT)
  rand bit [31:0] addr;
  rand bit [31:0] data;
  rand bit        write_enable;  // 1=write, 0=read
  rand bit [3:0]  burst_length;
  
  // Response fields (outputs from DUT) - NOT randomized
  bit [1:0]  bresp;   // Write response: 00=OKAY, 10=SLVERR, 11=DECERR
  bit [31:0] rdata;   // Read data
  bit [1:0]  rresp;   // Read response
  
  // Constraints
  constraint valid_addr_c {
    addr inside {[32'h0000_0000:32'h0000_FFFF]};
  }
  
  constraint valid_burst_c {
    burst_length inside {[1:16]};
  }
  
  constraint addr_alignment_c {
    addr[1:0] == 2'b00;  // 4-byte aligned
  }
  
  // UVM automation
  `uvm_object_utils_begin(axi_seq_item)
    `uvm_field_int(addr, UVM_ALL_ON)
    `uvm_field_int(data, UVM_ALL_ON)
    `uvm_field_int(write_enable, UVM_ALL_ON)
    `uvm_field_int(burst_length, UVM_ALL_ON)
    `uvm_field_int(bresp, UVM_ALL_ON)
    `uvm_field_int(rdata, UVM_ALL_ON)
    `uvm_field_int(rresp, UVM_ALL_ON)
  `uvm_object_utils_end
  
  function new(string name = "axi_seq_item");
    super.new(name);
  endfunction
  
endclass

//==============================================================================
// 2. SEQUENCER - Routes sequences to driver
//==============================================================================
class axi_sequencer extends uvm_sequencer#(axi_seq_item);
  `uvm_component_utils(axi_sequencer)
  
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction
  
endclass

//==============================================================================
// 3. DRIVER - Drives transactions to DUT and SENDS RESPONSES
//==============================================================================
class axi_driver extends uvm_driver#(axi_seq_item);
  `uvm_component_utils(axi_driver)
  
  // Virtual interface (not shown here, but would connect to DUT)
  // virtual axi_if vif;
  
  // Simulated memory for read/write operations
  bit [31:0] memory [bit[31:0]];
  
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction
  
  //----------------------------------------------------------------------------
  // Main driver loop - THIS IS WHERE THE MAGIC HAPPENS!
  //----------------------------------------------------------------------------
  virtual task run_phase(uvm_phase phase);
    axi_seq_item req, rsp;
    
    forever begin
      //------------------------------------------------------------------------
      // STEP 1: Get transaction from sequencer
      //         This BLOCKS until sequence calls finish_item()
      //------------------------------------------------------------------------
      seq_item_port.get_next_item(req);
      
      `uvm_info(get_type_name(), 
                $sformatf("Driver received: %s addr=0x%0h data=0x%0h", 
                          req.write_enable ? "WRITE" : "READ",
                          req.addr, req.data), 
                UVM_MEDIUM)
      
      //------------------------------------------------------------------------
      // STEP 2: Drive transaction to DUT
      //------------------------------------------------------------------------
      if (req.write_enable == 1) begin
        drive_write(req);
      end else begin
        drive_read(req);
      end
      
      //------------------------------------------------------------------------
      // STEP 3: Create RESPONSE transaction
      //         This is what get_response() will receive!
      //------------------------------------------------------------------------
      rsp = axi_seq_item::type_id::create("rsp");
      rsp.set_id_info(req);  // Link response to request (important!)
      
      if (req.write_enable == 1) begin
        // Populate write response
        rsp.bresp = 2'b00;  // OKAY (simulate successful write)
        `uvm_info(get_type_name(), 
                  $sformatf("Sending WRITE response: bresp=%s", 
                            get_bresp_name(rsp.bresp)), 
                  UVM_MEDIUM)
      end else begin
        // Populate read response
        rsp.rdata = memory[req.addr];  // Read from simulated memory
        rsp.rresp = 2'b00;  // OKAY
        `uvm_info(get_type_name(), 
                  $sformatf("Sending READ response: rdata=0x%0h rresp=%s", 
                            rsp.rdata, get_rresp_name(rsp.rresp)), 
                  UVM_MEDIUM)
      end
      
      //------------------------------------------------------------------------
      // STEP 4: Send response back to sequence
      //         Sequence's get_response() will receive this!
      //------------------------------------------------------------------------
      seq_item_port.item_done(rsp);  // ← KEY: This sends response!
      
      `uvm_info(get_type_name(), 
                "Transaction complete, waiting for next...", 
                UVM_HIGH)
    end
  endtask
  
  //----------------------------------------------------------------------------
  // Drive write transaction to simulated memory
  //----------------------------------------------------------------------------
  task drive_write(axi_seq_item req);
    // Simulate driving to DUT
    #10ns;  // Simulate bus delay
    
    // Write to simulated memory
    memory[req.addr] = req.data;
    
    `uvm_info(get_type_name(), 
              $sformatf("Wrote 0x%0h to memory[0x%0h]", req.data, req.addr), 
              UVM_HIGH)
  endtask
  
  //----------------------------------------------------------------------------
  // Drive read transaction from simulated memory
  //----------------------------------------------------------------------------
  task drive_read(axi_seq_item req);
    // Simulate driving to DUT
    #10ns;  // Simulate bus delay
    
    // Read from simulated memory (returns 0 if not written)
    if (memory.exists(req.addr)) begin
      `uvm_info(get_type_name(), 
                $sformatf("Read 0x%0h from memory[0x%0h]", 
                          memory[req.addr], req.addr), 
                UVM_HIGH)
    end else begin
      `uvm_info(get_type_name(), 
                $sformatf("Read from uninitialized memory[0x%0h] - returning 0", 
                          req.addr), 
                UVM_HIGH)
    end
  endtask
  
  //----------------------------------------------------------------------------
  // Helper functions for response names
  //----------------------------------------------------------------------------
  function string get_bresp_name(bit [1:0] bresp);
    case(bresp)
      2'b00: return "OKAY";
      2'b01: return "EXOKAY";
      2'b10: return "SLVERR";
      2'b11: return "DECERR";
    endcase
  endfunction
  
  function string get_rresp_name(bit [1:0] rresp);
    case(rresp)
      2'b00: return "OKAY";
      2'b01: return "EXOKAY";
      2'b10: return "SLVERR";
      2'b11: return "DECERR";
    endcase
  endfunction
  
endclass

//==============================================================================
// 4. MONITOR - Observes bus transactions (simplified for this example)
//==============================================================================
class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)
  
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction
  
  virtual task run_phase(uvm_phase phase);
    // Simplified - would normally observe DUT signals
    `uvm_info(get_type_name(), "Monitor running...", UVM_LOW)
  endtask
  
endclass

//==============================================================================
// 5. AGENT - Contains sequencer, driver, monitor
//==============================================================================
class axi_agent extends uvm_agent;
  `uvm_component_utils(axi_agent)
  
  axi_sequencer sequencer;
  axi_driver    driver;
  axi_monitor   monitor;
  
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction
  
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    
    sequencer = axi_sequencer::type_id::create("sequencer", this);
    driver    = axi_driver::type_id::create("driver", this);
    monitor   = axi_monitor::type_id::create("monitor", this);
  endfunction
  
  virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    
    // Connect driver to sequencer
    driver.seq_item_port.connect(sequencer.seq_item_export);
  endfunction
  
endclass

//==============================================================================
// 6. ENVIRONMENT - Contains agent(s)
//==============================================================================
class axi_env extends uvm_env;
  `uvm_component_utils(axi_env)
  
  axi_agent agent;
  
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction
  
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    agent = axi_agent::type_id::create("agent", this);
  endfunction
  
endclass

//==============================================================================
// 7. SEQUENCES - Different examples of using get_response()
//==============================================================================

//------------------------------------------------------------------------------
// Example 1: Simple Write WITHOUT get_response()
//------------------------------------------------------------------------------
class simple_write_seq extends uvm_sequence#(axi_seq_item);
  `uvm_object_utils(simple_write_seq)
  
  function new(string name = "simple_write_seq");
    super.new(name);
  endfunction
  
  virtual task body();
    axi_seq_item req;
    
    `uvm_info(get_type_name(), 
              "=== Example 1: Write WITHOUT get_response() ===", 
              UVM_LOW)
    
    repeat(3) begin
      req = axi_seq_item::type_id::create("req");
      start_item(req);
      assert(req.randomize() with {write_enable == 1;})
      finish_item(req);
      
      // NO get_response() - fire and forget!
      `uvm_info(get_type_name(), 
                "Write sent, not checking response", 
                UVM_MEDIUM)
    end
  endtask
endclass

//------------------------------------------------------------------------------
// Example 2: Write WITH get_response() - Check success
//------------------------------------------------------------------------------
class checked_write_seq extends uvm_sequence#(axi_seq_item);
  `uvm_object_utils(checked_write_seq)
  
  function new(string name = "checked_write_seq");
    super.new(name);
  endfunction
  
  virtual task body();
    axi_seq_item req, rsp;
    
    `uvm_info(get_type_name(), 
              "=== Example 2: Write WITH get_response() ===", 
              UVM_LOW)
    
    repeat(3) begin
      req = axi_seq_item::type_id::create("req");
      start_item(req);
      assert(req.randomize() with {write_enable == 1;})
      finish_item(req);
      
      // Get response to check if write succeeded
      get_response(rsp);  // ← BLOCKS until driver sends response!
      
      if (rsp.bresp == 2'b00) begin
        `uvm_info(get_type_name(), 
                  $sformatf("✓ Write SUCCESS: addr=0x%0h", req.addr), 
                  UVM_MEDIUM)
      end else begin
        `uvm_error(get_type_name(), 
                   $sformatf("✗ Write FAILED: addr=0x%0h bresp=%0d", 
                             req.addr, rsp.bresp))
      end
    end
  endtask
endclass

//------------------------------------------------------------------------------
// Example 3: Dependent Read/Write - MUST use get_response()
//------------------------------------------------------------------------------
class dependent_rw_seq extends uvm_sequence#(axi_seq_item);
  `uvm_object_utils(dependent_rw_seq)
  
  function new(string name = "dependent_rw_seq");
    super.new(name);
  endfunction
  
  virtual task body();
    axi_seq_item req, rsp;
    bit [31:0] written_data;
    bit [31:0] test_addr = 32'h0000_1000;
    
    `uvm_info(get_type_name(), 
              "=== Example 3: Dependent Read/Write ===", 
              UVM_LOW)
    
    //--------------------------------------------------------------------------
    // STEP 1: Write to address
    //--------------------------------------------------------------------------
    req = axi_seq_item::type_id::create("write_req");
    start_item(req);
    assert(req.randomize() with {
      write_enable == 1;
      addr == test_addr;
    })
    written_data = req.data;
    finish_item(req);
    
    // Check write succeeded
    get_response(rsp);
    if (rsp.bresp != 2'b00) begin
      `uvm_error(get_type_name(), "Write failed, aborting test")
      return;
    end
    
    `uvm_info(get_type_name(), 
              $sformatf("Wrote 0x%0h to addr 0x%0h", written_data, test_addr), 
              UVM_LOW)
    
    //--------------------------------------------------------------------------
    // STEP 2: Read from same address
    //--------------------------------------------------------------------------
    req = axi_seq_item::type_id::create("read_req");
    start_item(req);
    assert(req.randomize() with {
      write_enable == 0;
      addr == test_addr;
    })
    finish_item(req);
    
    // MUST get_response() for reads to get data!
    get_response(rsp);
    
    `uvm_info(get_type_name(), 
              $sformatf("Read 0x%0h from addr 0x%0h", rsp.rdata, test_addr), 
              UVM_LOW)
    
    //--------------------------------------------------------------------------
    // STEP 3: Compare
    //--------------------------------------------------------------------------
    if (written_data === rsp.rdata) begin
      `uvm_info(get_type_name(), 
                "✓✓✓ READ/WRITE TEST PASSED ✓✓✓", 
                UVM_LOW)
    end else begin
      `uvm_error(get_type_name(), 
                 $sformatf("✗✗✗ MISMATCH: Wrote=0x%0h Read=0x%0h ✗✗✗", 
                           written_data, rsp.rdata))
    end
  endtask
endclass

//------------------------------------------------------------------------------
// Example 4: Pipelined Writes with Parallel Response Collection
//------------------------------------------------------------------------------
class pipelined_write_seq extends uvm_sequence#(axi_seq_item);
  `uvm_object_utils(pipelined_write_seq)
  
  int num_writes = 5;
  
  function new(string name = "pipelined_write_seq");
    super.new(name);
  endfunction
  
  virtual task body();
    axi_seq_item req, rsp;
    int okay_count = 0;
    int error_count = 0;
    
    `uvm_info(get_type_name(), 
              "=== Example 4: Pipelined Writes with Parallel Response ===", 
              UVM_LOW)
    
    //--------------------------------------------------------------------------
    // Fork: Generate and Collect in parallel
    //--------------------------------------------------------------------------
    fork
      //------------------------------------------------------------------------
      // Thread 1: Generate write transactions
      //------------------------------------------------------------------------
      begin
        repeat(num_writes) begin
          req = axi_seq_item::type_id::create("req");
          start_item(req);
          assert(req.randomize() with {write_enable == 1;})
          `uvm_info(get_type_name(), 
                    $sformatf("Issuing write to addr=0x%0h", req.addr), 
                    UVM_MEDIUM)
          finish_item(req);
        end
        `uvm_info(get_type_name(), 
                  $sformatf("All %0d writes issued", num_writes), 
                  UVM_MEDIUM)
      end
      
      //------------------------------------------------------------------------
      // Thread 2: Collect responses
      //------------------------------------------------------------------------
      begin
        repeat(num_writes) begin
          get_response(rsp);
          if (rsp.bresp == 2'b00) begin
            okay_count++;
            `uvm_info(get_type_name(), 
                      $sformatf("Response %0d: SUCCESS", okay_count + error_count), 
                      UVM_MEDIUM)
          end else begin
            error_count++;
            `uvm_error(get_type_name(), 
                       $sformatf("Response %0d: FAILED", okay_count + error_count))
          end
        end
      end
    join
    
    //--------------------------------------------------------------------------
    // Print summary
    //--------------------------------------------------------------------------
    `uvm_info(get_type_name(), 
              $sformatf("\n========================================\n" +
                        "  PIPELINED WRITE SUMMARY\n" +
                        "========================================\n" +
                        "Total:      %0d\n" +
                        "Success:    %0d (%.0f%%)\n" +
                        "Errors:     %0d (%.0f%%)\n" +
                        "========================================", 
                        num_writes, 
                        okay_count, (okay_count * 100.0) / num_writes,
                        error_count, (error_count * 100.0) / num_writes), 
              UVM_LOW)
  endtask
endclass

//==============================================================================
// 8. TEST - Runs the sequences
//==============================================================================
class axi_test extends uvm_test;
  `uvm_component_utils(axi_test)
  
  axi_env env;
  
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction
  
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    env = axi_env::type_id::create("env", this);
  endfunction
  
  virtual task run_phase(uvm_phase phase);
    simple_write_seq      seq1;
    checked_write_seq     seq2;
    dependent_rw_seq      seq3;
    pipelined_write_seq   seq4;
    
    phase.raise_objection(this);
    
    `uvm_info(get_type_name(), 
              "\n\n" +
              "╔═══════════════════════════════════════════════════════════╗\n" +
              "║  Complete UVM Testbench with get_response() Examples     ║\n" +
              "╚═══════════════════════════════════════════════════════════╝\n", 
              UVM_LOW)
    
    #50ns;  // Let system initialize
    
    //--------------------------------------------------------------------------
    // Run Example 1: Simple writes without response checking
    //--------------------------------------------------------------------------
    seq1 = simple_write_seq::type_id::create("seq1");
    seq1.start(env.agent.sequencer);
    #100ns;
    
    //--------------------------------------------------------------------------
    // Run Example 2: Writes with response checking
    //--------------------------------------------------------------------------
    seq2 = checked_write_seq::type_id::create("seq2");
    seq2.start(env.agent.sequencer);
    #100ns;
    
    //--------------------------------------------------------------------------
    // Run Example 3: Dependent read/write
    //--------------------------------------------------------------------------
    seq3 = dependent_rw_seq::type_id::create("seq3");
    seq3.start(env.agent.sequencer);
    #100ns;
    
    //--------------------------------------------------------------------------
    // Run Example 4: Pipelined writes
    //--------------------------------------------------------------------------
    seq4 = pipelined_write_seq::type_id::create("seq4");
    seq4.start(env.agent.sequencer);
    #100ns;
    
    `uvm_info(get_type_name(), 
              "\n" +
              "╔═══════════════════════════════════════════════════════════╗\n" +
              "║  All Examples Completed!                                  ║\n" +
              "╚═══════════════════════════════════════════════════════════╝\n", 
              UVM_LOW)
    
    phase.drop_objection(this);
  endtask
  
endclass

//==============================================================================
// 9. TOP MODULE - Entry point for simulation
//==============================================================================
module top;
  
  initial begin
    // Run the test
    run_test("axi_test");
  end
  
endmodule

//==============================================================================
// FLOW SUMMARY - How get_response() Works:
//==============================================================================
//
// SEQUENCE SIDE:                          DRIVER SIDE:
// ═════════════                           ════════════
//
// 1. start_item(req)         ────────────→ 
//                                          [Driver waits at get_next_item()]
//
// 2. randomize()
//
// 3. finish_item(req)        ────────────→ get_next_item(req) receives it
//    [BLOCKS here]                         
//                                          Drive transaction to DUT
//                                          
//                                          Create response (rsp)
//                                          rsp.bresp = ...
//                                          rsp.rdata = ...
//
// 4. [finish_item unblocks]  ←────────────  item_done(rsp)
//    Can continue or...
//
// 5. get_response(rsp)       ←────────────  [Response sent in item_done(rsp)]
//    [BLOCKS until response]
//    [Receives rsp data]
//
// 6. Use rsp.bresp, rsp.rdata...
//
//==============================================================================
// KEY POINTS:
//==============================================================================
// 1. finish_item() ALWAYS blocks until driver calls item_done()
// 2. item_done() CAN send a response transaction (optional)
// 3. get_response() retrieves that response transaction
// 4. For WRITES: get_response() is optional (unless checking bresp)
// 5. For READS: get_response() is MANDATORY (to get rdata!)
// 6. For PIPELINED: Use fork/join to generate and collect in parallel
//==============================================================================
