module sv_assertions_practice(
  input logic clk,
  input logic req,
  input logic ack,
  input logic valid,
  input logic ready
);

  // 1. Immediate Assertions
  always @(posedge clk) begin
    // TODO: Write an immediate assertion checking if 'valid' and 'ready' are not high at the same time if 'req' is low.
    // If they are, report an error "Invalid handshake state".
  end

  // 2. Concurrent Sequences
  // TODO: Define a sequence named 'req_to_ack_seq' that checks:
  // When 'req' is high, 'ack' should be high exactly 2 clock cycles later.

  // 3. Concurrent Properties
  // TODO: Define a property named 'p_req_ack' that uses the sequence above.
  // It should be evaluated at 'posedge clk' and use overlapped implication (req |-> req_to_ack_seq).

  // 4. Assertion
  // TODO: Assert the property 'p_req_ack'. If it fails, report an error "Ack did not follow Req in 2 cycles".

endmodule