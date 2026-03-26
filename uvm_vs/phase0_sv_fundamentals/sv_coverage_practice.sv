// SV Assertions & Coverage Practice
// Goal: Write simple concurrent assertions and covergroups

interface AXI_IF(input logic clk);
  logic req;
  logic ack;
  logic [31:0] addr;
  logic write_en;

  // TODO 1: Write a concurrent assertion checking that if `req` goes high,
  // `ack` must go high between 1 and 3 clock cycles later.


  // TODO 2: Bind the property to an assert statement. Display an error "ACK Timeout" if it fails.

endinterface

class Monitor;
  virtual AXI_IF vif;

  // TODO 3: Create a covergroup named `cg_axi` that triggers on `posedge vif.clk`
  // Add a coverpoint for `vif.write_en` with two bins: read=0 and write=1
  // Add a coverpoint for `vif.addr` with bins for lower half (0 to 32'h7FFF_FFFF) and upper half (32'h8000_0000 to 32'hFFFF_FFFF)
  // Create a cross coverage between write_en and addr


  // TODO 4: Instantiate the covergroup in the constructor `new()`.
  // Pass `virtual AXI_IF _vif` as an argument to safely instantiate the covergroup.

endclass

module testbench;
  logic clk = 0;
  always #5 clk = ~clk;

  AXI_IF axi_if(clk);
  Monitor mon;

  initial begin
    mon = new(axi_if);

    // Simulate some traffic...
    @(posedge clk);
    axi_if.req = 1;
    axi_if.write_en = 1;
    axi_if.addr = 32'h1000;

    @(posedge clk);
    axi_if.req = 0;

    @(posedge clk);
    axi_if.ack = 1;

    @(posedge clk);
    axi_if.ack = 0;

    // Check coverage report (usually done in simulator logs)
    #50 $finish;
  end
endmodule
