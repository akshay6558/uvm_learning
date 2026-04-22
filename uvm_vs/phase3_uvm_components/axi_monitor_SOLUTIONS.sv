// axi_monitor_SOLUTIONS.sv
// Solution File: UVM Monitor

class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  // Solution 1
  virtual axi_if vif;

  // Solution 2
  uvm_analysis_port#(axi_seq_item) ap;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // Solution 3
    ap = new("ap", this);

    // Solution 4
    if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NOVIF", "Failed to get virtual interface from config DB")
    end
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item item;

    forever begin
      // Solution 5
      @(posedge vif.clk);

      // Solution 6
      if (vif.valid && vif.ready) begin
        if (vif.we) begin // Assuming write enable
          item = axi_seq_item::type_id::create("item");
          item.addr = vif.addr;
          item.wdata = vif.wdata;
          item.write_enable = vif.we;
          ap.write(item);
        end
      end
    end
  endtask
endclass
