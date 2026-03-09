`ifndef AXI_SCOREBOARD_SV
`define AXI_SCOREBOARD_SV

// AXI Scoreboard
// Receives transactions from the Monitor, updates a Reference Model, and compares Results
class axi_scoreboard extends uvm_scoreboard;
    `uvm_component_utils(axi_scoreboard)

    // TODO 1: Declare a UVM TLM Analysis FIFO parameterized with axi_seq_item
    // uvm_tlm_analysis_fifo#(axi_seq_item) monitor_fifo;


    // Reference Model: A simple memory representation
    // TODO 2: Declare an associative array mapping 32-bit address to 32-bit data
    // bit [31:0] ref_model [int];


    // Metrics
    int writes_processed = 0;
    int reads_processed = 0;
    int mismatches = 0;

    function new(string name="axi_scoreboard", uvm_component parent=null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        // TODO 3: Instantiate the analysis FIFO

    endfunction

    virtual task run_phase(uvm_phase phase);
        axi_seq_item trans;

        forever begin
            // TODO 4: Get a transaction from the FIFO using get()


            // TODO 5: Implement the Reference Model logic
            // If it's a write, update the ref_model at trans.addr with trans.wdata
            // If it's a read, check if trans.addr exists in ref_model (using .exists(trans.addr))
            //   If it exists, compare trans.rdata with ref_model[trans.addr]
            //   If they don't match, increment mismatches and use `uvm_error to report it


        end
    endtask

    // TODO 6: Implement the check_phase to report final statistics
    // Print writes_processed, reads_processed, and mismatches.
    // If mismatches > 0, throw a `uvm_error


endclass

`endif