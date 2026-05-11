class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 1: Declare two uvm_tlm_analysis_fifo instances:
  // one for expected transactions (exp_fifo) and one for actual transactions (act_fifo)
  // Both should be parameterized with axi_seq_item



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
    // Hint: exp_fifo = new("exp_fifo", this);


  endfunction

  virtual task run_phase(uvm_phase phase);
    axi_seq_item exp_tr;
    axi_seq_item act_tr;

    forever begin
      // TODO 3: Get an item from the exp_fifo into exp_tr

      // TODO 4: Get an item from the act_fifo into act_tr


      // TODO 5: Compare the transactions using the compare() method
      // If they match, increment matched_count and print a UVM_INFO message
      // If they don't match, increment mismatched_count and print a UVM_ERROR message
      // Note: You might want to print the contents of both transactions if they mismatch using sprint()






    end
  endtask

  virtual function void report_phase(uvm_phase phase);
     super.report_phase(phase);
     `uvm_info(get_type_name(), $sformatf("Scoreboard Report: Matches = %0d, Mismatches = %0d", matched_count, mismatched_count), UVM_LOW)
  endfunction

endclass
