class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  // SOLUTION 1: Declare an analysis port
  uvm_analysis_port#(axi_seq_item) ap;

  // SOLUTION 2: Declare a virtual interface handle
  virtual axi_if vif;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // SOLUTION 3: Construct the analysis port
    ap = new("ap", this);

    // SOLUTION 4: Get the virtual interface from uvm_config_db
    if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NOVIF", "Virtual interface not found in uvm_config_db")
    end
  endfunction

  virtual task run_phase(uvm_phase phase);
    axi_seq_item txn;

    forever begin
      // Wait for a valid transaction on the bus
      // @(posedge vif.valid);

      // SOLUTION 5: Create a new transaction object using the factory
      txn = axi_seq_item::type_id::create("txn");

      // SOLUTION 6: Sample data from the virtual interface into the transaction
      // txn.addr = vif.addr;
      // txn.data = vif.data;

      `uvm_info(get_type_name(), "Monitored a transaction", UVM_HIGH)

      // SOLUTION 7: Broadcast the transaction through the analysis port
      ap.write(txn);

      #10ns; // Dummy delay
    end
  endtask

endclass
