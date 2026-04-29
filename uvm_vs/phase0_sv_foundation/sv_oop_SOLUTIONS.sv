// SystemVerilog OOP Solutions

// Base class representing a generic packet
class packet;
  rand bit [31:0] addr;
  rand bit [31:0] data;

  // SOLUTION 1: Constraint
  constraint addr_c { addr inside {[32'h1000 : 32'h2000]}; }

  // SOLUTION 2: Virtual print function
  virtual function void print();
    $display("Packet: Addr=%0h, Data=%0h", addr, data);
  endfunction
endclass

// SOLUTION 3: Extended class
class err_packet extends packet;
  bit err_flag;

  function void print();
    super.print();
    $display("        ErrFlag=%0b", err_flag);
  endfunction
endclass

module test_oop;
  initial begin
    packet pkt;
    err_packet epkt;

    // SOLUTION 4: Instantiation and polymorphism
    pkt = new();
    epkt = new();

    epkt.err_flag = 1;

    if(!pkt.randomize()) $error("pkt randomize failed");
    if(!epkt.randomize()) $error("epkt randomize failed");

    $display("--- Base Packet ---");
    pkt.print();

    $display("--- Error Packet ---");
    epkt.print();
  end
endmodule
