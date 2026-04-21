// sv_copy_clone_SOLUTIONS.sv

// ==========================================
// Copy, Clone, and Data Structures - SOLUTIONS
// ==========================================

// --- Copy and Clone ---

class payload;
  int data;
endclass

class packet;
  int id;
  payload pld;

  function new();
    pld = new();
  endfunction

  // TODO 1: Implement a custom deep copy function returning a `packet`
  function packet deep_copy();
    packet copy_pkt = new();
    copy_pkt.id = this.id;
    // Deep copy: allocate new object and copy internal properties
    copy_pkt.pld.data = this.pld.data;
    return copy_pkt;
  endfunction
endclass

module test_copy_clone;
  initial begin
    packet p1, p2, p3;

    p1 = new();
    p1.id = 10;
    p1.pld.data = 100;

    // TODO 2: Perform a shallow copy from p1 to p2
    p2 = new p1;

    // TODO 3: Perform a deep copy from p1 to p3 using your custom function
    p3 = p1.deep_copy();

    // TODO 4: Change p1.pld.data to 200. Print the data values of p1, p2, and p3.
    p1.pld.data = 200;

    $display("P1 Data: %0d", p1.pld.data); // 200
    $display("P2 Data: %0d", p2.pld.data); // 200 (Shallow copy, same payload handle)
    $display("P3 Data: %0d", p3.pld.data); // 100 (Deep copy, independent payload)
  end
endmodule


// --- Data Structures ---
module test_data_structures;
  initial begin
    // TODO 5: Create a queue of integers named `my_queue`
    int my_queue[$];

    // TODO 6: Push elements 10, 20, 30 to the back of the queue
    my_queue.push_back(10);
    my_queue.push_back(20);
    my_queue.push_back(30);

    // TODO 7: Pop the front element and print it
    begin
      int val = my_queue.pop_front();
      $display("Popped from queue: %0d", val);
    end

    // TODO 8: Create an associative array of integers, indexed by strings (`my_assoc_array`)
    int my_assoc_array[string];

    // TODO 9: Assign the value 100 to index "apple" and 200 to index "banana"
    my_assoc_array["apple"] = 100;
    my_assoc_array["banana"] = 200;

    // TODO 10: Check if index "apple" exists using the `exists()` method and print a message
    if (my_assoc_array.exists("apple")) begin
      $display("Apple exists with value: %0d", my_assoc_array["apple"]);
    end
  end
endmodule
