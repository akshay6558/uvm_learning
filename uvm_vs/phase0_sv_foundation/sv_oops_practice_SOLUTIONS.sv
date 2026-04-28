module sv_oops_practice_SOLUTIONS;

  // ==========================================
  // Base Class Definition
  // ==========================================
  class base_packet;
    rand bit [7:0] addr;
    rand bit [7:0] data;

    // TODO 1: Create a virtual method named 'display' that prints addr and data
    virtual function void display();
      $display("[BASE] Addr: %0h, Data: %0h", addr, data);
    endfunction

  endclass

  // ==========================================
  // Derived Class Definition
  // ==========================================
  class error_packet extends base_packet;
    bit error_flag;

    // TODO 2: Override the 'display' method
    virtual function void display();
      super.display(); // Call base class display
      $display("[ERROR_PKT] Error Flag: %0b", error_flag);
    endfunction

  endclass

  // ==========================================
  // Execution
  // ==========================================
  initial begin
    base_packet bp;
    error_packet ep;

    // TODO 3: Instantiate both classes
    bp = new();
    ep = new();

    // TODO 4: Assign some values to ep.addr, ep.data, and ep.error_flag
    ep.addr = 8'hA1;
    ep.data = 8'hFF;
    ep.error_flag = 1'b1;

    // TODO 5: Demonstrate Polymorphism
    // Assign the derived class handle (ep) to the base class handle (bp)
    bp = ep;

    // Call bp.display(). It executes the error_packet's display because of the 'virtual' keyword!
    $display("--- Calling bp.display() ---");
    bp.display();

  end

endmodule
