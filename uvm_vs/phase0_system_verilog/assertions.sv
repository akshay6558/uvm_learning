// SystemVerilog Assertions Practice

module test;
  bit clk;
  bit req;
  bit gnt;

  // Clock generation
  always #5 clk = ~clk;

  // 1. Immediate Assertion
  // TODO 1: Create a function check_grant(r, g)
  // Use an immediate assertion to check that if g is 1, r must also be 1.
  function void check_grant(bit r, bit g);

  endfunction


  // 2. Concurrent Assertions (SVA)

  // TODO 2: Write a concurrent property named p_req_gnt
  // If req goes high, gnt must go high 1 to 3 clock cycles later.
  property p_req_gnt;

  endproperty

  // TODO 3: Assert the property p_req_gnt
  // Add a pass message ("Gnt received!") and fail message ("Gnt timeout!")


  initial begin
    clk = 0; req = 0; gnt = 0;

    // Immediate assertion test
    check_grant(1, 1); // Should pass
    check_grant(0, 1); // Should fail

    // SVA Test sequence
    @(posedge clk);
    req = 1;

    @(posedge clk);
    req = 0;

    @(posedge clk);
    gnt = 1; // Grant comes 2 cycles after req (Should pass)

    @(posedge clk);
    gnt = 0;

    #100 $finish;
  end
endmodule