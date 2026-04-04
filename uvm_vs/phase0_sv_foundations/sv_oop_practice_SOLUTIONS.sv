// Phase 0: SV OOP Practice - SOLUTIONS

class Transaction;
  // TODO 1: Declare two integer properties: `addr` and `data`.
  int addr;
  int data;

  // TODO 2: Create a constructor (`function new()`) that initializes `addr` and `data` to 0.
  function new();
    addr = 0;
    data = 0;
  endfunction

  // TODO 3: Create a virtual function `print()` that displays the addr and data.
  virtual function void print();
    $display("Transaction - Addr: %0d, Data: %0d", addr, data);
  endfunction
endclass

// TODO 4: Create a class `WriteTransaction` that extends `Transaction`.
// Add a bit property `write_enable`.
class WriteTransaction extends Transaction; // Fix this line to extend Transaction
  bit write_enable;

  // TODO 5: Create a constructor that calls `super.new()`, and sets `write_enable` to 1.
  function new();
    super.new();
    write_enable = 1;
  endfunction

  // TODO 6: Override the `print()` function to display `write_enable` along with `addr` and `data`.
  // Hint: Use super.print() or re-write the $display.
  function void print();
    $display("WriteTransaction - Addr: %0d, Data: %0d, WE: %0b", addr, data, write_enable);
    // Alternatively: super.print(); $display("WE: %0b", write_enable);
  endfunction
endclass

module tb;
  initial begin
    Transaction t;
    WriteTransaction wt;

    // TODO 7: Instantiate a WriteTransaction object and assign it to `wt`. Set its addr to 10 and data to 20.
    wt = new();
    wt.addr = 10;
    wt.data = 20;

    // TODO 8: Assign the `wt` handle to `t` (Base class handle pointing to child object).
    t = wt;

    // TODO 9: Call `t.print()`. Observe which print function is called (due to polymorphism).
    t.print(); // Output: WriteTransaction - Addr: 10, Data: 20, WE: 1
  end
endmodule
