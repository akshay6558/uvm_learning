//==============================================================================
// File: axi_scoreboard_SOLUTION.sv
// Description: AXI Scoreboard Solution - Complete implementation
// Author: [Your Name]
// Phase: 3 (Scoreboards and Monitors)
//==============================================================================

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  //----------------------------------------------------------------------------
  // SOLUTION 1: Declare TLM Analysis FIFOs
  //----------------------------------------------------------------------------
  uvm_tlm_analysis_fifo #(axi_seq_item) master_fifo;
  uvm_tlm_analysis_fifo #(axi_seq_item) slave_fifo;

  //----------------------------------------------------------------------------
  // SOLUTION 2: Declare the Reference Model
  //----------------------------------------------------------------------------
  bit [31:0] ref_mem [int];

  function new(string name = "axi_scoreboard", uvm_component parent);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    //----------------------------------------------------------------------------
    // SOLUTION 3: Create the FIFOs
    //----------------------------------------------------------------------------
    master_fifo = new("master_fifo", this);
    slave_fifo  = new("slave_fifo", this);
  endfunction

  virtual task run_phase(uvm_phase phase);
    axi_seq_item expected_tr;
    axi_seq_item actual_tr;

    fork
      // Process 1: Handle Expected Data (Master Writes)
      forever begin
        //----------------------------------------------------------------------------
        // SOLUTION 4: Get transaction from the master FIFO
        //----------------------------------------------------------------------------
        master_fifo.get(expected_tr);

        if (expected_tr.write_enable) begin
          ref_mem[expected_tr.addr] = expected_tr.data;
          `uvm_info(get_type_name(), $sformatf("Stored Expected: Addr=0x%0h, Data=0x%0h", expected_tr.addr, expected_tr.data), UVM_HIGH)
        end
      end

      // Process 2: Handle Actual Data (Slave Reads) and Compare
      forever begin
        //----------------------------------------------------------------------------
        // SOLUTION 5: Get transaction from the slave FIFO
        //----------------------------------------------------------------------------
        slave_fifo.get(actual_tr);

        if (!actual_tr.write_enable) begin
          if (ref_mem.exists(actual_tr.addr)) begin
            //----------------------------------------------------------------------------
            // SOLUTION 6: Compare expected vs actual data
            //----------------------------------------------------------------------------
            if (ref_mem[actual_tr.addr] == actual_tr.data) begin
              `uvm_info(get_type_name(), $sformatf("MATCH! Addr: 0x%0h, Data: 0x%0h", actual_tr.addr, actual_tr.data), UVM_LOW)
            end else begin
              `uvm_error(get_type_name(), $sformatf("MISMATCH! Addr: 0x%0h. Expected: 0x%0h, Actual: 0x%0h", actual_tr.addr, ref_mem[actual_tr.addr], actual_tr.data))
            end
          end else begin
             `uvm_warning(get_type_name(), $sformatf("Read from uninitialized address 0x%0h. Returned data: 0x%0h", actual_tr.addr, actual_tr.data))
          end
        end
      end
    join
  endtask
endclass
