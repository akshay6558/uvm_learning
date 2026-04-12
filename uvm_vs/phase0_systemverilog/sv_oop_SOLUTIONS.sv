// -------------------------------------------------------------------
// Practice File: SystemVerilog OOP and Data Structures (SOLUTIONS)
// -------------------------------------------------------------------

class Packet;
  // TODO 1: Add an integer property called 'id'
  int id;

  // TODO 2: Create a virtual function called 'print' that displays the ID
  virtual function void print();
    $display("Packet ID: %0d", id);
  endfunction
endclass

class DataPacket extends Packet;
  // TODO 3: Add an integer property called 'payload'
  int payload;

  // TODO 4: Override the 'print' function to display both ID and payload
  function void print();
    $display("DataPacket ID: %0d, Payload: %0d", id, payload);
  endfunction
endclass

module tb_oop;
  initial begin
    // TODO 5: Declare handles for BasePacket and DataPacket
    Packet base_pkt;
    DataPacket data_pkt;

    // TODO 6: Create an instance of DataPacket, assign ID = 1, Payload = 100
    data_pkt = new();
    data_pkt.id = 1;
    data_pkt.payload = 100;

    // TODO 7: Assign the DataPacket handle to the BasePacket handle (Polymorphism)
    base_pkt = data_pkt;

    // TODO 8: Call the print() method using the BasePacket handle.
    base_pkt.print(); // Will print from DataPacket due to 'virtual'

    // --- Data Structures ---

    // TODO 9: Declare a Queue of integers called 'my_queue'
    int my_queue[$];

    // TODO 10: Push the values 10, 20, 30 to the back of the queue
    my_queue.push_back(10);
    my_queue.push_back(20);
    my_queue.push_back(30);

    // TODO 11: Pop the first value and display it
    $display("Popped value: %0d", my_queue.pop_front());

  end
endmodule
