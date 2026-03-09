`ifndef AXI_SCOREBOARD_SOLUTIONS_SV
`define AXI_SCOREBOARD_SOLUTIONS_SV

// AXI Scoreboard
// Receives transactions from the Monitor, updates a Reference Model, and compares Results
class axi_scoreboard extends uvm_scoreboard;
    `uvm_component_utils(axi_scoreboard)

    // TODO 1: Declare a UVM TLM Analysis FIFO parameterized with axi_seq_item
    uvm_tlm_analysis_fifo#(axi_seq_item) monitor_fifo;

    // Reference Model: A simple memory representation
    // TODO 2: Declare an associative array mapping 32-bit address to 32-bit data
    bit [31:0] ref_model [int];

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
        monitor_fifo = new("monitor_fifo", this);
    endfunction

    virtual task run_phase(uvm_phase phase);
        axi_seq_item trans;

        forever begin
            // TODO 4: Get a transaction from the FIFO using get()
            monitor_fifo.get(trans);

            // TODO 5: Implement the Reference Model logic
            if (trans.write_enable) begin
                // Update Reference Model on Write
                ref_model[trans.addr] = trans.wdata;
                writes_processed++;
                `uvm_info(get_type_name(), $sformatf("Scoreboard: Stored 0x%0h at Addr 0x%0h", trans.wdata, trans.addr), UVM_HIGH)
            end else begin
                // Compare on Read
                reads_processed++;
                if (ref_model.exists(trans.addr)) begin
                    if (trans.rdata !== ref_model[trans.addr]) begin
                        mismatches++;
                        `uvm_error(get_type_name(), $sformatf("Mismatch at Addr 0x%0h! Expected: 0x%0h, Actual: 0x%0h", trans.addr, ref_model[trans.addr], trans.rdata))
                    end else begin
                        `uvm_info(get_type_name(), $sformatf("Scoreboard: Match at Addr 0x%0h. Data: 0x%0h", trans.addr, trans.rdata), UVM_HIGH)
                    end
                end else begin
                    `uvm_warning(get_type_name(), $sformatf("Read from uninitialized address: 0x%0h", trans.addr))
                end
            end
        end
    endtask

    // TODO 6: Implement the check_phase to report final statistics
    virtual function void check_phase(uvm_phase phase);
        super.check_phase(phase);

        `uvm_info(get_type_name(), $sformatf("--- Scoreboard Summary ---"), UVM_LOW)
        `uvm_info(get_type_name(), $sformatf("Writes Processed: %0d", writes_processed), UVM_LOW)
        `uvm_info(get_type_name(), $sformatf("Reads Processed : %0d", reads_processed), UVM_LOW)
        `uvm_info(get_type_name(), $sformatf("Total Mismatches: %0d", mismatches), UVM_LOW)

        if (mismatches > 0) begin
            `uvm_error(get_type_name(), "Test failed due to data mismatches!")
        end else if (writes_processed == 0 && reads_processed == 0) begin
            `uvm_warning(get_type_name(), "No transactions were processed by the scoreboard.")
        end else begin
            `uvm_info(get_type_name(), "TEST PASSED: Zero mismatches!", UVM_LOW)
        end
    endfunction

endclass

`endif