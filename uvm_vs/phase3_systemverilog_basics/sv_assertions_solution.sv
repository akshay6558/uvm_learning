module sv_assertions_solution(
  input logic clk,
  input logic req,
  input logic ack,
  input logic valid,
  input logic ready
);

  // 1. Immediate Assertions
  always @(posedge clk) begin
    if (!req) begin
      assert (!(valid && ready)) else $error("Invalid handshake state: valid and ready high without req.");
    end
  end

  // 2. Concurrent Sequences
  sequence req_to_ack_seq;
    req ##2 ack;
  endsequence

  // 3. Concurrent Properties
  property p_req_ack;
    @(posedge clk) req |-> req_to_ack_seq;
  endproperty

  // 4. Assertion
  assert property (p_req_ack) else $error("Protocol Violation: Ack did not follow Req in 2 cycles.");

endmodule