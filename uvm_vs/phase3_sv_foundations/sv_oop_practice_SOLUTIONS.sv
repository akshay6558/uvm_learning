module sv_oop_practice_SOLUTIONS;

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

  // SOLUTION 1 & 2: Transaction class with Deep Copy
  class Transaction;
    int data;
    Header hdr;

    function new(int _data = 0, int _id = 0);
      data = _data;
      hdr = new(_id);
    endfunction

    // Must be virtual for Task 3 to work!
    virtual function void display();
      $display("Transaction Data: %0d", data);
      hdr.display();
    endfunction

    // SOLUTION 2: Deep Copy
    function void copy(Transaction rhs);
        this.data = rhs.data;
        // MUST allocate a new inner object to avoid sharing handles
        this.hdr = new();
        this.hdr.id = rhs.hdr.id;
    endfunction
  endclass

  // ============================================================================
  // Task 3: Inheritance and Polymorphism
  // ============================================================================

  // SOLUTION 3: ErrorTransaction
  class ErrorTransaction extends Transaction;
    bit has_error;

    function new(int _data = 0, int _id = 0);
        super.new(_data, _id);
    endfunction

    // Override display
    virtual function void display();
      if (has_error)
        $display(">>> ERROR DETECTED <<<");
      // Call base class display
      super.display();
    endfunction
  endclass

  initial begin
    Transaction t1, t2;
    ErrorTransaction et1;
    Transaction base_ptr;

    $display("--- Testing Deep Copy ---");
    t1 = new(100, 1);

    t2 = new(0, 0);
    t2.copy(t1);

    t1.hdr.id = 99; // Change original's inner object

    $display("T1 details:"); t1.display();
    // T2 should have ID 1, not 99, because of deep copy.
    $display("T2 details (should NOT have id=99):"); t2.display();

    $display("\n--- Testing Polymorphism ---");
    et1 = new(404, 2);
    et1.has_error = 1;

    base_ptr = et1;

    // Will print ERROR DETECTED because display() is virtual in Transaction
    base_ptr.display();
  end

endmodule
