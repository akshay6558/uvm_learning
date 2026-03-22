// SystemVerilog Deep vs Shallow Copy Practice

// ==========================================
// Setup: Nested Class
// ==========================================
class AddressMap;
  bit [31:0] base_addr;

  function new(bit [31:0] addr = 32'h0);
    base_addr = addr;
  endfunction

  function AddressMap copy();
    AddressMap tmp = new(this.base_addr);
    return tmp;
  endfunction
endclass

// ==========================================
// Setup: Main Class
// ==========================================
class Transaction;
  int id;
  AddressMap map; // Handle to another object

  function new(int init_id);
    id = init_id;
    map = new(32'h1000);
  endfunction

  // TODO 1: Implement deep copy method 'copy'
  // - It should take a 'Transaction' handle as an argument
  // - It should copy the primitive 'id' field
  // - It should create a *new* 'map' object and copy its contents
  function void copy(Transaction rhs);
    // Add logic here
  endfunction
endclass

module tb_copy_clone;

  Transaction t1, t2_shallow, t3_deep;

  initial begin
    t1 = new(1);

    // TODO 2: Perform a SHALLOW copy of t1 into t2_shallow using 'new'

    // TODO 3: Perform a DEEP copy of t1 into t3_deep using your 'copy' method

    // TODO 4: Modify t1's map base_addr to 32'h2000
    // - Check if t2_shallow's base_addr also changed (It should!)
    // - Check if t3_deep's base_addr changed (It shouldn't!)

  end

endmodule
