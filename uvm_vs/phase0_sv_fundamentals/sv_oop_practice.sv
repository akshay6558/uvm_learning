// SV OOP Practice
// Goal: Understand Classes, Inheritance, and Polymorphism

// 1. Define a base class named `Transaction`
class Transaction;
  // TODO 1: Add a 32-bit integer property named `addr`

  // TODO 2: Create a virtual function `void display()` that prints "Base Transaction: Addr = [addr]"

endclass

// 2. Define a derived class named `WriteTransaction` extending `Transaction`
class WriteTransaction extends Transaction;
  // TODO 3: Add a 32-bit integer property named `data`

  // TODO 4: Override the `display()` function to print "Write Transaction: Addr = [addr], Data = [data]"

endclass

// 3. Define a derived class named `ReadTransaction` extending `Transaction`
class ReadTransaction extends Transaction;
  // TODO 5: Add a 32-bit integer property named `expected_data`

  // TODO 6: Override the `display()` function to print "Read Transaction: Addr = [addr], Expected Data = [expected_data]"

endclass

module testbench;
  initial begin
    // TODO 7: Create a dynamic array of `Transaction` handles, size 2. Name it `tx_array`

    // TODO 8: Create a WriteTransaction object, assign addr=100, data=55. Assign its handle to tx_array[0]

    // TODO 9: Create a ReadTransaction object, assign addr=200, expected_data=99. Assign its handle to tx_array[1]

    // TODO 10: Loop through `tx_array` and call `display()` on each element.
    // What happens when you call display on an array of Base class handles pointing to Derived objects?

  end
endmodule
