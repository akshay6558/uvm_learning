class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  // TODO 1: Declare the virtual interface (axi_if)
  virtual axi_if vif;

  // TODO 2: Declare the analysis port (type: axi_seq_item)
  uvm_analysis_port #(axi_seq_item) ap;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    // TODO 3: Instantiate the analysis port
    ap = new("ap", this);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 4: Get the virtual interface from the configuration database
    if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NOVIF", "Virtual interface not found")
    end
  endfunction

  virtual task run_phase(uvm_phase phase);
    axi_seq_item tr;

    forever begin
      // TODO 5: Wait for a positive clock edge
      @(posedge vif.clk);

      // TODO 6: Check for a valid handshake (both valid AND ready are high)
      if (vif.valid && vif.ready) begin

        // Inside the condition block:
        // TODO 7: Create a new transaction object (tr)
        tr = axi_seq_item::type_id::create("tr");

        // TODO 8: Sample the address and data from the virtual interface
        tr.addr = vif.addr;
        tr.wdata = vif.data; // Assuming write data for this example

        // TODO 9: Broadcast the transaction via the analysis port
        ap.write(tr);

      // Close the if statement
      end
    end
  endtask
endclass
