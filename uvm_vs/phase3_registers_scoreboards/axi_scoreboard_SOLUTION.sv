//==============================================================================
// File: axi_scoreboard_SOLUTION.sv
// Description: SOLUTION for UVM Scoreboard
//==============================================================================

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  //----------------------------------------------------------------------------
  // TLM Ports and FIFOs
  //----------------------------------------------------------------------------

  // TODO 1: Declare the analysis exports
  uvm_analysis_export #(axi_seq_item) master_export;

  // TODO 2: Declare the analysis FIFOs
  uvm_tlm_analysis_fifo #(axi_seq_item) master_fifo;

  //----------------------------------------------------------------------------
  // Predictor Memory (Associative Array)
  //----------------------------------------------------------------------------

  // TODO 3: Declare the associative array
  bit [31:0] ref_mem [int];

  //----------------------------------------------------------------------------
  // Component setup
  //----------------------------------------------------------------------------

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 4: Instantiate the exports and FIFOs
    master_export = new("master_export", this);
    master_fifo = new("master_fifo", this);
  endfunction

  virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    // TODO 5: Connect exports to FIFOs
    master_export.connect(master_fifo.analysis_export);
  endfunction

  //----------------------------------------------------------------------------
  // Main Checking Loop
  //----------------------------------------------------------------------------

  virtual task run_phase(uvm_phase phase);
    axi_seq_item item;

    super.run_phase(phase);

    forever begin
      // TODO 6: Get the item from the FIFO
      master_fifo.get(item);

      // TODO 7: Predictor and comparator logic
      if (item.write_enable == 1) begin
        // Predictor: Update reference model on write
        ref_mem[item.addr] = item.data;
        `uvm_info(get_type_name(),
                  $sformatf("Predictor: Stored data 0x%0h at address 0x%0h", item.data, item.addr),
                  UVM_MEDIUM)
      end else begin
        // Predictor & Comparator: Check read value against reference model
        if (ref_mem.exists(item.addr)) begin
          if (ref_mem[item.addr] == item.rdata) begin
            `uvm_info(get_type_name(),
                      $sformatf("Scoreboard MATCH! Addr: 0x%0h, Data: 0x%0h", item.addr, item.rdata),
                      UVM_MEDIUM)
          end else begin
            `uvm_error(get_type_name(),
                       $sformatf("Scoreboard MISMATCH! Addr: 0x%0h, Expected: 0x%0h, Actual: 0x%0h",
                                 item.addr, ref_mem[item.addr], item.rdata))
          end
        end else begin
          `uvm_warning(get_type_name(),
                       $sformatf("Read from uninitialized address 0x%0h. Actual data: 0x%0h",
                                 item.addr, item.rdata))
        end
      end
    end
  endtask

endclass