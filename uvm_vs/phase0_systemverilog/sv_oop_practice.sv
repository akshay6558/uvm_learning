// SystemVerilog OOP & Data Structures Practice

// ==========================================
// Part 1: Classes, Inheritance, Polymorphism
// ==========================================

// TODO 1: Create a base class called 'Packet'
// - Add an integer property 'id'
// - Add a virtual function 'display()' that prints "Packet ID: [id]"


// TODO 2: Create a derived class called 'ErrorPacket' that extends 'Packet'
// - Add a string property 'error_msg'
// - Override the 'display()' function to print "ErrorPacket ID: [id], Msg: [error_msg]"


// ==========================================
// Part 2: Copying (Shallow vs Deep)
// ==========================================

class Header;
  int address;

  function new(int addr = 0);
    address = addr;
  endfunction

  // TODO 3: Implement a copy function for Header
  // function void copy(Header rhs);

endclass

class Transaction;
  int data;
  Header hdr;

  function new();
    hdr = new();
  endfunction

  // TODO 4: Implement a deep copy function for Transaction
  // function void copy(Transaction rhs);

endclass

// ==========================================
// Part 3: Data Structures (Queues & Associative Arrays)
// ==========================================

module sv_oop_practice_tb;

  initial begin
    // --- OOP Polymorphism Test ---
    Packet p;
    ErrorPacket ep;

    ep = new();
    // TODO 5: Set ep.id to 5 and ep.error_msg to "CRC Error"

    // TODO 6: Assign ep to the base class handle 'p' and call p.display()
    // Observe which display method is called.

    // --- Copying Test ---
    Transaction t1, t2, t3;

    t1 = new();
    t1.data = 100;
    t1.hdr.address = 32'hAABB;

    // TODO 7: Perform a shallow copy of t1 into t2


    t3 = new();
    // TODO 8: Perform a deep copy of t1 into t3 using your copy() method


    // Modify t1 to verify copies
    t1.data = 200;
    t1.hdr.address = 32'hFFFF;

    // If shallow copy is correct, t2.hdr.address should be FFFF
    // If deep copy is correct, t3.hdr.address should still be AABB
    $display("t2 address (Shallow): %0h", t2.hdr.address);
    $display("t3 address (Deep): %0h", t3.hdr.address);

    // --- Data Structures Test ---

    // TODO 9: Declare a queue of integers called 'my_queue'


    // TODO 10: Push the values 10, 20, 30 to the back of the queue


    // TODO 11: Pop the front value and print it


    // TODO 12: Declare an associative array of strings indexed by integer called 'my_map'


    // TODO 13: Assign the string "Hello" to index 5, and "World" to index 10


    // TODO 14: Check if index 5 exists and print its value


  end
endmodule
