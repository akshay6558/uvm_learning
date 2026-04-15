// Practice File: SV Copy and Clone
// Objective: Understand shallow copy vs deep copy in SystemVerilog

class Config;
  int id;
endclass

class Transaction;
  int addr;
  Config cfg; // Handle to another object

  function new();
    cfg = new();
  endfunction

  // ---------------------------------------------------------
  // TODO 1: Implement a custom copy() function for Deep Copy
  // - Create a new Transaction object
  // - Copy the 'addr' property
  // - Explicitly create a new Config object and copy its properties
  // - Return the newly created Transaction
  // ---------------------------------------------------------
endclass

module tb_copy_clone;

  initial begin
    // ---------------------------------------------------------
    // TODO 2: Test Shallow vs Deep Copy
    // - Create a Transaction obj1, set obj1.addr = 10, obj1.cfg.id = 1
    // - Create obj2 using Shallow Copy: obj2 = new obj1;
    // - Create obj3 using Deep Copy: obj3 = obj1.copy();
    // - Change obj2.cfg.id = 2. Does obj1.cfg.id change?
    // - Change obj3.cfg.id = 3. Does obj1.cfg.id change?
    // ---------------------------------------------------------
  end

endmodule
