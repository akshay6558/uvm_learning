// SystemVerilog Assertions Practice File - SOLUTIONS

module sv_assertions_SOLUTIONS (
  input clk,
  input rst_n,
  input valid,
  input ready,
  input [31:0] data
);

  // ---------------------------------------------------------
  // 1. Immediate Assertions
  // ---------------------------------------------------------
  always @(valid) begin
    // TODO 1: Write an immediate assertion to check that when 'valid' is high, 'data' is not 0 (or 'x).
    if (valid) begin
      assert(data !== 32'h0 && data !== 32'hX)
        $info("Valid data detected");
      else
        $error("Data is 0 or X while valid is high");
    end
  end

  // ---------------------------------------------------------
  // 2. Concurrent Assertions
  // ---------------------------------------------------------

  // Property definition
  // TODO 2: Define a property 'p_handshake' that states:
  // If 'valid' is high, then 'ready' must go high within 1 to 3 clock cycles.
  property p_handshake;
    @(posedge clk) disable iff (!rst_n)
    valid |-> ##[1:3] ready;
  endproperty

  // TODO 3: Assert the property 'p_handshake'
  a_handshake: assert property (p_handshake)
               else $error("Handshake timeout: ready not asserted within 3 cycles of valid");

  // TODO 4: Write an assertion directly (without separate property block) to check:
  // If rst_n is low, valid and ready must be 0.
  a_reset_check: assert property (
    @(posedge clk)
    (!rst_n) |-> (valid == 0 && ready == 0)
  ) else $error("Valid or Ready not 0 during reset");

endmodule
