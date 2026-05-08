//==============================================================================
// File: axi_scoreboard.sv
// Description: AXI Scoreboard - Compares expected vs actual transactions
// Author: [Your Name]
// Date: January 20, 2026
//==============================================================================

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  //----------------------------------------------------------------------------
  // TODO 3: Declare Analysis Exports and FIFOs
  // Hint: You need an export and a FIFO for the master (requests)
  // and an export and FIFO for the slave (responses).
  //----------------------------------------------------------------------------

  // YOUR CODE HERE



  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 3.1: Instantiate Exports and FIFOs
    // YOUR CODE HERE


  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    // TODO 3.2: Connect Exports to FIFO analysis_exports
    // YOUR CODE HERE


  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item expected_req;
    axi_seq_item actual_rsp;

    forever begin
      //------------------------------------------------------------------------
      // TODO 4: Get items from FIFOs and compare them
      // Hint: Use fifo.get(item) which blocks until an item is available
      //------------------------------------------------------------------------

      // YOUR CODE HERE (Get expected request)


      // YOUR CODE HERE (Get actual response)


      // Compare logic (simplified)
      if (expected_req.addr == actual_rsp.addr) begin
        `uvm_info(get_type_name(), "MATCH: Address matched!", UVM_LOW)
      end else begin
        `uvm_error(get_type_name(), $sformatf("MISMATCH: Expected Addr: %0h, Actual Addr: %0h", expected_req.addr, actual_rsp.addr))
      end
    end
  endtask
endclass
