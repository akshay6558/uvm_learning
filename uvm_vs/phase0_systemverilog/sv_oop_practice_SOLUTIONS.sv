// SOLUTIONS: SystemVerilog OOP Basics

// 1. Define a base class named `Packet`
class Packet;
  int addr;
  int data;

  virtual function void print();
    $display("Packet: addr=0x%0h, data=0x%0h", addr, data);
  endfunction
endclass

// 2. Define a derived class named `WritePacket` that extends `Packet`
class WritePacket extends Packet;
  bit write_enable;

  function void print();
    $display("WritePacket: addr=0x%0h, data=0x%0h, WE=%0b", addr, data, write_enable);
  endfunction
endclass

module tb;
  initial begin
    // 3. Instantiate the classes
    Packet base_pkt;
    WritePacket wpkt;

    wpkt = new();

    // 4. Assign values and test polymorphism
    wpkt.addr = 32'hA000;
    wpkt.data = 32'h1234;
    wpkt.write_enable = 1;

    base_pkt = wpkt; // Upcasting

    // Will print the WritePacket version because print() is virtual
    base_pkt.print();
  end
endmodule
