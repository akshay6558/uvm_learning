// We need this macro to define a custom suffix for the write function
`uvm_analysis_imp_decl(_monitor_data)

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 5: Declare the analysis imp port parameterized with axi_seq_item and axi_scoreboard
  // Name it 'mon_export' and use the _monitor_data suffix type



  // A simple associative array to act as our memory/golden model
  bit [31:0] mem [int];

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // Instantiate the export
    // mon_export = ...


  endfunction

  // TODO 6: Implement the write function
  // The function name must be 'write_monitor_data' to match the imp declaration
  // virtual function void write_... (axi_seq_item tx);


    // Inside the write function:

    // TODO 7: Update the golden model for writes
    // If tx is a write (tx.write_enable == 1), store tx.data into mem[tx.addr]



    // TODO 8: Check the data for reads
    // If tx is a read (tx.write_enable == 0):
    //   Check if mem exists for that address (mem.exists(tx.addr))
    //   If it does, compare tx.data against mem[tx.addr]
    //     If they don't match, throw a `uvm_error
    //   If it doesn't exist, you might optionally throw a warning or error for uninitialized read





  // endfunction

endclass
