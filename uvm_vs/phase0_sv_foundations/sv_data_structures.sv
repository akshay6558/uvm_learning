// Phase 0: SV Data Structures & Copy Practice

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
  // function Packet copy();
  // endfunction
endclass

module tb;
  // --- Queues ---
  // TODO 2: Declare a queue of integers named `q`.

  // TODO 3: Push the values 10, 20, 30 to the back of the queue.

  // TODO 4: Pop the front value of the queue and print it.


  // --- Associative Arrays (Memory Map) ---
  // TODO 5: Declare an associative array `mem` with `int` values and `int` keys.

  // TODO 6: Write the value 32'hDEADBEEF to address 32'h1000.

  // TODO 7: Check if address 32'h2000 exists in the array using the `.exists()` method.


  // --- Shallow vs Deep Copy ---
  initial begin
    Packet pkt1, pkt2_shallow, pkt2_deep;

    pkt1 = new(100, 1);

    // TODO 8: Perform a Shallow Copy of pkt1 into pkt2_shallow using the `new` operator.

    // TODO 9: Perform a Deep Copy of pkt1 into pkt2_deep using your `copy()` method.

    // Modify the nested object in pkt1
    pkt1.p.id = 99;

    // TODO 10: Print `pkt2_shallow.p.id` and `pkt2_deep.p.id`.
    // Notice how shallow copy was affected by the change to pkt1, but deep copy was isolated.
  end
endmodule
