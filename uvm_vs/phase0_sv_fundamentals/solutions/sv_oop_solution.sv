// Phase 0: SystemVerilog Fundamentals
// Topic: OOP and Data Structures Solution

class packet;
  // TODO 1: Declare an 8-bit logic variable named 'data'
  logic [7:0] data;

  // TODO 2: Declare an integer variable named 'id'
  int id;

  // TODO 3: Write a custom constructor function (new) that assigns an ID to the packet
  //         and randomizes 'data' (you can just assign a value for now if not randomizing)
  function new(int _id);
    this.id = _id;
    this.data = $urandom_range(0, 255);
  endfunction

  // TODO 4: Write a function to display the packet's ID and data
  function void display();
    $display("Packet ID: %0d, Data: 0x%0h", id, data);
  endfunction
endclass

module sv_oop_solution;
  initial begin
    // TODO 5: Declare a queue of packet handles named 'pkt_q'
    packet pkt_q[$];
    packet p;

    // TODO 6: Inside a loop, create 5 new packet objects,
    //         assigning them IDs 1 through 5, and push them to 'pkt_q'
    for (int i = 1; i <= 5; i++) begin
      p = new(i);
      pkt_q.push_back(p);
    end

    // TODO 7: Iterate through 'pkt_q' and call the display function for each packet
    foreach (pkt_q[i]) begin
      pkt_q[i].display();
    end
  end
endmodule
