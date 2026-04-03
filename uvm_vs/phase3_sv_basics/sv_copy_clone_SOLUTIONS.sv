// ==============================================================================
// SOLUTION: SystemVerilog Copy vs Clone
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

    // SOLUTION 4: Implement a custom `copy` method for Deep Copy
    function void copy(sequence_item rhs);
      if (rhs == null) return;
      this.id = rhs.id;
      // Deep copy the inner object (create new instance, copy values)
      this.cfg = new(rhs.cfg.base_addr);
    endfunction

    // SOLUTION 5: Implement a custom `clone` method (UVM style)
    function sequence_item clone();
      sequence_item cloned_item;
      cloned_item = new();     // 1. Create new object
      cloned_item.copy(this);  // 2. Deep copy values from current object
      return cloned_item;      // 3. Return handle
    endfunction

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
    // SOLUTION 1: Shallow copy
    item2_shallow = new item1;

    // SOLUTION 2: Modify shallow copy
    item2_shallow.id = 2;
    item2_shallow.cfg.base_addr = 32'h2000;

    // SOLUTION 3: Print and observe
    $display("\n--- After Shallow Copy & Modify ---");
    $display("Notice that modifying item2's cfg ALSO modified item1's cfg (shared handle)");
    item1.display("item1");
    item2_shallow.display("item2_shallow");


    // ==========================================
    // Deep Copy & Clone
    // ==========================================
    // Restore item1
    item1.cfg.base_addr = 32'h1000;
    $display("\n--- Restored item1 ---");
    item1.display("item1");

    // SOLUTION 6: Use custom clone
    item3_deep = item1.clone();

    // SOLUTION 7: Modify deep copy
    item3_deep.id = 3;
    item3_deep.cfg.base_addr = 32'h3000;

    // SOLUTION 8: Print and observe
    $display("\n--- After Deep Copy (Clone) & Modify ---");
    $display("Notice that modifying item3's cfg did NOT modify item1's cfg (separate instances)");
    item1.display("item1");
    item3_deep.display("item3_deep");

  end
endmodule
