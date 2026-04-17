module sv_oop_practice_SOLUTIONS;

  // ==========================================
  // PART 1: OOP Basics
  // ==========================================

  class packet;
    rand bit [7:0] addr;
    rand bit [31:0] data;

    // SOLUTION 1: Create a custom print() method
    virtual function void print();
      $display("Packet: addr=0x%0h, data=0x%0h", addr, data);
    endfunction

    // SOLUTION 2: Create a virtual copy() method
    virtual function void copy(packet p);
      this.addr = p.addr;
      this.data = p.data;
    endfunction

    // SOLUTION 3: Create a virtual clone() method
    virtual function packet clone();
      packet p = new();
      p.copy(this);
      return p;
    endfunction
  endclass

  class error_packet extends packet;
    rand bit err_flag;

    // SOLUTION 4: Override the print() method
    virtual function void print();
      super.print();
      $display("        err_flag=%0b", err_flag);
    endfunction
  endclass

  // ==========================================
  // PART 2: Data Structures
  // ==========================================

  initial begin
    int val;

    // --- Queues ---
    // SOLUTION 5: Declare a queue
    int fifo[$];

    // SOLUTION 6: Push values
    fifo.push_back(10);
    fifo.push_back(20);
    fifo.push_back(30);

    // SOLUTION 7: Pop front value
    val = fifo.pop_front();
    $display("Popped value: %0d", val);

    // --- Associative Arrays ---
    // SOLUTION 8: Declare associative array
    int memory[string];

    // SOLUTION 9: Add entries
    memory["ADDR_0"] = 100;
    memory["ADDR_1"] = 200;

    // SOLUTION 10: Check exists and print
    if (memory.exists("ADDR_0")) begin
      $display("ADDR_0 exists with value: %0d", memory["ADDR_0"]);
    end

  end

endmodule
