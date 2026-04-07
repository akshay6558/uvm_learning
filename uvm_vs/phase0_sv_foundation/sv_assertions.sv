// SystemVerilog Assertions Practice File
// Complete the TODOs to practice immediate and concurrent assertions.

module sv_assertions (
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
    // Use $info on success and $error on failure.

  end

  // ---------------------------------------------------------
  // 2. Concurrent Assertions
  // ---------------------------------------------------------

  // Property definition
  // TODO 2: Define a property 'p_handshake' that states:
  // If 'valid' is high, then 'ready' must go high within 1 to 3 clock cycles.
  // property p_handshake;
  //   ...
  // endproperty

  // TODO 3: Assert the property 'p_handshake'
  // assert property (...);

  // TODO 4: Write an assertion directly (without separate property block) to check:
  // If rst_n is low, valid and ready must be 0.
  // assert property (...);

endmodule
