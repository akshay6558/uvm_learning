module sv_oops_practice;

  // ==========================================
  // Base Class Definition
  // ==========================================
  class base_packet;
    rand bit [7:0] addr;
    rand bit [7:0] data;

    // TODO 1: Create a virtual method named 'display' that prints addr and data
    // Use $display.


  endclass

  // ==========================================
  // Derived Class Definition
  // ==========================================
  class error_packet extends base_packet;
    bit error_flag;

    // TODO 2: Override the 'display' method
    // It should first call the base class display method using 'super'
    // Then print the error_flag.


  endclass

  // ==========================================
  // Execution
  // ==========================================
  initial begin
    base_packet bp;
    error_packet ep;

    // TODO 3: Instantiate both classes


    // TODO 4: Assign some values to ep.addr, ep.data, and ep.error_flag


    // TODO 5: Demonstrate Polymorphism
    // Assign the derived class handle (ep) to the base class handle (bp)
    // Then call bp.display(). It should execute the error_packet's display!


  end

endmodule
