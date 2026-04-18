class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // ------------------------------------------------------------------------
  // TLM Analysis Exports (Receivers)
  // ------------------------------------------------------------------------
  // TODO 1: Declare the analysis exports to receive transactions from monitors.
  // Hint: We need one from the master monitor and one from the slave monitor.
  // Use: uvm_analysis_imp_decl macros if you need multiple write() functions,
  // or use uvm_tlm_analysis_fifo if you prefer. For simplicity, let's use FIFOs.

  // uvm_tlm_analysis_fifo #(axi_seq_item) master_fifo;
  // uvm_tlm_analysis_fifo #(axi_slave_seq_item) slave_fifo;


  // ------------------------------------------------------------------------
  // Reference Model Memory
  // ------------------------------------------------------------------------
  // TODO 2: Declare an associative array to act as our reference memory.
  // It should map a 32-bit address to 32-bit data.


  // ------------------------------------------------------------------------
  // Constructor
  // ------------------------------------------------------------------------
  function new(string name = "axi_scoreboard", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  // ------------------------------------------------------------------------
  // Build Phase
  // ------------------------------------------------------------------------
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 3: Instantiate the TLM FIFOs


  endfunction

  // ------------------------------------------------------------------------
  // Run Phase
  // ------------------------------------------------------------------------
  virtual task run_phase(uvm_phase phase);
    // Run comparison threads continuously
    fork
      process_master_traffic();
      process_slave_traffic();
    join
  endtask

  // ------------------------------------------------------------------------
  // Process Master Traffic (Update Reference Model)
  // ------------------------------------------------------------------------
  virtual task process_master_traffic();
    axi_seq_item master_item;
    forever begin
      // TODO 4: Get item from master_fifo


      // If it's a write transaction, update our reference model memory
      // TODO 5: Check if it's a write, and update the associative array


    end
  endtask

  // ------------------------------------------------------------------------
  // Process Slave Traffic (Compare Data)
  // ------------------------------------------------------------------------
  virtual task process_slave_traffic();
    axi_slave_seq_item slave_item;
    forever begin
      // TODO 6: Get item from slave_fifo


      // If it's a read response from the slave, verify the data matches our model
      // Note: The slave item needs an address to check the memory.
      // How does the scoreboard know the address of a read response?
      // For this simplified example, assume the slave item carries the address.
      // TODO 7: Compare slave_item.rdata against our reference memory at slave_item.addr
      // Use `uvm_error if there is a mismatch, and `uvm_info if it matches!


    end
  endtask

endclass
