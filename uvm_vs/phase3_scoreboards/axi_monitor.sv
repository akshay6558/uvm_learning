`ifndef AXI_MONITOR_SV
`define AXI_MONITOR_SV

class axi_monitor extends uvm_monitor;

  // Register with Factory
  `uvm_component_utils(axi_monitor)

  // Virtual interface handle
  virtual axi_if vif;

  // TODO 1: Declare the analysis port
  // Name it 'ap'
  // Parameterize it with axi_seq_item



  // Constructor
  function new(string name = "axi_monitor", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  // Build Phase
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // Get virtual interface from config db
    if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NOVIF", "Virtual interface not found in config_db")
    end

    // TODO 2: Instantiate the analysis port 'ap' using new()


  endfunction

  // Run Phase
  virtual task run_phase(uvm_phase phase);
    axi_seq_item trans;

    super.run_phase(phase);

    forever begin
      // Wait for reset to deassert
      wait(vif.reset_n == 1'b1);

      // Sample interface at posedge clk
      @(posedge vif.clk);

      // Simplified AXI handshake monitoring (Valid & Ready high)
      if (vif.valid && vif.ready) begin
        trans = axi_seq_item::type_id::create("trans");

        // Populate transaction fields
        trans.addr = vif.addr;
        trans.write_enable = vif.write_enable;

        if (trans.write_enable) begin
          trans.wdata = vif.wdata;
        end else begin
          trans.rdata = vif.rdata;
        end

        `uvm_info("MON", $sformatf("Observed transaction: Addr=%0h", trans.addr), UVM_HIGH)

        // TODO 3: Broadcast the cloned/created transaction through the analysis port
        // Call the write() method on 'ap' passing 'trans'


      end
    end
  endtask

endclass

`endif
