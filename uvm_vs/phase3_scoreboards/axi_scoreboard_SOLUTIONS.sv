class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 1: Declare two uvm_tlm_analysis_fifo instances:
  uvm_tlm_analysis_fifo #(axi_seq_item) exp_fifo;
  uvm_tlm_analysis_fifo #(axi_seq_item) act_fifo;

  int matched_count;
  int mismatched_count;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    matched_count = 0;
    mismatched_count = 0;
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 2: Create the two fifos using their new() methods
    exp_fifo = new("exp_fifo", this);
    act_fifo = new("act_fifo", this);
  endfunction

  virtual task run_phase(uvm_phase phase);
    axi_seq_item exp_tr;
    axi_seq_item act_tr;

    forever begin
      // TODO 3: Get an item from the exp_fifo into exp_tr
      exp_fifo.get(exp_tr);

      // TODO 4: Get an item from the act_fifo into act_tr
      act_fifo.get(act_tr);

      // TODO 5: Compare the transactions
      if (exp_tr.compare(act_tr)) begin
        matched_count++;
        `uvm_info("SCOREBOARD", "Transactions matched!", UVM_LOW)
      end else begin
        mismatched_count++;
        `uvm_error("SCOREBOARD", $sformatf("Mismatch!\nExpected:\n%s\nActual:\n%s", exp_tr.sprint(), act_tr.sprint()))
      end
    end
  endtask

  virtual function void report_phase(uvm_phase phase);
     super.report_phase(phase);
     `uvm_info(get_type_name(), $sformatf("Scoreboard Report: Matches = %0d, Mismatches = %0d", matched_count, mismatched_count), UVM_LOW)
  endfunction

endclass
