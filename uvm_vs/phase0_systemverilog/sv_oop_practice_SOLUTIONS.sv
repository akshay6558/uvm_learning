`timescale 1ns/1ps

module sv_oop_practice_SOLUTIONS;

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
    function void copy(Header rhs);
      this.src_id = rhs.src_id;
      this.dst_id = rhs.dst_id;
    endfunction
  endclass

  class Packet;
    bit [31:0] payload;
    Header hdr;

    function new();
      hdr = new(); // Instantiate nested object
    endfunction

    // TODO 2: Implement a deep copy function for Packet
    function void copy(Packet rhs);
      this.payload = rhs.payload;
      // Important: Deep copy requires copying the nested object
      this.hdr = new();
      this.hdr.copy(rhs.hdr);
    endfunction
  endclass

  // ==========================================
  // Section 2: Data Structures (Queues)
  // ==========================================

  // TODO 3: Declare a Queue of ints named 'scoreboard'
  int scoreboard[$];

  initial begin
    Packet pkt1, pkt2;
    int pop_val;

    pkt1 = new();
    pkt1.payload = 32'hDEADBEEF;
    pkt1.hdr.src_id = 8'hAA;

    // TODO 4: Create pkt2 and deep copy pkt1 into pkt2
    pkt2 = new();
    pkt2.copy(pkt1);

    // TODO 5: Change pkt2.hdr.src_id to 8'hBB.
    pkt2.hdr.src_id = 8'hBB;

    $display("pkt1.hdr.src_id: %h (Expected: aa)", pkt1.hdr.src_id);
    $display("pkt2.hdr.src_id: %h (Expected: bb)", pkt2.hdr.src_id);

    if (pkt1.hdr.src_id == pkt2.hdr.src_id)
        $error("Deep copy failed! Nested handles are shared.");
    else
        $display("Deep copy successful!");

    // TODO 6: Push the value 100 into the back of 'scoreboard' queue
    scoreboard.push_back(100);

    // TODO 7: Pop the value from the front of the queue and print it.
    pop_val = scoreboard.pop_front();
    $display("Popped value: %0d", pop_val);

    $display("Test finished.");
  end

endmodule
