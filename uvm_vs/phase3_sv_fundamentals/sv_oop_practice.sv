// sv_oop_practice.sv

module sv_oop_practice;

  // ==========================================
  // TODO 1: Create a base class 'packet'
  // - Add a random 32-bit property 'addr'
  // - Add a string property 'name'
  // - Add a virtual function 'display()' that prints the name and addr
  // ==========================================

  // class packet;
  //   // your code here
  // endclass

  // ==========================================
  // TODO 2: Create a subclass 'error_packet' extending 'packet'
  // - Add a random bit property 'err_flag'
  // - Override the 'display()' function to print the name, addr AND err_flag
  //   (Hint: use super.display() to print the base class properties)
  // ==========================================

  // class error_packet extends packet;
  //   // your code here
  // endclass

  initial begin
    // ==========================================
    // TODO 3: Instantiate and test Polymorphism
    // - Declare a handle for 'packet' called 'pkt_h'
    // - Declare a handle for 'error_packet' called 'err_pkt_h'
    // - Create an object of 'error_packet' and assign it to 'err_pkt_h'
    // - Assign 'pkt_h' to point to the 'err_pkt_h' object
    // - Randomize the object
    // - Set the name property to "My Error Packet"
    // - Call 'pkt_h.display()'
    // - Observe which display function is executed (due to polymorphism)
    // ==========================================

    // your code here

  end

endmodule
