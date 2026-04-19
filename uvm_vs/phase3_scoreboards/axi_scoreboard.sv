class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 1: Declare the reference memory model (associative array: address -> data)


  // Declare analysis implementation ports for master and slave
  `uvm_analysis_imp_decl(_master)
  `uvm_analysis_imp_decl(_slave)

  uvm_analysis_imp_master #(axi_seq_item, axi_scoreboard) master_export;
  uvm_analysis_imp_slave  #(axi_slave_seq_item, axi_scoreboard)  slave_export;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    master_export = new("master_export", this);
    slave_export  = new("slave_export", this);
  endfunction

  virtual function void write_master(axi_seq_item item);
    // TODO 2: Implement logic for master transactions (writes)
    // If it's a write, store the data in the reference model.
    if (item.write_enable) begin
       // Your code here

    end
  endfunction

  virtual function void write_slave(axi_slave_seq_item item);
    // TODO 3: Implement logic for slave transactions (reads)
    // Compare the read data against the reference model.
    // If the address exists, check if data matches. Log success/error.
    // If the address doesn't exist, log an error for uninitialized read.

    // Your code here


  endfunction

  // Optional: A report phase to summarize
  virtual function void report_phase(uvm_phase phase);
      // TODO 4: Print the final state of the reference memory
      `uvm_info("SCB_REPORT", "Final Memory State:", UVM_LOW)

  endfunction

endclass
