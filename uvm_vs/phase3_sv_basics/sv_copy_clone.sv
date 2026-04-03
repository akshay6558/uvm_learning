// ==============================================================================
// Practice: SystemVerilog Copy vs Clone
// Objective: Understand Shallow vs Deep Copy and the uvm_object clone methodology
// ==============================================================================

module sv_copy_clone_tb;

  // Inner class
  class address_config;
    bit [31:0] base_addr;
    function new(bit [31:0] b = 0);
      base_addr = b;
    endfunction
  endclass

  // Outer class
  class sequence_item;
    int id;
    address_config cfg; // Handle to inner class

    function new(int i = 0, bit [31:0] b = 0);
      id = i;
      cfg = new(b);
    endfunction

    function void display(string name);
      $display("%s: id=%0d, cfg.base_addr=0x%0h", name, id, cfg.base_addr);
    endfunction

    // TODO 4: Implement a custom `copy` method for Deep Copy
    // It should accept a source sequence_item and copy all properties,
    // including creating a NEW instance of `cfg`.


    // TODO 5: Implement a custom `clone` method (UVM style)
    // It should create a new object, call `copy` on it, and return the new object.

  endclass

  initial begin
    sequence_item item1, item2_shallow, item3_deep;

    // Initialize item1
    item1 = new(1, 32'h1000);
    $display("--- Initial State ---");
    item1.display("item1");

    // ==========================================
    // Shallow Copy
    // ==========================================
    // TODO 1: Perform a shallow copy of `item1` into `item2_shallow` using the `new` operator assignment

    // TODO 2: Change `item2_shallow.id` to 2 and `item2_shallow.cfg.base_addr` to 32'h2000

    // TODO 3: Print both `item1` and `item2_shallow`. Observe how changing `cfg` in item2 affected item1.


    // ==========================================
    // Deep Copy & Clone
    // ==========================================
    // Restore item1
    item1.cfg.base_addr = 32'h1000;

    // TODO 6: Use the custom `clone` method to create `item3_deep` from `item1`

    // TODO 7: Change `item3_deep.id` to 3 and `item3_deep.cfg.base_addr` to 32'h3000

    // TODO 8: Print both `item1` and `item3_deep`. Observe that changing `cfg` in item3 did NOT affect item1.

  end
endmodule
