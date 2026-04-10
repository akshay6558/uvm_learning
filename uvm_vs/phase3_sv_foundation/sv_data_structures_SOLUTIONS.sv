// sv_data_structures_SOLUTIONS.sv
// Solution file for SystemVerilog Data Structures

module tb;
  initial begin
    // ==========================================
    // Dynamic Arrays
    // ==========================================
    // TODO 1: Declare a dynamic array of integers named 'd_arr'
    int d_arr[];

    // TODO 2: Allocate memory for 5 elements
    d_arr = new[5];

    // TODO 3: Initialize the array with values 10, 20, 30, 40, 50 using an assignment pattern
    d_arr = '{10, 20, 30, 40, 50};


    // ==========================================
    // Associative Arrays
    // ==========================================
    // TODO 4: Declare an associative array named 'assoc_arr' that stores strings and uses integer keys
    string assoc_arr[int];

    // TODO 5: Add the following entries: Key=32'hAABB -> Value="PacketA", Key=32'hCCDD -> Value="PacketB"
    assoc_arr[32'hAABB] = "PacketA";
    assoc_arr[32'hCCDD] = "PacketB";

    // TODO 6: Check if key 32'hAABB exists and print its value if it does
    if (assoc_arr.exists(32'hAABB)) begin
      $display("Value at 32'hAABB: %s", assoc_arr[32'hAABB]);
    end

    // ==========================================
    // Queues and Array Methods
    // ==========================================
    // TODO 7: Declare a queue of integers named 'q'
    int q[$];
    int res_q[$];
    int val;

    // TODO 8: Push the values 5, 1, 9, 3 into the back of the queue
    q.push_back(5);
    q.push_back(1);
    q.push_back(9);
    q.push_back(3);

    // TODO 9: Pop the front element and print it
    val = q.pop_front();
    $display("Popped value: %0d", val);

    // TODO 10: Sort the remaining queue in ascending order
    q.sort();

    // TODO 11: Find all elements greater than 4 and store them in a new queue named 'res_q'
    res_q = q.find(x) with (x > 4);

  end
endmodule
