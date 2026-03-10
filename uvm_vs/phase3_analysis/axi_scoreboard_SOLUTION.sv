`ifndef AXI_SCOREBOARD_SOLUTION_SV
`define AXI_SCOREBOARD_SOLUTION_SV

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 1: Declare an analysis export for 'axi_seq_item' named 'm_export'
  uvm_analysis_export #(axi_seq_item) m_export;

  // TODO 2: Declare a TLM analysis FIFO for 'axi_seq_item' named 'm_fifo'
  uvm_tlm_analysis_fifo #(axi_seq_item) m_fifo;

  function new(string name = "axi_scoreboard", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 3: Instantiate both 'm_export' and 'm_fifo'
    m_export = new("m_export", this);
    m_fifo = new("m_fifo", this);
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    // TODO 4: Connect 'm_export' to the 'analysis_export' of 'm_fifo'
    m_export.connect(m_fifo.analysis_export);
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item item;

    forever begin
      // TODO 5: Use a blocking get() on 'm_fifo' to retrieve an 'item'
      m_fifo.get(item);

      // Check the item
      `uvm_info("SCB", $sformatf("Checked item: ADDR=0x%0h, DATA=0x%0h, WE=%0b",
                                 item.addr, item.wdata, item.write_enable), UVM_LOW)

      // Simple reference model (e.g., checking alignment)
      if (item.addr[1:0] != 2'b00) begin
        `uvm_error("SCB", $sformatf("Unaligned address detected: 0x%0h", item.addr))
      end
    end
  endtask
endclass

`endif
