// =========================================================================
// SYSTEMVERILOG OOP PRACTICE
// =========================================================================
// Description: Hands-on exercises covering SystemVerilog Object-Oriented
// Programming concepts (Classes, Inheritance, Polymorphism, Copy, Clone).
// =========================================================================

module tb_oop_practice;

  // -------------------------------------------------------------------------
  // EXERCISE 1: Basic Class and Inheritance
  // -------------------------------------------------------------------------

  // TODO 1: Create a base class named `transaction_base`
  // 1. Add a 32-bit `addr` property.
  // 2. Add a `new` function that sets `addr` to a default value of 0.
  // 3. Add a virtual function `display()` that prints the `addr`.

  // Your code here:



  // TODO 2: Create a derived class named `read_transaction` that extends `transaction_base`
  // 1. Add a 32-bit `data` property.
  // 2. Override the `display()` function. Call `super.display()` and then print `data`.

  // Your code here:



  // -------------------------------------------------------------------------
  // EXERCISE 2: Polymorphism
  // -------------------------------------------------------------------------

  // TODO 3: Implement Polymorphism
  // In the initial block below:
  // 1. Declare a handle for `transaction_base` named `base_h`.
  // 2. Create an instance of `read_transaction` named `read_tx`.
  // 3. Assign `read_tx` to `base_h`.
  // 4. Call `base_h.display()`. (Observe which display method runs).

  // -------------------------------------------------------------------------
  // EXERCISE 3: Shallow vs Deep Copy
  // -------------------------------------------------------------------------

  // TODO 4: Understand Copying
  // Given the class `packet_c` with an internal object `header_c`,
  // Implement a deep `copy` method inside `packet_c`.

  class header_c;
    int id;
    function new(int id_val);
      this.id = id_val;
    endfunction
    function header_c copy();
      header_c c = new(this.id);
      return c;
    endfunction
  endclass

  class packet_c;
    int payload;
    header_c hdr;

    function new(int payload_val, int id_val);
      this.payload = payload_val;
      this.hdr = new(id_val);
    endfunction

    // Implement a `copy()` function that performs a deep copy of `packet_c`.
    // It should return a new `packet_c` object.
    function packet_c copy();
      // Your code here:


    endfunction
  endclass

  // -------------------------------------------------------------------------
  // EXERCISE 4: The Clone Pattern
  // -------------------------------------------------------------------------

  // TODO 5: Implement Clone
  // Implement a `clone()` function in `packet_c` (from EXERCISE 3) that
  // returns a handle of type `packet_c`, utilizing your deep `copy()` function.
  // Hint: clone = create + copy.

  // NOTE: You can add the clone function to the `packet_c` class definition above.

  initial begin
    $display("=== Starting OOP Practice ===");

    // Exercise 2 Execution area


    // Exercise 3 & 4 Execution area
    // Create a packet, clone it, change the original's header ID, and print both to verify deep copy.


    $display("=== End of OOP Practice ===");
  end

endmodule
