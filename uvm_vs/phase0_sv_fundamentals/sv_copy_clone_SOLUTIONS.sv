// ==============================================================================
// SystemVerilog Copy/Clone Practice - SOLUTIONS
// ==============================================================================

// Base object that will be contained inside another object
class sub_item;
  int sub_id;

  function new(int id = 0);
    this.sub_id = id;
  endfunction

  // Custom copy function
  function void copy(sub_item rhs);
    this.sub_id = rhs.sub_id;
  endfunction
endclass

// Main object that contains a sub_item
class main_item;
  int id;
  sub_item item;

  function new(int _id = 0, int _sub_id = 0);
    this.id = _id;
    this.item = new(_sub_id);
  endfunction

  // TODO 1: Implement a custom deep copy function 'void copy(main_item rhs)'
  // It should copy 'id' and also call the 'copy()' method on 'item'
  function void copy(main_item rhs);
    this.id = rhs.id;
    this.item.copy(rhs.item); // Deep copy of the sub-object
  endfunction

endclass

module test_copy_clone;
  initial begin
    main_item item_a;
    main_item item_shallow_b;
    main_item item_deep_c;

    item_a = new(10, 20);

    // TODO 2: Perform a shallow copy of item_a into item_shallow_b using the 'new' operator
    item_shallow_b = new item_a;

    // TODO 3: Perform a deep copy of item_a into item_deep_c
    // Hint: First construct item_deep_c, then call its copy() method passing item_a
    item_deep_c = new(); // Initialize to ensure sub_item is created
    item_deep_c.copy(item_a);

    // Modification to test copies
    $display("Modifying original item_a's sub_id to 99...");
    item_a.item.sub_id = 99;

    // Notice how the shallow copy's sub_id changed, but the deep copy's sub_id did not!
    $display("Item_A sub_id: %0d", item_a.item.sub_id);
    $display("Shallow_B sub_id: %0d", item_shallow_b.item.sub_id);
    $display("Deep_C sub_id: %0d", item_deep_c.item.sub_id);
  end
endmodule
