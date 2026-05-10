module sv_oops_practice;

  // ==========================================
  // EXERCISE 1: Classes and Inheritance
  // ==========================================
  class Packet;
    rand bit [7:0] data;

    // SOLUTION 1:
    virtual function void print();
      $display("Packet Data: %0h", data);
    endfunction
  endclass

  class ErrorPacket extends Packet;
    bit [3:0] error_code;

    // SOLUTION 2:
    virtual function void print();
      super.print();
      $display("Error Code: %0h", error_code);
    endfunction
  endclass


  // ==========================================
  // EXERCISE 2: Copying (Deep Copy)
  // ==========================================
  class Payload;
    int id;
  endclass

  class Container;
    int size;
    Payload p;

    function new();
      p = new();
    endfunction

    // SOLUTION 3: True deep copy
    function void copy(Container rhs);
      this.size = rhs.size;
      this.p = new(); // Create new internal object
      this.p.id = rhs.p.id; // Copy internal properties
    endfunction
  endclass


  // ==========================================
  // EXERCISE 3: Data Structures (Queues & Associative Arrays)
  // ==========================================
  initial begin
    int temp_val;

    // --- Queues ---
    // SOLUTION 4:
    int scoreboard[$];

    // SOLUTION 5:
    scoreboard.push_back(10);
    scoreboard.push_back(20);
    scoreboard.push_back(30);

    // SOLUTION 6:
    temp_val = scoreboard.pop_front();
    $display("Popped value: %0d", temp_val);

    // --- Associative Arrays ---
    // SOLUTION 7:
    int memory_map[string];

    // SOLUTION 8:
    memory_map["STATUS_REG"] = 32'hFF;

    // SOLUTION 9:
    if (memory_map.exists("STATUS_REG")) begin
      $display("STATUS_REG exists in memory map with value: %0h", memory_map["STATUS_REG"]);
    end

  end

endmodule
