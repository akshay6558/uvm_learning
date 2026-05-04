// Practice File: SV OOP Basics
// Objective: Implement a base class and an extended class with virtual methods.

// TODO 1: Create a base class named `packet`
// - Add an integer property `id`
// - Add a string property `name`
// - Add a virtual function `void print()` that displays the id and name
class packet;
    // Your code here
endclass

// TODO 2: Create a derived class `burst_packet` that extends `packet`
// - Add an integer property `burst_len`
// - Override the `print()` function to display id, name, and burst_len
class burst_packet /* extends ... */;
    // Your code here
endclass

module tb;
    initial begin
        packet p;
        burst_packet bp;

        // TODO 3: Instantiate both objects, assign values, and call print()
        // - Observe polymorphism if you assign `bp` to a `packet` handle and call print()

    end
endmodule
