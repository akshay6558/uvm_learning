// -------------------------------------------------------------------
// Practice File: SystemVerilog OOP and Data Structures
// -------------------------------------------------------------------

// 1. Define a base class called 'Packet'
class Packet;
  // TODO 1: Add an integer property called 'id'

  // TODO 2: Create a virtual function called 'print' that displays the ID

endclass

// 2. Define an extended class called 'DataPacket' that inherits from 'Packet'
class DataPacket extends Packet;
  // TODO 3: Add an integer property called 'payload'

  // TODO 4: Override the 'print' function to display both ID and payload

endclass

module tb_oop;
  initial begin
    // TODO 5: Declare handles for BasePacket and DataPacket

    // TODO 6: Create an instance of DataPacket, assign ID = 1, Payload = 100

    // TODO 7: Assign the DataPacket handle to the BasePacket handle (Polymorphism)

    // TODO 8: Call the print() method using the BasePacket handle.
    // Observe which print method gets executed!

    // --- Data Structures ---

    // TODO 9: Declare a Queue of integers called 'my_queue'

    // TODO 10: Push the values 10, 20, 30 to the back of the queue

    // TODO 11: Pop the first value and display it

  end
endmodule
