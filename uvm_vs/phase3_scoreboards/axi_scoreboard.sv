`uvm_analysis_imp_decl(_mon)

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 1: Declare the analysis implementation port
  // It receives axi_seq_item and connects to this scoreboard class
  // Name it 'mon_export' and use the _mon suffix


  // TODO 2: Declare an associative array to act as our reference memory
  // It should map a 32-bit address to a 32-bit data value
  // Name it 'expected_mem'


  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 3: Instantiate the analysis export

  endfunction

  // TODO 4: Implement the write_mon function
  // This function is called by the analysis port whenever a transaction is received
  virtual function void write_mon(axi_seq_item item);

    // Check if it's a write transaction
    if (item.write_enable) begin
      // TODO 5: Update the reference memory
      // Store the written data at the given address in expected_mem
      // Optional: Add a uvm_info message

    end
    else begin
      // It's a read transaction

      // TODO 6: Check if the address has been written to before
      // Use the .exists() method on the associative array
      if (1 /* REPLACE WITH EXISTS CHECK */) begin

        // TODO 7: Compare actual read data vs expected data
        // If it matches, print a UVM_INFO message (UVM_HIGH)
        // If it mismatches, print a UVM_ERROR message showing addr, expected, and actual

      end
      else begin
        // TODO 8: Handle uninitialized reads
        // If reading from an uninitialized address, print a UVM_WARNING

      end
    end
  endfunction

endclass
