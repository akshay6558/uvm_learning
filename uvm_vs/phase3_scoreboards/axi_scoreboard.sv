// TODO 1: Declare the analysis imp decl macros for _expected and _actual
// Your code here

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 2: Declare the expected and actual analysis exports
  // Your code here

  // TODO 3: Declare an associative array to handle out-of-order transactions
  // Use the AXI ID (int) as the key, and axi_seq_item as the value
  // Your code here

  function new(string name, uvm_component parent);
    super.new(name, parent);
    // TODO 4: Instantiate the analysis exports
    // Your code here
  endfunction

  // TODO 5: Implement the write_expected function
  virtual function void write_expected(axi_seq_item tr);
    // Store the transaction in the associative array using its ID
    // Your code here
  endfunction

  // TODO 6: Implement the write_actual function
  virtual function void write_actual(axi_seq_item tr);
    axi_seq_item exp_tr;

    // Check if the ID exists in our expected associative array
    // If not, throw an error and return
    // Your code here

    // Retrieve the expected transaction
    // Your code here

    // Compare the data (assuming wdata for this example)
    // Throw an error if there is a mismatch
    // Your code here

    // Remove the item from the associative array
    // Your code here
  endfunction
endclass
