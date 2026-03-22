// SystemVerilog OOP & Data Structures Practice - SOLUTION

// ==========================================
// Part 1: Classes & Inheritance
// ==========================================

class Packet;
  int id;

  function new(int init_id);
    this.id = init_id;
  endfunction

  virtual function void display();
    $display("[Packet] ID: %0d", id);
  endfunction
endclass

class DataPacket extends Packet;
  logic [31:0] payload;

  function new(int init_id, logic [31:0] init_payload);
    super.new(init_id);
    this.payload = init_payload;
  endfunction

  virtual function void display();
    super.display(); // Call parent class display
    $display("[DataPacket] Payload: 0x%0h", payload);
  endfunction
endclass

// ==========================================
// Part 2: Data Structures
// ==========================================

module tb_oop_practice_solution;

  initial begin
    // Part 1 Test
    DataPacket dp = new(101, 32'hDEADBEEF);
    $display("\n--- Testing OOP Polymorphism ---");
    dp.display();

    $display("\n--- Testing Data Structures ---");

    // Dynamic Array
    begin
      int dyn_arr[];
      dyn_arr = new[5];
      dyn_arr = '{10, 20, 30, 40, 50};

      $display("Dynamic Array Size: %0d", dyn_arr.size());
      $display("Dynamic Array Element 3: %0d", dyn_arr[2]);
    end

    // Queue
    begin
      int int_queue[$];
      int_queue.push_back(1);
      int_queue.push_back(2);
      int_queue.push_back(3);
      int_queue.push_front(0);

      $display("Queue Last Element Popped: %0d", int_queue.pop_back());
    end

    // Associative Array
    begin
      int mem[int];
      mem[32'h1000] = 8'hAA;
      mem[32'h2000] = 8'hBB;

      if(mem.exists(32'h1000))
        $display("Associative Array [1000]: 0x%0h", mem[32'h1000]);
    end
  end

endmodule
