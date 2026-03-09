`ifndef AXI_VIRTUAL_SEQ_SOLUTIONS_SV
`define AXI_VIRTUAL_SEQ_SOLUTIONS_SV

// AXI Virtual Sequence
// Orchestrates traffic across multiple AXI agents
class axi_virtual_seq extends uvm_sequence;
    `uvm_object_utils(axi_virtual_seq)

    // TODO 1: Declare handles to two different physical sequencers (e.g. master_seqr and slave_seqr)
    uvm_sequencer#(axi_seq_item) master_seqr;
    uvm_sequencer#(axi_seq_item) slave_seqr;

    // TODO 2: Declare handles to the child sequences you want to run (e.g. axi_write_seq and axi_read_seq)
    axi_write_seq write_seq;
    axi_read_seq  read_seq;

    function new(string name="axi_virtual_seq");
        super.new(name);
    endfunction

    virtual task body();
        `uvm_info(get_type_name(), "Starting virtual sequence", UVM_LOW)

        // Ensure sequencer handles are set before running
        if (master_seqr == null || slave_seqr == null) begin
            `uvm_fatal(get_type_name(), "Sequencer handles not set!")
        end

        // TODO 3: Create the child sequence objects using the factory
        write_seq = axi_write_seq::type_id::create("write_seq");
        read_seq  = axi_read_seq::type_id::create("read_seq");

        // TODO 4: Start the first sequence (e.g. write sequence) on the master sequencer
        write_seq.start(master_seqr);

        // TODO 5: Start the second sequence (e.g. read sequence) on the slave sequencer
        read_seq.start(slave_seqr);

        `uvm_info(get_type_name(), "Virtual sequence complete", UVM_LOW)
    endtask
endclass

`endif