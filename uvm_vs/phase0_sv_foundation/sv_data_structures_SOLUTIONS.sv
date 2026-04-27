// Phase 0: SystemVerilog Data Structures Practice SOLUTIONS
// Topic: Queues, Dynamic Arrays, Associative Arrays

module sv_data_structures_practice;

  // Task 1: Queues
  // TODO: Declare a queue of integers named `my_queue`.
  int my_queue[$];

  // Task 2: Dynamic Arrays
  // TODO: Declare a dynamic array of bytes named `my_dyn_array`.
  byte my_dyn_array[];

  // Task 3: Associative Arrays
  // TODO: Declare an associative array of strings, indexed by integers, named `my_assoc_array`.
  string my_assoc_array[int];

  initial begin
    // --- Queue Operations ---
    // TODO: Push the values 10, 20, 30 to the back of `my_queue`.
    my_queue.push_back(10);
    my_queue.push_back(20);
    my_queue.push_back(30);
    // TODO: Push the value 5 to the front of `my_queue`.
    my_queue.push_front(5);
    // TODO: Pop the front element and print it.
    $display("Popped from front: %0d", my_queue.pop_front());
    // TODO: Insert the value 15 at index 2.
    my_queue.insert(2, 15);

    // --- Dynamic Array Operations ---
    // TODO: Allocate `my_dyn_array` to have 5 elements.
    my_dyn_array = new[5];
    // TODO: Initialize the elements with values 1, 2, 3, 4, 5.
    foreach (my_dyn_array[i]) my_dyn_array[i] = i + 1;
    // TODO: Resize `my_dyn_array` to 10 elements while keeping the old values.
    my_dyn_array = new[10](my_dyn_array);

    // --- Associative Array Operations ---
    // TODO: Add an entry with key 100 and value "First".
    my_assoc_array[100] = "First";
    // TODO: Add an entry with key 200 and value "Second".
    my_assoc_array[200] = "Second";
    // TODO: Check if key 150 exists. If not, print a message.
    if (!my_assoc_array.exists(150)) begin
      $display("Key 150 does not exist.");
    end
    // TODO: Iterate over `my_assoc_array` using a `foreach` loop and print keys and values.
    foreach (my_assoc_array[key]) begin
      $display("Assoc Array[%0d] = %s", key, my_assoc_array[key]);
    end
  end

endmodule
