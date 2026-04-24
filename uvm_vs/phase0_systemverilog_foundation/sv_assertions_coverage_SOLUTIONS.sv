`timescale 1ns/1ps

module sv_assertions_coverage(input clk, input reset);

  // =========================================================================
  // TOPIC 1: Assertions
  // =========================================================================

  bit req, grant;

  // SOLUTION 1
  property req_grant_prop;
    @(posedge clk) disable iff (reset)
    req |-> ##[1:3] grant;
  endproperty

  assert_grant: assert property(req_grant_prop)
    else $error("Grant not received within 1-3 cycles of request");

  // =========================================================================
  // TOPIC 2: Functional Coverage
  // =========================================================================

  bit [2:0] state;
  bit [1:0] cmd; // 00: Read, 01: Write, 10: Idle, 11: Reset

  // SOLUTION 2
  covergroup cg_axi @(posedge clk);
    cp_state: coverpoint state {
      bins IDLE = {0};
      bins ACTIVE = {[1:5]};
      bins ERROR = {6, 7};
    }
    cp_cmd: coverpoint cmd;

    cx_state_cmd: cross cp_state, cp_cmd;
  endgroup

  // Instantiate the covergroup
  cg_axi cg_inst = new();

  initial begin
    // Stimulus here to test...
  end

endmodule
