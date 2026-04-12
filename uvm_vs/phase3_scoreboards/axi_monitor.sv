class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  // TODO 1: Declare the virtual interface (axi_if)
  // Your code here

  // TODO 2: Declare the analysis port (type: axi_seq_item)
  // Name it 'ap'
  // Your code here

  function new(string name, uvm_component parent);
    super.new(name, parent);
    // TODO 3: Instantiate the analysis port
    // Your code here
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 4: Get the virtual interface from the configuration database
    // Throw a fatal error if it's not found
    // Your code here
  endfunction

  virtual task run_phase(uvm_phase phase);
    axi_seq_item tr;

    forever begin
      // TODO 5: Wait for a positive clock edge
      // Your code here

      // TODO 6: Check for a valid handshake (both valid AND ready are high)
      // Your code here

        // Inside the condition block:
        // TODO 7: Create a new transaction object (tr)
        // Your code here

        // TODO 8: Sample the address and data from the virtual interface
        // Assign them to the transaction object
        // Your code here

        // TODO 9: Broadcast the transaction via the analysis port
        // Your code here

      // Close the if statement
    end
  endtask
endclass
