`ifndef AXI_SCOREBOARD_SV
`define AXI_SCOREBOARD_SV

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 1: Declare two `uvm_tlm_analysis_fifo`s or analysis exports
  // One for the master agent (stimulus/expected)
  // One for the slave agent (response/actual)
  // Hint: They should be parameterized with `axi_seq_item`

  // Associative array to act as reference memory
  bit [31:0] ref_mem [int];

  function new(string name="axi_scoreboard", uvm_component parent=null);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 2: Instantiate your TLM FIFOs or exports here

  endfunction

  virtual task run_phase(uvm_phase phase);
    axi_seq_item master_item, slave_item;

    forever begin
      // TODO 3: Get items from your TLM FIFOs
      // You can use `get` or wait for analysis exports to trigger

      // TODO 4: Implement comparison logic
      // - If it's a WRITE (write_enable == 1):
      //     Store the `wdata` into `ref_mem` at `addr`
      // - If it's a READ (write_enable == 0):
      //     Check if the `rdata` from the slave matches what's in `ref_mem`
      //     If it doesn't match, or if the address wasn't written to first,
      //     report a UVM_ERROR. Otherwise, report UVM_INFO for success.

    end
  endtask

endclass

`endif
