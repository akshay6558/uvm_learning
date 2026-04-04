// Phase 0: SV OOP Practice

class Transaction;
  // TODO 1: Declare two integer properties: `addr` and `data`.

  // TODO 2: Create a constructor (`function new()`) that initializes `addr` and `data` to 0.

  // TODO 3: Create a virtual function `print()` that displays the addr and data.
endclass

// TODO 4: Create a class `WriteTransaction` that extends `Transaction`.
// Add a bit property `write_enable`.
class WriteTransaction; // Fix this line to extend Transaction

  // TODO 5: Create a constructor that calls `super.new()`, and sets `write_enable` to 1.

  // TODO 6: Override the `print()` function to display `write_enable` along with `addr` and `data`.
  // Hint: Use super.print() or re-write the $display.
endclass

module tb;
  initial begin
    Transaction t;
    WriteTransaction wt;

    // TODO 7: Instantiate a WriteTransaction object and assign it to `wt`. Set its addr to 10 and data to 20.

    // TODO 8: Assign the `wt` handle to `t` (Base class handle pointing to child object).

    // TODO 9: Call `t.print()`. Observe which print function is called (due to polymorphism).
  end
endmodule
