// Practice: SystemVerilog OOP Basics

// 1. Define a base class named `Packet`
// TODO: Add an integer variable `addr`
// TODO: Add an integer variable `data`
// TODO: Create a virtual function `void print()` that displays the addr and data

// 2. Define a derived class named `WritePacket` that extends `Packet`
// TODO: Add a bit variable `write_enable`
// TODO: Override the `print()` function to display addr, data, and write_enable

module tb;
  initial begin
    // 3. Instantiate the classes
    // TODO: Declare handles for `Packet` (name it base_pkt) and `WritePacket` (name it wpkt)
    // TODO: Create an object for `wpkt` using new()

    // 4. Assign values and test polymorphism
    // TODO: Set wpkt's addr to 32'hA000, data to 32'h1234, and write_enable to 1
    // TODO: Assign wpkt to base_pkt (Upcasting)
    // TODO: Call base_pkt.print() - What prints?
  end
endmodule
