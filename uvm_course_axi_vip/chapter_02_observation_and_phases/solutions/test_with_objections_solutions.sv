`ifndef TEST_WITH_OBJECTIONS_SOLUTIONS_SV
`define TEST_WITH_OBJECTIONS_SOLUTIONS_SV

// AXI Test demonstrating Objections and Drain Time
class test_with_objections extends uvm_test;
    `uvm_component_utils(test_with_objections)

    // Environment and sequences
    axi_env env;
    axi_virtual_seq vseq;

    function new(string name="test_with_objections", uvm_component parent=null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        env = axi_env::type_id::create("env", this);
    endfunction

    virtual task run_phase(uvm_phase phase);
        // Create the virtual sequence
        vseq = axi_virtual_seq::type_id::create("vseq");

        // Connect sequencer handles (assuming env structure)
        vseq.master_seqr = env.master_agent.sequencer;
        vseq.slave_seqr  = env.slave_agent.sequencer;

        `uvm_info(get_type_name(), "Starting test run_phase", UVM_LOW)

        // TODO 1: Raise objection before starting the sequence
        // phase.raise_objection(...)
        phase.raise_objection(this, "Starting Virtual Sequence");

        // TODO 2: Set the phase drain time. Wait an extra 500 time units after objections drop to 0
        // Use phase.phase_done.set_drain_time(this, 500)
        uvm_config_db#(time)::set(null, "uvm_test_top.*", "drain_time", 500); // Alternative method
        phase.phase_done.set_drain_time(this, 500);

        // TODO 3: Start the virtual sequence (remember it starts on 'null')
        vseq.start(null);

        // TODO 4: Drop the objection after the sequence finishes
        phase.drop_objection(this, "Finished Virtual Sequence");

        `uvm_info(get_type_name(), "Test sequence complete. Waiting for drain time...", UVM_LOW)
    endtask
endclass

`endif