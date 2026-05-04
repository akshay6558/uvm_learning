// Solution: SV Assertions and Coverage

module tb;
    logic clk = 0;
    logic req, ack;
    logic [7:0] addr;

    always #5 clk = ~clk;

    // Concurrent assertion
    property p_req_ack;
        @(posedge clk) req |=> ack; // |=> is non-overlapping (next cycle)
    endproperty

    a_req_ack: assert property(p_req_ack)
        else $error("Assertion Failed: req was high but ack did not follow.");

    // Covergroup
    covergroup cg_addr @(posedge clk);
        cp_addr: coverpoint addr {
            bins low  = {[0:50]};
            bins mid  = {[51:150]};
            bins high = {[151:255]};
        }
    endgroup

    // Instantiation
    cg_addr cg_inst;

    initial begin
        cg_inst = new(); // Must instantiate the covergroup

        // Stimulus generation
        req = 0; ack = 0; addr = 0;

        @(posedge clk);
        req = 1; addr = 25; // hit 'low' bin

        @(posedge clk);
        req = 0; ack = 1; addr = 100; // hit 'mid' bin, satisfy assertion

        @(posedge clk);
        ack = 0; addr = 200; // hit 'high' bin

        #20 $finish;
    end
endmodule
