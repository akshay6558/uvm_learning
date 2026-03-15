`ifndef AXI_SCOREBOARD_SOLUTIONS_SV
`define AXI_SCOREBOARD_SOLUTIONS_SV

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // SOLUTION 1: Declare `uvm_tlm_analysis_fifo`s
  // We use fifos to buffer the transactions if they arrive out of order
  uvm_tlm_analysis_fifo #(axi_seq_item) master_fifo;
  uvm_tlm_analysis_fifo #(axi_seq_item) slave_fifo;

  // Reference memory associative array
  bit [31:0] ref_mem [int];

  function new(string name="axi_scoreboard", uvm_component parent=null);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // SOLUTION 2: Instantiate TLM FIFOs
    master_fifo = new("master_fifo", this);
    slave_fifo  = new("slave_fifo", this);
  endfunction

  virtual task run_phase(uvm_phase phase);
    axi_seq_item master_item, slave_item;

    forever begin
      // SOLUTION 3: Get items from both FIFOs
      // Wait for a transaction from the master (stimulus)
      master_fifo.get(master_item);

      // Wait for the corresponding response transaction from the slave
      slave_fifo.get(slave_item);

      // Verify the transactions correspond
      if(master_item.addr != slave_item.addr) begin
        `uvm_error("SCB_MISMATCH", $sformatf("Master Addr: %0h != Slave Addr: %0h", master_item.addr, slave_item.addr))
      end

      // SOLUTION 4: Implement comparison logic
      if (master_item.write_enable) begin
        // It's a WRITE transaction
        // Update the reference model
        ref_mem[master_item.addr] = master_item.wdata;
        `uvm_info("SCB_WRITE", $sformatf("Stored data %0h at address %0h", master_item.wdata, master_item.addr), UVM_LOW)
      end else begin
        // It's a READ transaction
        // Check if address exists in reference memory
        if (ref_mem.exists(master_item.addr)) begin
          // Compare slave response data with reference memory
          if (ref_mem[master_item.addr] == slave_item.rdata) begin
            `uvm_info("SCB_PASS", $sformatf("Read Matched! Addr: %0h, Expected: %0h, Actual: %0h", master_item.addr, ref_mem[master_item.addr], slave_item.rdata), UVM_LOW)
          end else begin
            `uvm_error("SCB_FAIL", $sformatf("Read Mismatch! Addr: %0h, Expected: %0h, Actual: %0h", master_item.addr, ref_mem[master_item.addr], slave_item.rdata))
          end
        end else begin
          // Reading from an uninitialized address (depends on memory init policy, but usually a warning or error)
          `uvm_warning("SCB_UNINIT", $sformatf("Read from uninitialized address: %0h", master_item.addr))
        end
      end
    end
  endtask

endclass

`endif
