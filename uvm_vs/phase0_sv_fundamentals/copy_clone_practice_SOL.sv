// Phase 0: SystemVerilog Copy/Clone Practice (SOLUTION)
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
    this.id = rhs.id;
    // Create new inner object
    this.p_load = new(rhs.p_load.size);
    // Copy inner object data
    foreach(rhs.p_load.data[i]) this.p_load.data[i] = rhs.p_load.data[i];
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
    t2 = t1;

    // --- SHALLOW COPY ---
    // t3 will be a new object, but share the inner p_load object with t1
    // TODO 3: Create a shallow copy of t1 and assign to t3
    t3 = new t1;

    // --- DEEP COPY ---
    // t4 will be a completely independent copy of t1
    t4 = new(0, 0); // Allocate t4 first
    // TODO 4: Call the custom deep_copy function to copy t1 into t4
    t4.deep_copy(t1);

    // --- MODIFY THE ORIGINAL ---
    $display("\n--- Modifying Original t1 ---");
    t1.id = 999;
    t1.p_load.data[0] = 32'hDEADBEEF;

    // --- PRINT RESULTS ---
    $display("\n--- t1 (Modified Original) ---");
    t1.print();

    $display("\n--- t2 (Assignment) ---");
    // TODO 5: Predict what t2 will look like
    // Prediction: Same as modified t1 because it points to same memory
    t2.print();

    $display("\n--- t3 (Shallow Copy) ---");
    // TODO 6: Predict what t3 will look like
    // Prediction: ID will be original (100) but inner data[0] will be DEADBEEF
    t3.print();

    $display("\n--- t4 (Deep Copy) ---");
    // TODO 7: Predict what t4 will look like
    // Prediction: Completely unaffected. ID = 100, data = original random values
    t4.print();
  end
endmodule
