// SystemVerilog Deep vs Shallow Copy Practice - SOLUTION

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
    this.id = rhs.id;
    this.map = new(rhs.map.base_addr); // Deep copy of nested object
    // Or: this.map = rhs.map.copy(); // Alternative using nested copy()
  endfunction
endclass

module tb_copy_clone_solution;

  Transaction t1, t2_shallow, t3_deep;

  initial begin
    t1 = new(1);

    // TODO 2: Perform a SHALLOW copy of t1 into t2_shallow using 'new'
    t2_shallow = new t1; // Shallow copy operator

    // TODO 3: Perform a DEEP copy of t1 into t3_deep using your 'copy' method
    t3_deep = new(0); // Instantiate target first
    t3_deep.copy(t1); // Call deep copy method

    // TODO 4: Modify t1's map base_addr to 32'h2000
    // - Check if t2_shallow's base_addr also changed (It should!)
    // - Check if t3_deep's base_addr changed (It shouldn't!)
    $display("Initial State:");
    $display("t1 map base: 0x%0h", t1.map.base_addr);
    $display("t2 map base: 0x%0h", t2_shallow.map.base_addr);
    $display("t3 map base: 0x%0h", t3_deep.map.base_addr);

    t1.map.base_addr = 32'h2000; // Modifying original

    $display("\nAfter Modification:");
    $display("t1 map base: 0x%0h", t1.map.base_addr);
    $display("t2 map base: 0x%0h (Changed! Shallow copy shares handles)", t2_shallow.map.base_addr);
    $display("t3 map base: 0x%0h (Unchanged! Deep copy is independent)", t3_deep.map.base_addr);

  end

endmodule
