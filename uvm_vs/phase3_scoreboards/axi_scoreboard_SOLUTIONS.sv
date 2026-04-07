//==============================================================================
// File: axi_scoreboard_SOLUTIONS.sv
// Description: Complete solution for AXI Scoreboard implementation
//==============================================================================

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  //----------------------------------------------------------------------------
  // SOLUTION 1: Declare Analysis Exports/FIFOs
  //----------------------------------------------------------------------------
  uvm_tlm_analysis_fifo#(axi_seq_item) master_fifo;
  uvm_tlm_analysis_fifo#(axi_seq_item) slave_fifo;

  // Reference memory model
  bit [31:0] ref_memory [bit[31:0]];

  // Statistics
  int matches = 0;
  int mismatches = 0;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    //----------------------------------------------------------------------------
    // SOLUTION 2: Instantiate the FIFOs
    //----------------------------------------------------------------------------
    master_fifo = new("master_fifo", this);
    slave_fifo  = new("slave_fifo", this);
  endfunction

  virtual task run_phase(uvm_phase phase);
    axi_seq_item exp_item, act_item;

    `uvm_info(get_type_name(), "Scoreboard started", UVM_LOW)

    forever begin
      //----------------------------------------------------------------------------
      // SOLUTION 3: Get items from FIFOs
      // Wait for items to be available in BOTH FIFOs
      //----------------------------------------------------------------------------
      master_fifo.get(exp_item);
      slave_fifo.get(act_item);

      //----------------------------------------------------------------------------
      // SOLUTION 4: Comparison Logic
      //----------------------------------------------------------------------------
      if (exp_item.write_enable) begin
        // It's a WRITE: update reference model
        ref_memory[exp_item.addr] = exp_item.data;
        `uvm_info(get_type_name(), $sformatf("Ref Memory Update: [0x%0h] = 0x%0h", exp_item.addr, exp_item.data), UVM_HIGH)
      end else begin
        // It's a READ: compare actual data with expected data from ref model
        bit [31:0] expected_data;

        if (ref_memory.exists(exp_item.addr)) begin
          expected_data = ref_memory[exp_item.addr];
        end else begin
          expected_data = 32'h0; // Default if reading uninitialized memory
        end

        if (act_item.rdata === expected_data) begin
           `uvm_info(get_type_name(), $sformatf("MATCH: Addr=0x%0h Data=0x%0h", exp_item.addr, act_item.rdata), UVM_LOW)
           matches++;
        end else begin
           `uvm_error(get_type_name(), $sformatf("MISMATCH: Addr=0x%0h Exp=0x%0h Act=0x%0h", exp_item.addr, expected_data, act_item.rdata))
           mismatches++;
        end
      end
    end
  endtask

  //----------------------------------------------------------------------------
  // Extract Phase for reporting final stats
  //----------------------------------------------------------------------------
  virtual function void extract_phase(uvm_phase phase);
    super.extract_phase(phase);
    `uvm_info(get_type_name(), "\n--- SCOREBOARD SUMMARY ---", UVM_LOW)
    `uvm_info(get_type_name(), $sformatf("Matches:    %0d", matches), UVM_LOW)
    `uvm_info(get_type_name(), $sformatf("Mismatches: %0d", mismatches), UVM_LOW)
    `uvm_info(get_type_name(), "--------------------------\n", UVM_LOW)
  endfunction

endclass
