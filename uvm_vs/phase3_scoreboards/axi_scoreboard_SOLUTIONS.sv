class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 5: Declare two uvm_tlm_analysis_fifo parameterized with axi_seq_item
  // One for master (input), one for slave (output)
  uvm_tlm_analysis_fifo #(axi_seq_item) master_fifo;
  uvm_tlm_analysis_fifo #(axi_seq_item) slave_fifo;

  // Reference Model (Memory array)
  logic [31:0] ref_mem [int];

  function new(string name = "axi_scoreboard", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 6: Instantiate the two FIFOs
    master_fifo = new("master_fifo", this);
    slave_fifo  = new("slave_fifo", this);
  endfunction

  task run_phase(uvm_phase phase);
    // Fork two separate threads so prediction and evaluation run independently
    fork
      predict_thread();
      evaluate_thread();
    join_none
  endtask

  task predict_thread();
    axi_seq_item m_item;
    forever begin
      // TODO 7: Get item from master FIFO
      master_fifo.get(m_item);

      if (m_item.write_enable) begin
        // Update reference memory with written data
        ref_mem[m_item.addr] = m_item.wdata;
        `uvm_info("SCB_PREDICT", $sformatf("Predicted Write: Addr=0x%0x Data=0x%0x", m_item.addr, m_item.wdata), UVM_HIGH)
      end
    end
  endtask

  task evaluate_thread();
    axi_seq_item s_item;
    forever begin
      // TODO 8: Get item from slave FIFO
      slave_fifo.get(s_item);

      if (!s_item.write_enable) begin
        // It's a read transaction, we must evaluate
        if (ref_mem.exists(s_item.addr)) begin
          if (s_item.rdata === ref_mem[s_item.addr]) begin
             `uvm_info("SCB_PASS", $sformatf("Read MATCH! Addr=0x%0x Data=0x%0x", s_item.addr, s_item.rdata), UVM_LOW)
          end else begin
             `uvm_error("SCB_FAIL", $sformatf("Read MISMATCH! Addr=0x%0x Expected=0x%0x Actual=0x%0x",
                                              s_item.addr, ref_mem[s_item.addr], s_item.rdata))
          end
        end else begin
           `uvm_warning("SCB_WARN", $sformatf("Read from uninitialized memory! Addr=0x%0x", s_item.addr))
        end
      end
    end
  endtask
endclass
