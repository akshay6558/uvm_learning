`timescale 1ns/1ps

module sv_oop_practice;

  // ==========================================
  // Section 1: OOP & Copy Mechanisms
  // ==========================================

  class Header;
    bit [7:0] src_id;
    bit [7:0] dst_id;

    function new(bit [7:0] s = 0, bit [7:0] d = 0);
      src_id = s;
      dst_id = d;
    endfunction

    // TODO 1: Implement a custom copy function for Header
    // function void copy(Header rhs);
    // ...
    // endfunction
  endclass

  class Packet;
    bit [31:0] payload;
    Header hdr;

    function new();
      hdr = new(); // Instantiate nested object
    endfunction

    // TODO 2: Implement a deep copy function for Packet
    // Ensure that the nested 'hdr' object is fully copied, not just handle-shared.
    // function void copy(Packet rhs);
    // ...
    // endfunction
  endclass

  // ==========================================
  // Section 2: Data Structures (Queues)
  // ==========================================

  // TODO 3: Declare a Queue of ints named 'scoreboard'

  initial begin
    Packet pkt1, pkt2;
    pkt1 = new();
    pkt1.payload = 32'hDEADBEEF;
    pkt1.hdr.src_id = 8'hAA;

    // TODO 4: Create pkt2 and deep copy pkt1 into pkt2 using your custom copy()

    // TODO 5: Change pkt2.hdr.src_id to 8'hBB.
    // If deep copy worked, pkt1.hdr.src_id should still be 8'hAA.

    // TODO 6: Push the value 100 into the back of 'scoreboard' queue

    // TODO 7: Pop the value from the front of the queue and print it.

    $display("Test finished.");
  end

endmodule
