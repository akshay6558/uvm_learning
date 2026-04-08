class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  // Virtual interface handle
  virtual axi_if vif;

  // Analysis port to broadcast transactions
  uvm_analysis_port#(axi_seq_item) item_collected_port;

  // Constructor
  function new(string name = "axi_monitor", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  // Build Phase
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 1: Create the analysis port
    // item_collected_port = ...

    // TODO 2: Get the virtual interface from config_db
    // if (!uvm_config_db#(virtual axi_if)::get(...))
    //   `uvm_fatal(...)
  endfunction

  // Run Phase
  virtual task run_phase(uvm_phase phase);
    axi_seq_item trans;

    forever begin
      // Wait for reset to deassert
      wait(vif.rst_n === 1'b1);

      // TODO 3: Implement logic to capture a Write Transaction
      // Hint: Wait for awvalid && awready, capture awaddr
      // Then wait for wvalid && wready, capture wdata
      // Then wait for bvalid && bready, capture bresp

      // TODO 4: Implement logic to capture a Read Transaction
      // Hint: Wait for arvalid && arready, capture araddr
      // Then wait for rvalid && rready, capture rdata and rresp

      // TODO 5: Write the captured transaction to the analysis port
      // item_collected_port.write(trans);
    end
  endtask

endclass
