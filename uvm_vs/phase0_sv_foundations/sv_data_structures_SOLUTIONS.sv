// Phase 0: SV Data Structures & Copy Practice - SOLUTIONS

class Payload;
  int id;
  function new(int i); id = i; endfunction
endclass

class Packet;
  int addr;
  Payload p; // Object handle inside class

  function new(int a, int id);
    addr = a;
    p = new(id);
  endfunction

  // TODO 1: Implement a `copy()` function for Deep Copy.
  // It should create a new Packet object, copy `addr`, and manually deep-copy the `p` object.
  function Packet copy();
    Packet temp;
    temp = new(this.addr, this.p.id); // Or manually assign temp.p.id = this.p.id
    return temp;
  endfunction
endclass

module tb;
  // --- Queues ---
  // TODO 2: Declare a queue of integers named `q`.
  int q[$];

  initial begin
    // TODO 3: Push the values 10, 20, 30 to the back of the queue.
    q.push_back(10);
    q.push_back(20);
    q.push_back(30);

    // TODO 4: Pop the front value of the queue and print it.
    $display("Popped: %0d", q.pop_front());


    // --- Associative Arrays (Memory Map) ---
    begin
      // TODO 5: Declare an associative array `mem` with `int` values and `int` keys.
      int mem[int];

      // TODO 6: Write the value 32'hDEADBEEF to address 32'h1000.
      mem[32'h1000] = 32'hDEADBEEF;

      // TODO 7: Check if address 32'h2000 exists in the array using the `.exists()` method.
      if (mem.exists(32'h2000))
        $display("Address 0x2000 exists");
      else
        $display("Address 0x2000 does not exist");
    end


    // --- Shallow vs Deep Copy ---
    begin
      Packet pkt1, pkt2_shallow, pkt2_deep;

      pkt1 = new(100, 1);

      // TODO 8: Perform a Shallow Copy of pkt1 into pkt2_shallow using the `new` operator.
      pkt2_shallow = new pkt1;

      // TODO 9: Perform a Deep Copy of pkt1 into pkt2_deep using your `copy()` method.
      pkt2_deep = pkt1.copy();

      // Modify the nested object in pkt1
      pkt1.p.id = 99;

      // TODO 10: Print `pkt2_shallow.p.id` and `pkt2_deep.p.id`.
      // Notice how shallow copy was affected by the change to pkt1, but deep copy was isolated.
      $display("Shallow Copy ID: %0d (Affected by pkt1)", pkt2_shallow.p.id); // Will be 99
      $display("Deep Copy ID: %0d (Isolated)", pkt2_deep.p.id); // Will be 1
    end
  end
endmodule
