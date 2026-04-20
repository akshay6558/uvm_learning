// SystemVerilog OOP Practice File

module sv_oop_practice;

  // BASE CLASS
  class axi_base_tx;
    bit [31:0] addr;
    bit [31:0] data;
    bit        write_en;

    // TODO 1: Create a custom constructor (new function) that accepts addr, data, and write_en
    // Assign the arguments to the class properties.


    // TODO 2: Create a virtual function named 'display' returning void.
    // It should print the class name "axi_base_tx" and the values of addr, data, and write_en.

  endclass

  // DERIVED CLASS
  class axi_burst_tx extends axi_base_tx;
    int burst_len;

    // TODO 3: Create a constructor that accepts addr, data, write_en, and burst_len.
    // Call the super.new() function with the appropriate arguments.
    // Assign burst_len to the class property.


    // TODO 4: Override the 'display' function.
    // It should call super.display() and then print the burst_len value.

  endclass

  initial begin
    axi_base_tx base_tx;
    axi_burst_tx burst_tx;

    // TODO 5: Instantiate the burst_tx object with values:
    // addr = 32'h1000, data = 32'hAABBCCDD, write_en = 1, burst_len = 4


    // TODO 6: Demonstrate polymorphism by assigning burst_tx to base_tx,
    // and then calling base_tx.display(). What do you expect to be printed?

  end

endmodule
