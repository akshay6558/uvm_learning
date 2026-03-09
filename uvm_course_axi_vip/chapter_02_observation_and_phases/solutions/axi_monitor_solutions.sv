`ifndef AXI_MONITOR_SOLUTIONS_SV
`define AXI_MONITOR_SOLUTIONS_SV

// AXI Monitor
// Passively observes the AXI interface and broadcasts reconstructed transactions
class axi_monitor extends uvm_monitor;
    `uvm_component_utils(axi_monitor)

    // Virtual interface handle
    virtual axi_if vif;

    // TODO 1: Declare a UVM Analysis Port to broadcast the sampled transactions to the scoreboard
    // Use uvm_analysis_port parameterized with axi_seq_item
    uvm_analysis_port#(axi_seq_item) ap;

    // Internal counter for checking
    int num_transactions = 0;

    function new(string name="axi_monitor", uvm_component parent=null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        // TODO 2: Instantiate the analysis port
        ap = new("ap", this);

        // Get virtual interface from config DB
        if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
            `uvm_fatal(get_type_name(), "Failed to get virtual interface from config DB!")
        end
    endfunction

    virtual task run_phase(uvm_phase phase);
        axi_seq_item trans;

        forever begin
            // Wait for AXI Handshake (Valid AND Ready)
            @(posedge vif.clk);
            if (vif.valid && vif.ready) begin
                trans = axi_seq_item::type_id::create("trans");

                // TODO 3: Sample the interface signals into the transaction object
                // trans.addr = vif.addr;
                // etc...
                trans.addr = vif.addr;
                trans.write_enable = vif.write_enable;
                if (trans.write_enable) begin
                    trans.wdata = vif.wdata;
                end else begin
                    trans.rdata = vif.rdata;
                    trans.rresp = vif.rresp;
                end

                num_transactions++;

                // TODO 4: Broadcast the transaction using the analysis port's write() method
                ap.write(trans);

                `uvm_info(get_type_name(), $sformatf("Sampled Transaction: Addr=0x%0h, Data=0x%0h", trans.addr, trans.write_enable ? trans.wdata : trans.rdata), UVM_HIGH)
            end
        end
    endtask

    // TODO 5: Implement the check_phase to verify that at least one transaction was observed
    // Hint: use uvm_phase phase argument, and check the num_transactions counter.
    // If num_transactions == 0, throw a `uvm_error.
    virtual function void check_phase(uvm_phase phase);
        super.check_phase(phase);
        if (num_transactions == 0) begin
            `uvm_error(get_type_name(), "Monitor did not observe ANY transactions!")
        end else begin
            `uvm_info(get_type_name(), $sformatf("Monitor check passed: %0d transactions observed", num_transactions), UVM_LOW)
        end
    endfunction

endclass

`endif