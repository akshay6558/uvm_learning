// Solution File: SV OOP Basics

module tb_oop_basics_SOLUTIONS;

  // ---------------------------------------------------------
  // TODO 1: Create a base class named 'Transaction'
  // ---------------------------------------------------------
  class Transaction;
    int address;

    virtual function void display();
      $display("Transaction: address = 'h%0h", address);
    endfunction
  endclass

  // ---------------------------------------------------------
  // TODO 2: Create a derived class named 'WriteTransaction'
  // ---------------------------------------------------------
  class WriteTransaction extends Transaction;
    int data;

    virtual function void display();
      $display("WriteTransaction: address = 'h%0h, data = 'h%0h", address, data);
    endfunction
  endclass

  initial begin
    // ---------------------------------------------------------
    // TODO 3: Polymorphism Practice
    // ---------------------------------------------------------
    Transaction base_h;           // Base class handle
    WriteTransaction write_obj;   // Derived class handle

    write_obj = new();            // Instantiate derived class
    write_obj.address = 'h1000;
    write_obj.data    = 'hAABBCCDD;

    base_h = write_obj;           // Base handle points to derived object

    // Because display() is virtual, this will call WriteTransaction::display()
    base_h.display();
  end

endmodule
