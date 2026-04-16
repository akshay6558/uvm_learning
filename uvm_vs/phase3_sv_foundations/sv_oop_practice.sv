module sv_oop_practice;

  // ============================================================================
  // Task 1: Basic Class Implementation
  // ============================================================================

  class Header;
    int id;

    function new(int _id = 0);
      id = _id;
    endfunction

    function void display();
      $display("Header ID: %0d", id);
    endfunction
  endclass

  // TODO 1: Create a class named 'Transaction'
  // - Add an integer property 'data'
  // - Add a handle to the 'Header' class named 'hdr'
  // - Implement a constructor 'new()' that takes a data value and an id.
  //   Inside the constructor, assign 'data' and instantiate the 'hdr' object with the id.
  // - Implement a 'display()' function that prints the data and calls the hdr's display()

  // class Transaction ... (implement here)

  // ============================================================================
  // Task 2: Deep Copy vs Shallow Copy
  // ============================================================================

  // TODO 2: Add a deep copy function to the 'Transaction' class.
  // - Add a 'copy(Transaction rhs)' function to the 'Transaction' class you created above.
  // - It should copy 'data'.
  // - It MUST create a new 'hdr' object and copy the properties of the rhs's hdr to avoid a shared handle.

  // ============================================================================
  // Task 3: Inheritance and Polymorphism
  // ============================================================================

  // TODO 3: Create an 'ErrorTransaction' class that extends 'Transaction'
  // - Add a bit property 'has_error'.
  // - Override the 'display()' method. Make sure the 'display()' method in the base
  //   class 'Transaction' is declared as 'virtual' so polymorphism works.
  // - The overridden display() should print "ERROR DETECTED" if has_error is 1,
  //   then call the base class display using 'super.display()'.

  initial begin
    // --- Test Code (Uncomment to test your implementation) ---

    /*
    Transaction t1, t2;
    ErrorTransaction et1;
    Transaction base_ptr;

    // Test Task 1 & 2: Copying
    $display("--- Testing Deep Copy ---");
    t1 = new(100, 1);

    // Perform a shallow copy (just for demonstration - this is bad for inner objects)
    // t2 = new t1;

    // Perform deep copy using your implementation
    t2 = new(0, 0); // Dummy initialization
    t2.copy(t1);

    t1.hdr.id = 99; // Change original's inner object

    $display("T1 details:"); t1.display();
    $display("T2 details (should NOT have id=99 if deep copy works):"); t2.display();

    // Test Task 3: Polymorphism
    $display("\n--- Testing Polymorphism ---");
    et1 = new(404, 2);
    et1.has_error = 1;

    base_ptr = et1; // Point base handle to derived object

    // This should call ErrorTransaction's display() if virtual was used correctly
    base_ptr.display();
    */
  end

endmodule
