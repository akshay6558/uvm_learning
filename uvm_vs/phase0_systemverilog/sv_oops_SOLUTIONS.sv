// SystemVerilog OOP Solutions

// SOLUTION 1: Define a base class called 'transaction'
class transaction;
  logic [7:0] addr;
  logic [31:0] data;

  virtual function void print();
    $display("Transaction: addr=0x%0h, data=0x%0h", addr, data);
  endfunction
endclass

// SOLUTION 2: Define a derived class 'read_transaction' extending 'transaction'
class read_transaction extends transaction;
  bit is_read = 1;

  virtual function void print();
    super.print();
    $display("  Type: Read (is_read=%0b)", is_read);
  endfunction
endclass

// SOLUTION 3: Define a derived class 'write_transaction' extending 'transaction'
class write_transaction extends transaction;
  bit is_write = 1;
  logic [3:0] strobe;

  virtual function void print();
    super.print();
    $display("  Type: Write (is_write=%0b, strobe=0x%0h)", is_write, strobe);
  endfunction
endclass

module test_oops;
  initial begin
    // SOLUTION 4: Declare handles for the base class and derived classes
    transaction tr_base;
    read_transaction tr_read;
    write_transaction tr_write;

    // SOLUTION 5: Create objects for read_transaction and write_transaction
    tr_read = new();
    tr_write = new();

    // SOLUTION 6: Assign values to the properties of the objects
    tr_read.addr = 8'hA1;
    tr_read.data = 32'h12345678;

    tr_write.addr = 8'hB2;
    tr_write.data = 32'hDEADBEEF;
    tr_write.strobe = 4'hF;

    // SOLUTION 7: Demonstrate polymorphism
    $display("--- Polymorphism Demo ---");
    tr_base = tr_read; // Assign derived to base
    tr_base.print();   // Calls read_transaction::print()

    tr_base = tr_write; // Assign derived to base
    tr_base.print();    // Calls write_transaction::print()

    $display("Test finished.");
  end
endmodule
