//==============================================================================
// File: axi_monitor_SOLUTIONS.sv
// Description: Reference Solution for AXI Monitor
//==============================================================================

class axi_monitor extends uvm_monitor;

  //----------------------------------------------------------------------------
  // Solution 1: Declare the analysis port
  //----------------------------------------------------------------------------
  uvm_analysis_port#(axi_seq_item) ap;

  virtual axi_if vif;

  `uvm_component_utils(axi_monitor)

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    //--------------------------------------------------------------------------
    // Solution 2: Instantiate the analysis port
    //--------------------------------------------------------------------------
    ap = new("ap", this);

    if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif))
      `uvm_fatal("NO_VIF", "Virtual interface not found")
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item txn;

    forever begin
      @(posedge vif.clk);

      //------------------------------------------------------------------------
      // Solution 3: Implement monitor logic to capture Write transaction
      //------------------------------------------------------------------------
      if (vif.awvalid && vif.awready) begin
        txn = axi_seq_item::type_id::create("txn");

        // Capture address channel signals
        txn.addr = vif.awaddr;
        txn.write_enable = 1; // Assuming write since AW channel handshake

        // Wait for data channel handshake
        forever begin
          @(posedge vif.clk);
          if (vif.wvalid && vif.wready) begin
            txn.data = vif.wdata;
            break;
          end
        end

        `uvm_info(get_type_name(), $sformatf("Monitored Write: Addr=%0h Data=%0h", txn.addr, txn.data), UVM_MEDIUM)

        //----------------------------------------------------------------------
        // Solution 4: Broadcast the transaction
        //----------------------------------------------------------------------
        ap.write(txn);
      end

    end
  endtask

endclass
