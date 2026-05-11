// We need an imp declaration if we plan to receive transactions from the monitor directly
`uvm_analysis_imp_decl(_monitor)

class axi_predictor extends uvm_component;
  `uvm_component_utils(axi_predictor)

  // Memory model: an associative array mapping address to data
  bit [31:0] memory [int];

  // TODO 1: Declare an analysis imp to receive transactions from the monitor
  uvm_analysis_imp_monitor #(axi_seq_item, axi_predictor) monitor_export;

  // TODO 2: Declare an analysis port to send expected transactions to the scoreboard
  uvm_analysis_port #(axi_seq_item) pred_port;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 3: Create the imp and the port using new()
    monitor_export = new("monitor_export", this);
    pred_port      = new("pred_port", this);
  endfunction

  // TODO 4: Implement the write_monitor function required by the imp
  virtual function void write_monitor(axi_seq_item t);
    axi_seq_item exp_tr;

    // TODO 4a: Create a new expected transaction (exp_tr) and copy 't' into it
    exp_tr = axi_seq_item::type_id::create("exp_tr");
    exp_tr.copy(t);

    // TODO 4b: Implement the predictor logic
    if (t.write_enable) begin
        memory[t.addr] = t.wdata;
        exp_tr.bresp = 2'b00; // OKAY
    end else begin
        if (memory.exists(t.addr)) begin
            exp_tr.rdata = memory[t.addr];
        end else begin
            exp_tr.rdata = 32'h0; // Default to 0 if not written yet
        end
        exp_tr.rresp = 2'b00; // OKAY
    end

    // TODO 4c: Write the expected transaction to the pred_port
    pred_port.write(exp_tr);
  endfunction

endclass
