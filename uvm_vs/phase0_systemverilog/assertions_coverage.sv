// Practice: Assertions and Functional Coverage
// Follow the TODOs to complete the implementation.

module test_assertions_coverage(input clk, input reset, input valid, input [7:0] data);

  // --- SVA (SystemVerilog Assertions) ---

  // TODO 1: Write a concurrent assertion property to check that
  // if 'valid' is high, 'data' is not zero.
  // ...

  // TODO 2: Assert the property above with a name 'assert_valid_data'.
  // ...

  // --- Functional Coverage ---

  // TODO 3: Define a covergroup named 'cg_data' that samples at posedge clk.
  // ...

    // TODO 4: Define a coverpoint for 'valid'
    // ...

    // TODO 5: Define a coverpoint for 'data' with custom bins:
    // bin 'low' for 0 to 63
    // bin 'mid' for 64 to 127
    // bin 'high' for 128 to 255
    // ...

    // TODO 6: Define a cross coverage between the valid and data coverpoints.
    // ...

  // endgroup

  // TODO 7: Instantiate the covergroup and allocate it inside an initial block
  // ...

endmodule
