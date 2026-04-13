class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 1: Declare two `uvm_analysis_imp` ports
  // - One to receive expected transactions (e.g., from master monitor)
  // - One to receive actual transactions (e.g., from slave monitor)
  // Hint: Since we have two ports, we use the `_decl` macro approach
  // or define custom analysis exports if using standard `uvm_analysis_export`
  // For simplicity here, use `uvm_tlm_analysis_fifo` to store expected items
  // and an `uvm_analysis_export` mapped to `write_actual` for actual items.

  // Using FIFOs is a common scoreboard pattern:
  // uvm_tlm_analysis_fifo #(axi_seq_item) exp_fifo;
  // uvm_tlm_analysis_fifo #(axi_seq_item) act_fifo;


  function new(string name, uvm_component parent);
    super.new(name, parent);
    // TODO 2: Create the FIFOs / Ports

  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item exp_tx;
    axi_seq_item act_tx;

    forever begin
      // TODO 3: Get the next expected transaction from the exp_fifo


      // TODO 4: Get the next actual transaction from the act_fifo


      // TODO 5: Compare the two transactions
      // Print UVM_INFO if they match
      // Print UVM_ERROR if they mis-match


    end
  endtask
endclass
