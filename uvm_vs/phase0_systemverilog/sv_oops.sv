// SystemVerilog OOP Practice

// TODO 1: Define a base class called 'transaction'
// - Include an 8-bit logic variable 'addr'
// - Include a 32-bit logic variable 'data'
// - Include a virtual function void 'print()' that displays addr and data

// TODO 2: Define a derived class 'read_transaction' extending 'transaction'
// - Include a bit 'is_read' initialized to 1
// - Override the 'print()' function to also display 'is_read' (Hint: call super.print())

// TODO 3: Define a derived class 'write_transaction' extending 'transaction'
// - Include a bit 'is_write' initialized to 1
// - Include a 4-bit logic 'strobe'
// - Override the 'print()' function to display all its properties

module test_oops;
  initial begin
    // TODO 4: Declare handles for the base class and derived classes

    // TODO 5: Create objects for read_transaction and write_transaction

    // TODO 6: Assign values to the properties of the objects

    // TODO 7: Demonstrate polymorphism by assigning derived objects to base handles
    // and calling the print() method on the base handles.

    $display("Test finished.");
  end
endmodule
