// Practice: Copying and Cloning Objects
// Goal: Understand the difference between shallow copy, deep copy, and UVM clone

class payload_obj;
  rand bit [7:0] data_bytes[];

  function new();
    data_bytes = new[4]; // Default 4 bytes
  endfunction

  // Custom deep copy method
  function void do_copy(payload_obj rhs);
    this.data_bytes = new[rhs.data_bytes.size()](rhs.data_bytes);
  endfunction
endclass

class axi_packet;
  rand bit [31:0] addr;
  payload_obj     payload; // Nested object handle

  function new();
    payload = new();
  endfunction

  // Custom deep copy method for the packet
  function void do_copy(axi_packet rhs);
    this.addr = rhs.addr;
    // TODO 1: Perform a deep copy of the nested 'payload' object
    // Hint: Don't just do 'this.payload = rhs.payload;' (that's a shallow copy!)
    // Your code here:

  endfunction
endclass

module test_copy;
  initial begin
    axi_packet pkt1, pkt2, pkt3;

    // Setup pkt1
    pkt1 = new();
    pkt1.addr = 32'h1000;
    pkt1.payload.data_bytes[0] = 8'hAA;

    // --- 1. Shallow Copy ---
    // TODO 2: Perform a shallow copy of pkt1 into pkt2
    // Your code here:


    // Change pkt2's payload data
    pkt2.payload.data_bytes[0] = 8'hBB;

    // Notice that pkt1.payload.data_bytes[0] is ALSO 8'hBB now!
    $display("After Shallow Copy edit: pkt1 data[0] = %0h", pkt1.payload.data_bytes[0]);

    // --- 2. Deep Copy ---
    // Reset pkt1
    pkt1.payload.data_bytes[0] = 8'hAA;

    // TODO 3: Create a new instance for pkt3 and perform a deep copy from pkt1
    // Your code here:


    // Change pkt3's payload data
    pkt3.payload.data_bytes[0] = 8'hCC;

    // Notice that pkt1.payload.data_bytes[0] is STILL 8'hAA!
    $display("After Deep Copy edit: pkt1 data[0] = %0h", pkt1.payload.data_bytes[0]);
  end
endmodule
