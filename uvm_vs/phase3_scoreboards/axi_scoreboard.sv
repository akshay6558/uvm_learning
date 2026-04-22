`ifndef AXI_SCOREBOARD_SV
`define AXI_SCOREBOARD_SV

// We need a custom macro for multi-imp scoreboards
// This defines the types for the master and slave exports
`uvm_analysis_imp_decl(_master)
`uvm_analysis_imp_decl(_slave)

class axi_scoreboard extends uvm_scoreboard;

  // Register with Factory
  `uvm_component_utils(axi_scoreboard)

  // TODO 1: Declare two analysis IMPs for the scoreboard to receive data
  // - One from the master monitor: uvm_analysis_imp_master
  // - One from the slave monitor: uvm_analysis_imp_slave
  // Parameterize them with axi_seq_item and axi_scoreboard



  // TODO 2: Declare two analysis FIFOs to store incoming transactions
  // - master_fifo: uvm_tlm_analysis_fifo parameterized with axi_seq_item
  // - slave_fifo:  uvm_tlm_analysis_fifo parameterized with axi_seq_item



  // Constructor
  function new(string name = "axi_scoreboard", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  // Build Phase
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 3: Instantiate the two IMPs and the two FIFOs using new()
    // Remember to pass the scoreboard 'this' to the imp constructors




  endfunction

  // TODO 4: Implement the write_master function
  // Signature: virtual function void write_master(axi_seq_item req);
  // It should print a message and put the transaction into the master_fifo
  // using master_fifo.try_put() or analysis_export.write()




  // TODO 5: Implement the write_slave function
  // Signature: virtual function void write_slave(axi_seq_item req);
  // It should print a message and put the transaction into the slave_fifo




  // Run Phase
  virtual task run_phase(uvm_phase phase);
    axi_seq_item m_item, s_item;

    super.run_phase(phase);

    forever begin
      // TODO 6: Extract items from both FIFOs and compare them
      // 1. Get from master_fifo using master_fifo.get(m_item)
      // 2. Get from slave_fifo using slave_fifo.get(s_item)
      // 3. Compare their data fields (wdata or rdata depending on operation)
      // 4. Print UVM_INFO for pass, UVM_ERROR for fail





    end
  endtask

endclass

`endif
