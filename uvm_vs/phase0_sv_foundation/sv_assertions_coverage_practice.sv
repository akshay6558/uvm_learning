module sv_assertions_coverage_practice;

  logic clk;
  logic req;
  logic ack;
  logic [7:0] addr;

  // Clock generation
  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  // ==========================================
  // 1. Assertions (SVA)
  // ==========================================

  // TODO 1: Write a concurrent assertion property
  // Rule: If 'req' goes high, 'ack' MUST go high EXACTLY 2 clock cycles later.
  property req_ack_exact;

  endproperty

  // TODO 2: Assert the property


  // ==========================================
  // 2. Functional Coverage
  // ==========================================

  // TODO 3: Define a covergroup named 'addr_cg' sensitive to posedge clk
  // Inside, define a coverpoint for 'addr' with the following bins:
  // - bin 'low_addr' for range 0 to 63
  // - bin 'mid_addr' for range 64 to 127
  // - bin 'high_addr' for range 128 to 255



  // TODO 4: Instantiate the covergroup


  // Stimulus
  initial begin
    // Instantiate covergroup here (or declare above and new() here)
    // addr_inst = new();

    req = 0; ack = 0; addr = 0;
    @(posedge clk);

    req = 1; addr = 10; // Hit low bin
    @(posedge clk);
    req = 0;

    @(posedge clk);
    ack = 1; // Should pass the assertion!
    addr = 100; // Hit mid bin
    @(posedge clk);
    ack = 0;

    #50 $finish;
  end

endmodule
