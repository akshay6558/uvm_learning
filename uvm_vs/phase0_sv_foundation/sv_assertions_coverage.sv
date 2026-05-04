// Practice File: SV Assertions and Coverage
// Objective: Write a concurrent assertion and a basic covergroup

module tb;
    logic clk = 0;
    logic req, ack;
    logic [7:0] addr;

    always #5 clk = ~clk;

    // TODO 1: Write a concurrent assertion checking that if `req` is high,
    // `ack` goes high on the NEXT clock cycle.
    // Name the property `p_req_ack` and the assert `a_req_ack`.

    // TODO 2: Define a covergroup named `cg_addr` triggered on posedge clk.
    // Inside, define a coverpoint for `addr` with three bins:
    // - low: 0 to 50
    // - mid: 51 to 150
    // - high: 151 to 255


    // TODO 3: Instantiate the covergroup


    initial begin
        // Stimulus generation
        req = 0; ack = 0; addr = 0;
        // (Assume testbench logic here)
        #100 $finish;
    end
endmodule
