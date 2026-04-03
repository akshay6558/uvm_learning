// ==============================================================================
// Practice: SystemVerilog OOP Basics
// Objective: Understand classes, inheritance, and polymorphism
// ==============================================================================

module sv_oop_basics_tb;

  // Base Class
  class transaction;
    // TODO 1: Declare properties `addr` (32-bit), `data` (32-bit), and `is_write` (1-bit)

    // TODO 2: Create a constructor (`new`) that initializes the properties

    // TODO 3: Create a virtual function `display()` that prints the properties

  endclass

  // Derived Class
  class axi_transaction extends transaction;
    // TODO 4: Declare an additional property `burst_len` (4-bit)

    // TODO 5: Create a constructor that calls the base constructor (`super.new`) and initializes `burst_len`

    // TODO 6: Override the `display()` function to print `burst_len` along with base properties (use `super.display`)

  endclass

  initial begin
    transaction tr_base;
    axi_transaction tr_axi;

    // TODO 7: Instantiate `tr_base` and call its display function

    // TODO 8: Instantiate `tr_axi` and call its display function

    // TODO 9: Demonstrate polymorphism by assigning `tr_axi` to `tr_base` and calling `display` on `tr_base`

  end
endmodule
