class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  // TODO 1: Declare an analysis port for axi_seq_item named 'ap'
  // Hint: uvm_analysis_port#(type) name;

  // TODO 2: Declare a virtual interface handle named 'vif'

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 3: Construct the analysis port
    // Hint: name = new("name", this);

    // TODO 4: Get the virtual interface from uvm_config_db
    // Hint: check return value and use `uvm_fatal if not found

  endfunction

  virtual task run_phase(uvm_phase phase);
    axi_seq_item txn;

    // Assume we have a simplified bus to monitor
    forever begin
      // Wait for a valid transaction on the bus
      // (Simplified: waiting for a posedge on a imaginary 'valid' signal)
      // @(posedge vif.valid);

      // TODO 5: Create a new transaction object using the factory

      // TODO 6: Sample data from the virtual interface into the transaction
      // (Imagine: txn.addr = vif.addr; txn.data = vif.data;)

      // TODO 7: Broadcast the transaction through the analysis port
      // Hint: ap.write(txn);

      // Delay to avoid zero-delay infinite loop in this dummy example
      #10ns;
    end
  endtask

endclass
