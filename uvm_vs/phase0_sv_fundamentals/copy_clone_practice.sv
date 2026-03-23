// Phase 0: SystemVerilog Copy/Clone Practice
// Goal: Understand handles, assignment, shallow copy, and deep copy

class payload;
  rand bit [31:0] data[];
  int size;

  function new(int sz);
    size = sz;
    data = new[size];
  endfunction

  function void fill_random();
    foreach(data[i]) data[i] = $urandom;
  endfunction

  function void print();
    $display("Payload size %0d: %p", size, data);
  endfunction
endclass

class transaction;
  rand int id;
  payload p_load;

  function new(int id_val, int p_size);
    id = id_val;
    p_load = new(p_size);
  endfunction

  // Custom Deep Copy Function
  function void deep_copy(transaction rhs);
    // TODO 1: Implement a deep copy of 'rhs' into 'this' object

  endfunction

  function void print();
    $display("Transaction ID: %0d", id);
    p_load.print();
  endfunction
endclass

module test_copy;

  transaction t1, t2, t3, t4;

  initial begin
    t1 = new(100, 5);
    t1.p_load.fill_random();

    $display("--- Initial State of t1 ---");
    t1.print();

    // --- ASSIGNMENT ---
    // t2 will point to the SAME memory as t1
    // TODO 2: Assign t1 to t2


    // --- SHALLOW COPY ---
    // t3 will be a new object, but share the inner p_load object with t1
    // TODO 3: Create a shallow copy of t1 and assign to t3


    // --- DEEP COPY ---
    // t4 will be a completely independent copy of t1
    t4 = new(0, 0); // Allocate t4 first
    // TODO 4: Call the custom deep_copy function to copy t1 into t4


    // --- MODIFY THE ORIGINAL ---
    $display("\n--- Modifying Original t1 ---");
    t1.id = 999;
    t1.p_load.data[0] = 32'hDEADBEEF;

    // --- PRINT RESULTS ---
    $display("\n--- t1 (Modified Original) ---");
    t1.print();

    $display("\n--- t2 (Assignment) ---");
    // TODO 5: Predict what t2 will look like
    t2.print();

    $display("\n--- t3 (Shallow Copy) ---");
    // TODO 6: Predict what t3 will look like
    t3.print();

    $display("\n--- t4 (Deep Copy) ---");
    // TODO 7: Predict what t4 will look like
    t4.print();
  end
endmodule
