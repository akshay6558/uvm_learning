// sv_copy_clone.sv

// ==========================================
// Copy, Clone, and Data Structures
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
  // - It should copy the `id`
  // - It should allocate a new `payload` object and copy its `data`
endclass

module test_copy_clone;
  initial begin
    packet p1, p2, p3;

    p1 = new();
    p1.id = 10;
    p1.pld.data = 100;

    // TODO 2: Perform a shallow copy from p1 to p2

    // TODO 3: Perform a deep copy from p1 to p3 using your custom function

    // TODO 4: Change p1.pld.data to 200. Print the data values of p1, p2, and p3.
    // Notice how p2 is affected (shallow copy points to same payload), but p3 is not.
  end
endmodule


// --- Data Structures ---
module test_data_structures;
  initial begin
    // TODO 5: Create a queue of integers named `my_queue`

    // TODO 6: Push elements 10, 20, 30 to the back of the queue

    // TODO 7: Pop the front element and print it

    // TODO 8: Create an associative array of integers, indexed by strings (`my_assoc_array`)

    // TODO 9: Assign the value 100 to index "apple" and 200 to index "banana"

    // TODO 10: Check if index "apple" exists using the `exists()` method and print a message
  end
endmodule
