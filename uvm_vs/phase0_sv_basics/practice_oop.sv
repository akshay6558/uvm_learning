// Phase 0: OOP and Data Structures Practice

// ==========================================
// Exercise 1: Basic Class and Inheritance
// ==========================================

class base_transaction;
  rand bit [31:0] addr;
  rand bit [31:0] data;

  // TODO 1: Add a virtual function called 'print' that displays addr and data.


  // TODO 2: Add a virtual function called 'copy' that takes a base_transaction handle
  // and copies its addr and data to this object.


endclass

class extended_transaction extends base_transaction;
  rand bit write_enable;

  // TODO 3: Override the 'print' function. It should call the base class print()
  // first, then display write_enable.


  // TODO 4: Override the 'copy' function to include write_enable.


  // TODO 5: Implement a 'clone' function. It should create a new extended_transaction,
  // use the copy() function to duplicate properties, and return the new handle.


endclass

// ==========================================
// Exercise 2: Polymorphism Test
// ==========================================
module test_oop;
  initial begin
    base_transaction b_tr;
    extended_transaction e_tr, cloned_tr;

    // TODO 6: Create an instance of extended_transaction, assign it to e_tr,
    // randomize it, and call its print() method.


    // TODO 7: Assign e_tr to b_tr. Call b_tr.print(). Which print executes?


    // TODO 8: Clone e_tr into cloned_tr using the clone() method.
    // Call cloned_tr.print() to verify the deep copy.


  end
endmodule
