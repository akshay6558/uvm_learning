// SystemVerilog Data Structures Practice File - SOLUTIONS

module sv_data_structures_SOLUTIONS;

  initial begin
    // ---------------------------------------------------------
    // 1. Queues
    // ---------------------------------------------------------
    // TODO 1: Declare a queue of integers named 'my_queue'
    int my_queue[$];
    int popped_val;

    // TODO 2: Push the values 10, 20, 30 to the back of the queue
    my_queue.push_back(10);
    my_queue.push_back(20);
    my_queue.push_back(30);

    // TODO 3: Push the value 5 to the front of the queue
    my_queue.push_front(5);

    // TODO 4: Pop the first element and display it
    popped_val = my_queue.pop_front();
    $display("Popped value from front: %0d", popped_val);

    // TODO 5: Iterate through the queue and display remaining elements
    $display("Queue contents:");
    foreach(my_queue[i]) begin
      $display("  my_queue[%0d] = %0d", i, my_queue[i]);
    end


    // ---------------------------------------------------------
    // 2. Dynamic Arrays
    // ---------------------------------------------------------
    // TODO 6: Declare a dynamic array of bytes named 'dyn_array'
    byte dyn_array[];

    // TODO 7: Allocate memory for 5 elements
    dyn_array = new[5];

    // TODO 8: Initialize the array with values 1, 2, 3, 4, 5
    foreach(dyn_array[i]) dyn_array[i] = i + 1;

    // TODO 9: Resize the array to 10 elements while keeping the old values
    dyn_array = new[10](dyn_array);

    // TODO 10: Display the size of the array and its contents
    $display("Dynamic Array size: %0d", dyn_array.size());
    foreach(dyn_array[i]) begin
      $display("  dyn_array[%0d] = %0d", i, dyn_array[i]);
    end


    // ---------------------------------------------------------
    // 3. Associative Arrays
    // ---------------------------------------------------------
    // TODO 11: Declare an associative array of strings indexed by strings named 'memory_map'
    string memory_map[string];

    // TODO 12: Add the following key-value pairs:
    // "0x0000" -> "CTRL_REG"
    // "0x0004" -> "STATUS_REG"
    // "0x0008" -> "DATA_REG"
    memory_map["0x0000"] = "CTRL_REG";
    memory_map["0x0004"] = "STATUS_REG";
    memory_map["0x0008"] = "DATA_REG";

    // TODO 13: Check if the key "0x0004" exists, and if so, display its value
    if (memory_map.exists("0x0004")) begin
      $display("Key 0x0004 exists. Value: %s", memory_map["0x0004"]);
    end

    // TODO 14: Use a foreach loop to display all keys and values in the associative array
    $display("Memory Map Contents:");
    foreach(memory_map[key]) begin
      $display("  Key: %s -> Value: %s", key, memory_map[key]);
    end

  end

endmodule
