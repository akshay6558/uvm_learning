// SystemVerilog Functional Coverage Practice

class packet;
  rand bit [3:0] addr;
  rand bit [1:0] cmd; // 0=NOP, 1=READ, 2=WRITE, 3=ERASE

  // TODO 1: Declare a covergroup named 'cg_packet'
  // 1a. Create a coverpoint for 'addr'
  // 1b. Create a coverpoint for 'cmd'
  // 1c. Create a cross coverage between 'addr' and 'cmd'



  function new();
    // TODO 2: Instantiate the covergroup

  endfunction

  function void post_randomize();
    // TODO 3: Sample the coverage

  endfunction
endclass

module test;
  packet p;

  initial begin
    p = new();

    // Generate 50 random packets
    for(int i=0; i<50; i++) begin
      void'(p.randomize());
    end

    // Print coverage (Simulator dependent, usually works in most tools)
    $display("Coverage: %0f%%", p.cg_packet.get_coverage());
  end
endmodule