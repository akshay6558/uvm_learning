`ifndef AXI_MONITOR_SOLUTIONS_SV
`define AXI_MONITOR_SOLUTIONS_SV

class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  // Virtual interface to observe DUT signals
  virtual axi_if vif;

  // SOLUTION 1: Declare the analysis port
  uvm_analysis_port #(axi_seq_item) item_collected_port;


  function new(string name = "axi_monitor", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // Get virtual interface from config DB
    if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal(get_type_name(), "Virtual interface not found in config_db")
    end

    // SOLUTION 2: Instantiate the analysis port
    item_collected_port = new("item_collected_port", this);

  endfunction

  virtual task run_phase(uvm_phase phase);
    `uvm_info(get_type_name(), "Starting AXI Monitor Run Phase", UVM_LOW)

    forever begin
      axi_seq_item txn;

      // Wait for reset to be de-asserted
      wait(vif.aresetn == 1'b1);

      // SOLUTION 3: Sample the signals
      txn = axi_seq_item::type_id::create("txn");

      // Wait for Address phase handshake
      do begin
        @(posedge vif.clk);
      end while (!(vif.awvalid && vif.awready));

      // Capture Address
      txn.addr = vif.awaddr;
      txn.write_enable = 1;

      // Wait for Data phase handshake
      do begin
        @(posedge vif.clk);
      end while (!(vif.wvalid && vif.wready));

      // Capture Data
      txn.wdata = vif.wdata;

      // Wait for Response phase handshake
      do begin
        @(posedge vif.clk);
      end while (!(vif.bvalid && vif.bready));

      txn.bresp = vif.bresp;

      // SOLUTION 4: Broadcast the transaction
      item_collected_port.write(txn);

      `uvm_info(get_type_name(), $sformatf("Monitored Write Txn: Addr=0x%0h, Data=0x%0h", txn.addr, txn.wdata), UVM_HIGH)
    end
  endtask

endclass

`endif
