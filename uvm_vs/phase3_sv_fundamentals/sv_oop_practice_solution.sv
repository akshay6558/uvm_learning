// sv_oop_practice_solution.sv

module sv_oop_practice_solution;

  // ==========================================
  // TODO 1: Create a base class 'packet'
  // - Add a random 32-bit property 'addr'
  // - Add a string property 'name'
  // - Add a virtual function 'display()' that prints the name and addr
  // ==========================================

  class packet;
    rand bit [31:0] addr;
    string name;

    virtual function void display();
      $display("Packet: %s | Addr: %0h", name, addr);
    endfunction
  endclass

  // ==========================================
  // TODO 2: Create a subclass 'error_packet' extending 'packet'
  // - Add a random bit property 'err_flag'
  // - Override the 'display()' function to print the name, addr AND err_flag
  //   (Hint: use super.display() to print the base class properties)
  // ==========================================

  class error_packet extends packet;
    rand bit err_flag;

    virtual function void display();
      super.display(); // Calls the base class display function
      $display("       Error Flag: %0b", err_flag);
    endfunction
  endclass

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

    packet pkt_h;
    error_packet err_pkt_h;

    // Create the object and assign the child handle
    err_pkt_h = new();

    // The parent handle points to the child object (Polymorphism)
    pkt_h = err_pkt_h;

    // Randomize the object
    assert(err_pkt_h.randomize());

    // Set properties
    err_pkt_h.name = "My Error Packet";

    // Call display via the parent handle. Because display() is virtual in the base class,
    // it will dynamically resolve to the child class's display() method.
    pkt_h.display();

  end

endmodule