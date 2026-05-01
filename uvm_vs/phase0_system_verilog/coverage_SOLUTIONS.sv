// SystemVerilog Functional Coverage Solutions

class packet;
  rand bit [3:0] addr;
  rand bit [1:0] cmd; // 0=NOP, 1=READ, 2=WRITE, 3=ERASE

  // TODO 1: Declare a covergroup named 'cg_packet'
  covergroup cg_packet;
    // 1a. Create a coverpoint for 'addr'
    cp_addr: coverpoint addr {
      bins low = {[0:7]};
      bins high = {[8:15]};
    }

    // 1b. Create a coverpoint for 'cmd'
    cp_cmd: coverpoint cmd {
      bins NOP = {0};
      bins READ = {1};
      bins WRITE = {2};
      bins ERASE = {3};
    }

    // 1c. Create a cross coverage between 'addr' and 'cmd'
    cross_addr_cmd: cross cp_addr, cp_cmd;
  endgroup

  function new();
    // TODO 2: Instantiate the covergroup
    cg_packet = new();
  endfunction

  function void post_randomize();
    // TODO 3: Sample the coverage
    cg_packet.sample();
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

    // Print coverage
    $display("Coverage: %0f%%", p.cg_packet.get_inst_coverage());
  end
endmodule