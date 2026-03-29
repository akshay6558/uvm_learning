// =========================================================================
// SYSTEMVERILOG OOP SOLUTIONS
// =========================================================================
// Description: Solutions for the OOP practice exercises covering classes,
// inheritance, polymorphism, copy, and clone.
// =========================================================================

module tb_oop_solution;

  // -------------------------------------------------------------------------
  // EXERCISE 1: Basic Class and Inheritance
  // -------------------------------------------------------------------------

  // SOLUTION 1: Create base class
  class transaction_base;
    bit [31:0] addr;

    function new();
      this.addr = 0;
    endfunction

    virtual function void display();
      $display("[BASE] Address: %0h", addr);
    endfunction
  endclass

  // SOLUTION 2: Create derived class
  class read_transaction extends transaction_base;
    bit [31:0] data;

    function new();
      super.new();
      this.data = 32'hDEADBEEF; // Default example value
    endfunction

    virtual function void display();
      super.display();
      $display("[DERIVED] Data: %0h", data);
    endfunction
  endclass

  // -------------------------------------------------------------------------
  // EXERCISE 3 & 4: Shallow vs Deep Copy & The Clone Pattern
  // -------------------------------------------------------------------------

  // SOLUTION 4 & 5: Understand Copying and Clone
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

    // Solution 4: Deep Copy Implementation
    virtual function packet_c copy();
      packet_c p = new(this.payload, this.hdr.id); // Or call new(0,0) and manually copy fields
      p.hdr = this.hdr.copy(); // Deep copy of the internal object
      return p;
    endfunction

    // Solution 5: Clone Implementation (Create + Copy)
    virtual function packet_c clone();
      packet_c p = this.copy();
      return p;
    endfunction

    virtual function void display(string name="Packet");
      $display("[%s] Payload: %0d, Header ID: %0d", name, payload, hdr.id);
    endfunction
  endclass

  initial begin
    $display("=== Starting OOP Practice ===");

    // -----------------------------------------------------------------------
    // SOLUTION 3: Polymorphism Execution
    // -----------------------------------------------------------------------
    begin
      transaction_base base_h;
      read_transaction read_tx;

      read_tx = new();
      read_tx.addr = 32'h1000;

      base_h = read_tx; // Assigning derived handle to base handle

      $display("Calling display via base handle (Polymorphism):");
      base_h.display(); // Since display is virtual, derived display runs!
    end

    // -----------------------------------------------------------------------
    // Execution of Copy and Clone
    // -----------------------------------------------------------------------
    begin
      packet_c pkt1, pkt2;

      pkt1 = new(100, 1);

      // Using clone function to create a deep copy
      pkt2 = pkt1.clone();

      $display("\nBefore Modification:");
      pkt1.display("Pkt1");
      pkt2.display("Pkt2");

      // Modifying original packet to verify deep copy
      pkt1.hdr.id = 99;
      pkt1.payload = 999;

      $display("\nAfter Modification of Pkt1 (Pkt2 should remain unchanged):");
      pkt1.display("Pkt1");
      pkt2.display("Pkt2");
    end

    $display("=== End of OOP Practice ===");
  end

endmodule
