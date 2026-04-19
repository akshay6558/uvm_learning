// -------------------------------------------------------------------------
// Phase 0: SystemVerilog Copy and Clone Practice
// -------------------------------------------------------------------------

module sv_copy_clone_practice;

  class sub_item;
    int payload;
  endclass

  class main_item;
    int id;
    sub_item sub; // Handle to another object

    function new();
      sub = new();
    endfunction

    // ---------------------------------------------------------------------
    // TODO 1: Implement deep copy method
    // - Copy the 'id'
    // - Deep copy the 'sub' object (do not just copy the handle!)
    // ---------------------------------------------------------------------
    virtual function void copy(main_item rhs);
      // // Write your code here
    endfunction

    // ---------------------------------------------------------------------
    // TODO 2: Implement clone method
    // - Instantiate a new main_item
    // - Call copy()
    // - Return the new item
    // ---------------------------------------------------------------------
    virtual function main_item clone();
      // // Write your code here
      return null; // Replace this
    endfunction

  endclass

  initial begin
    main_item item1 = new();
    main_item item2;

    item1.id = 1;
    item1.sub.payload = 100;

    // ---------------------------------------------------------------------
    // TODO 3: Test Deep Copy
    // - Use your clone() method to create item2 from item1
    // - Change item2.id to 2 and item2.sub.payload to 200
    // - Print item1's properties to verify they were NOT changed
    // ---------------------------------------------------------------------

    // // Write your code here

  end

endmodule
