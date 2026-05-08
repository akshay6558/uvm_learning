//==============================================================================
// File: axi_scoreboard_SOLUTIONS.sv
// Description: SOLUTION - AXI Scoreboard
//==============================================================================

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  //----------------------------------------------------------------------------
  // TODO 3: Declare Analysis Exports and FIFOs
  //----------------------------------------------------------------------------
  uvm_analysis_export#(axi_seq_item)   master_export;
  uvm_analysis_export#(axi_seq_item)   slave_export;

  uvm_tlm_analysis_fifo#(axi_seq_item) master_fifo;
  uvm_tlm_analysis_fifo#(axi_seq_item) slave_fifo;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    //--------------------------------------------------------------------------
    // TODO 3.1: Instantiate Exports and FIFOs
    //--------------------------------------------------------------------------
    master_export = new("master_export", this);
    slave_export  = new("slave_export", this);

    master_fifo   = new("master_fifo", this);
    slave_fifo    = new("slave_fifo", this);

  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    //--------------------------------------------------------------------------
    // TODO 3.2: Connect Exports to FIFO analysis_exports
    //--------------------------------------------------------------------------
    master_export.connect(master_fifo.analysis_export);
    slave_export.connect(slave_fifo.analysis_export);

  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item expected_req;
    axi_seq_item actual_rsp;

    forever begin
      //------------------------------------------------------------------------
      // TODO 4: Get items from FIFOs and compare
      //------------------------------------------------------------------------
      master_fifo.get(expected_req);
      slave_fifo.get(actual_rsp);

      // Compare logic
      if (expected_req.addr == actual_rsp.addr) begin
        `uvm_info(get_type_name(), "MATCH: Address matched!", UVM_LOW)
      end else begin
        `uvm_error(get_type_name(), $sformatf("MISMATCH: Expected Addr: %0h, Actual Addr: %0h", expected_req.addr, actual_rsp.addr))
      end
    end
  endtask
endclass
