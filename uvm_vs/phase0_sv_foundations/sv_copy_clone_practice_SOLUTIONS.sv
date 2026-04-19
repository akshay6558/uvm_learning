// -------------------------------------------------------------------------
// Phase 0: SystemVerilog Copy and Clone Solutions
// -------------------------------------------------------------------------

module sv_copy_clone_practice_SOLUTIONS;

  class sub_item;
    int payload;
  endclass

  class main_item;
    int id;
    sub_item sub;

    function new();
      sub = new();
    endfunction

    // ---------------------------------------------------------------------
    // TODO 1: Implement deep copy method
    // ---------------------------------------------------------------------
    virtual function void copy(main_item rhs);
      this.id = rhs.id;
      // Deep copy: Create a new sub object (handled by our own new())
      // and copy the contents, NOT just the handle!
      this.sub.payload = rhs.sub.payload;
    endfunction

    // ---------------------------------------------------------------------
    // TODO 2: Implement clone method
    // ---------------------------------------------------------------------
    virtual function main_item clone();
      main_item c = new();
      c.copy(this);
      return c;
    endfunction

  endclass

  initial begin
    main_item item1 = new();
    main_item item2;

    item1.id = 1;
    item1.sub.payload = 100;

    // ---------------------------------------------------------------------
    // TODO 3: Test Deep Copy
    // ---------------------------------------------------------------------
    item2 = item1.clone();

    item2.id = 2;
    item2.sub.payload = 200;

    $display("Item 1: id=%0d, payload=%0d", item1.id, item1.sub.payload);
    $display("Item 2: id=%0d, payload=%0d", item2.id, item2.sub.payload);

    // If successful, Item 1 payload should remain 100!
  end

endmodule
