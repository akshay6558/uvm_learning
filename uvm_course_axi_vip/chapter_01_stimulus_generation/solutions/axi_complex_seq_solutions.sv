`ifndef AXI_COMPLEX_SEQ_SOLUTIONS_SV
`define AXI_COMPLEX_SEQ_SOLUTIONS_SV

// AXI Complex Sequence
// This sequence demonstrates weighted randomization of reads vs. writes.
class axi_complex_seq extends uvm_sequence#(axi_seq_item);
    `uvm_object_utils(axi_complex_seq)

    // Configuration properties
    rand int num_trans;

    // Weights for read vs write
    int write_weight = 70;
    int read_weight  = 30;

    // TODO 1: Add constraint for num_trans (e.g. between 10 and 20)
    constraint c_num_trans { num_trans inside {[10:20]}; }

    function new(string name="axi_complex_seq");
        super.new(name);
    endfunction

    virtual task body();
        `uvm_info(get_type_name(), $sformatf("Starting sequence with %0d transactions", num_trans), UVM_LOW)

        for (int i = 0; i < num_trans; i++) begin
            req = axi_seq_item::type_id::create("req");

            // TODO 2: Call start_item() to initiate handshake with sequencer
            start_item(req);

            // TODO 3: Randomize the request using 'with' to set the 'write_enable' probability
            // using the write_weight and read_weight variables.
            // HINT: use the 'dist' operator inside the randomize() with block.
            if (!req.randomize() with {
                write_enable dist {
                    1 := write_weight,
                    0 := read_weight
                };
            }) begin
                `uvm_error(get_type_name(), "Randomization failed!")
            end

            // TODO 4: Call finish_item() to send the request to the driver
            finish_item(req);

            // Optional: Get response (especially for reads)
            get_response(rsp);
            `uvm_info(get_type_name(), $sformatf("Completed Transaction %0d: Addr=0x%0h, Data=0x%0h, Write=%0b",
                i, req.addr, req.write_enable ? req.wdata : rsp.rdata, req.write_enable), UVM_HIGH)
        end

        `uvm_info(get_type_name(), "Sequence complete", UVM_LOW)
    endtask
endclass

`endif