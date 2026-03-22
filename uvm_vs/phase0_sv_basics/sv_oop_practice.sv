// SystemVerilog OOP & Data Structures Practice

// ==========================================
// Part 1: Classes & Inheritance
// ==========================================

// TODO 1: Create a base class named 'Packet'
// - Add an integer property 'id'
// - Add a virtual function 'display' that prints the 'id'

// TODO 2: Create a child class 'DataPacket' extending 'Packet'
// - Add a logic [31:0] property 'payload'
// - Override the 'display' function to print both 'id' and 'payload'
// - Call super.display() inside the overridden method

// ==========================================
// Part 2: Data Structures (Dynamic Arrays & Queues)
// ==========================================

module tb_oop_practice;

  initial begin
    // TODO 3: Declare a dynamic array of integers named 'dyn_arr'
    // - Allocate 5 elements
    // - Assign values 10, 20, 30, 40, 50
    // - Print the size of the array and the 3rd element

    // TODO 4: Declare a queue of integers named 'int_queue'
    // - Push the values 1, 2, 3 to the back
    // - Push the value 0 to the front
    // - Pop and print the last element

    // TODO 5: Associative Array
    // - Declare an associative array named 'mem' with int values and int keys
    // - Assign mem[32'h1000] = 8'hAA
    // - Assign mem[32'h2000] = 8'hBB
    // - Check if key 32'h1000 exists and print its value
  end

endmodule
