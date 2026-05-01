// SystemVerilog Assertions Solutions

module test;
  bit clk;
  bit req;
  bit gnt;

  // Clock generation
  always #5 clk = ~clk;

  // 1. Immediate Assertion
  // TODO 1: Create a function check_grant(r, g)
  function void check_grant(bit r, bit g);
    assert (g -> r) else $error("Immediate Assert Failed: Grant without Request!");
  endfunction


  // 2. Concurrent Assertions (SVA)

  // TODO 2: Write a concurrent property named p_req_gnt
  property p_req_gnt;
    @(posedge clk) req |-> ##[1:3] gnt;
  endproperty

  // TODO 3: Assert the property p_req_gnt
  assert property (p_req_gnt)
    $info("SVA Pass: Gnt received!");
  else
    $error("SVA Fail: Gnt timeout!");

  initial begin
    clk = 0; req = 0; gnt = 0;

    // Immediate assertion test
    check_grant(1, 1); // Should pass
    // check_grant(0, 1); // Uncomment to see failure!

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