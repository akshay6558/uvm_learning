`ifndef AXI_SCOREBOARD_SOLUTIONS_SV
`define AXI_SCOREBOARD_SOLUTIONS_SV

// We need a custom macro for multi-imp scoreboards
// This defines the types for the master and slave exports
`uvm_analysis_imp_decl(_master)
`uvm_analysis_imp_decl(_slave)

class axi_scoreboard_solutions extends uvm_scoreboard;

  // Register with Factory
  `uvm_component_utils(axi_scoreboard_solutions)

  // TODO 1: Declare two analysis IMPs for the scoreboard to receive data
  uvm_analysis_imp_master #(axi_seq_item, axi_scoreboard_solutions) master_imp;
  uvm_analysis_imp_slave  #(axi_seq_item, axi_scoreboard_solutions) slave_imp;

  // TODO 2: Declare two analysis FIFOs to store incoming transactions
  uvm_tlm_analysis_fifo #(axi_seq_item) master_fifo;
  uvm_tlm_analysis_fifo #(axi_seq_item) slave_fifo;

  // Constructor
  function new(string name = "axi_scoreboard_solutions", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  // Build Phase
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 3: Instantiate the two IMPs and the two FIFOs using new()
    master_imp  = new("master_imp", this);
    slave_imp   = new("slave_imp", this);
    master_fifo = new("master_fifo", this);
    slave_fifo  = new("slave_fifo", this);
  endfunction

  // TODO 4: Implement the write_master function
  virtual function void write_master(axi_seq_item req);
    `uvm_info("SCB", $sformatf("Received item from Master Monitor: Addr=%0h, Data=%0h", req.addr, req.write_enable ? req.wdata : req.rdata), UVM_HIGH)
    if (!master_fifo.try_put(req)) begin
      `uvm_error("SCB", "Failed to put item into master_fifo (fifo full?)")
    end
  endfunction

  // TODO 5: Implement the write_slave function
  virtual function void write_slave(axi_seq_item req);
    `uvm_info("SCB", $sformatf("Received item from Slave Monitor: Addr=%0h, Data=%0h", req.addr, req.write_enable ? req.wdata : req.rdata), UVM_HIGH)
    if (!slave_fifo.try_put(req)) begin
      `uvm_error("SCB", "Failed to put item into slave_fifo (fifo full?)")
    end
  endfunction

  // Run Phase
  virtual task run_phase(uvm_phase phase);
    axi_seq_item m_item, s_item;

    super.run_phase(phase);

    forever begin
      // TODO 6: Extract items from both FIFOs and compare them
      master_fifo.get(m_item);
      slave_fifo.get(s_item);

      // Basic check: Address should match
      if (m_item.addr !== s_item.addr) begin
         `uvm_error("SCB_FAIL", $sformatf("Address mismatch! Expected: %0h, Actual: %0h", m_item.addr, s_item.addr))
      end else begin
         // Data check
         if (m_item.write_enable) begin
           if (m_item.wdata !== s_item.wdata) begin
             `uvm_error("SCB_FAIL", $sformatf("Write Data mismatch! Expected: %0h, Actual: %0h", m_item.wdata, s_item.wdata))
           end else begin
             `uvm_info("SCB_PASS", $sformatf("Write Match: Addr=%0h, Data=%0h", m_item.addr, m_item.wdata), UVM_LOW)
           end
         end else begin
           if (m_item.rdata !== s_item.rdata) begin
             `uvm_error("SCB_FAIL", $sformatf("Read Data mismatch! Expected: %0h, Actual: %0h", m_item.rdata, s_item.rdata))
           end else begin
             `uvm_info("SCB_PASS", $sformatf("Read Match: Addr=%0h, Data=%0h", m_item.addr, m_item.rdata), UVM_LOW)
           end
         end
      end
    end
  endtask

endclass

`endif
