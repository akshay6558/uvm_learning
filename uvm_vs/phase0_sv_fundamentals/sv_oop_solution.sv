// SV OOP Solution
// Goal: Understand Classes, Inheritance, and Polymorphism

// 1. Define a base class named `Transaction`
class Transaction;
  // TODO 1: Add a 32-bit integer property named `addr`
  int addr;

  // TODO 2: Create a virtual function `void display()` that prints "Base Transaction: Addr = [addr]"
  virtual function void display();
    $display("Base Transaction: Addr = %0d", addr);
  endfunction

endclass

// 2. Define a derived class named `WriteTransaction` extending `Transaction`
class WriteTransaction extends Transaction;
  // TODO 3: Add a 32-bit integer property named `data`
  int data;

  // TODO 4: Override the `display()` function to print "Write Transaction: Addr = [addr], Data = [data]"
  virtual function void display();
    $display("Write Transaction: Addr = %0d, Data = %0d", addr, data);
  endfunction

endclass

// 3. Define a derived class named `ReadTransaction` extending `Transaction`
class ReadTransaction extends Transaction;
  // TODO 5: Add a 32-bit integer property named `expected_data`
  int expected_data;

  // TODO 6: Override the `display()` function to print "Read Transaction: Addr = [addr], Expected Data = [expected_data]"
  virtual function void display();
    $display("Read Transaction: Addr = %0d, Expected Data = %0d", addr, expected_data);
  endfunction

endclass

module testbench;
  initial begin
    // TODO 7: Create a dynamic array of `Transaction` handles, size 2. Name it `tx_array`
    Transaction tx_array[] = new[2];

    // TODO 8: Create a WriteTransaction object, assign addr=100, data=55. Assign its handle to tx_array[0]
    WriteTransaction wtx = new();
    wtx.addr = 100;
    wtx.data = 55;
    tx_array[0] = wtx;

    // TODO 9: Create a ReadTransaction object, assign addr=200, expected_data=99. Assign its handle to tx_array[1]
    ReadTransaction rtx = new();
    rtx.addr = 200;
    rtx.expected_data = 99;
    tx_array[1] = rtx;

    // TODO 10: Loop through `tx_array` and call `display()` on each element.
    foreach (tx_array[i]) begin
      tx_array[i].display();
    end

    // Output should show Polymorphism in action:
    // Write Transaction: Addr = 100, Data = 55
    // Read Transaction: Addr = 200, Expected Data = 99
  end
endmodule
