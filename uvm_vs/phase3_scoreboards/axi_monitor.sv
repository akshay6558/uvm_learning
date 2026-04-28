`ifndef AXI_MONITOR_SV
`define AXI_MONITOR_SV

class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  // Virtual interface to observe DUT signals
  virtual axi_if vif;

  // TODO 1: Declare an analysis port to broadcast monitored transactions
  // HINT: The port should broadcast objects of type 'axi_seq_item'
  // uvm_analysis_port #(__TYPE__) __PORT_NAME__;



  function new(string name = "axi_monitor", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // Get virtual interface from config DB
    if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal(get_type_name(), "Virtual interface not found in config_db")
    end

    // TODO 2: Instantiate the analysis port using new()
    // __PORT_NAME__ = new("__PORT_NAME__", this);


  endfunction

  virtual task run_phase(uvm_phase phase);
    `uvm_info(get_type_name(), "Starting AXI Monitor Run Phase", UVM_LOW)

    forever begin
      axi_seq_item txn;

      // Wait for reset to be de-asserted
      wait(vif.aresetn == 1'b1);

      // TODO 3: Sample the signals
      // Implement logic to monitor a Write transaction on the AXI bus.
      // Wait for a valid handshake on the address channel (awvalid && awready)
      // Then wait for a valid handshake on the data channel (wvalid && wready)
      // Capture the sampled data into a new 'txn' object.
      //
      // txn = axi_seq_item::type_id::create("txn");
      // @(posedge vif.clk);
      // // ... wait for address phase ...
      // txn.addr = vif.awaddr;
      // // ... wait for data phase ...
      // txn.wdata = vif.wdata;
      // txn.write_enable = 1;




      // TODO 4: Broadcast the transaction
      // Send the captured 'txn' object out through the analysis port.
      // __PORT_NAME__.write(txn);



      `uvm_info(get_type_name(), $sformatf("Monitored Write Txn: Addr=0x%0h, Data=0x%0h", txn.addr, txn.wdata), UVM_HIGH)
    end
  endtask

endclass

`endif
