// sv_copy_clone_practice_SOLUTIONS.sv

module sv_copy_clone_practice;

  // ---------------------------------------------------------
  // Nested Class
  // ---------------------------------------------------------
  class ConfigObj;
    int setting_a;
  endclass

  // ---------------------------------------------------------
  // Main Class
  // ---------------------------------------------------------
  class MainItem;
    int id;
    ConfigObj cfg; // Nested object handle

    function new();
      cfg = new(); // Instantiate nested object
    endfunction

    // Custom Deep Copy Function
    function void do_copy(MainItem rhs);
      // TODO 1: Copy the primitive variable 'id' from rhs to this object
      this.id = rhs.id;

      // TODO 2: Deep copy the nested object 'cfg' (copy 'setting_a')
      // Do NOT just assign the handle (this.cfg = rhs.cfg)
      this.cfg.setting_a = rhs.cfg.setting_a;
    endfunction

    // Custom Clone Function
    virtual function MainItem clone();
      MainItem c;
      // TODO 3: Instantiate the new object 'c'
      c = new();

      // TODO 4: Call the do_copy function on the new object, passing 'this'
      c.do_copy(this);

      // TODO 5: Return the newly cloned object
      return c;
    endfunction

  endclass

  // ---------------------------------------------------------
  // Test Block
  // ---------------------------------------------------------
  initial begin
    MainItem item1;
    MainItem item2_shallow;
    MainItem item3_deep;

    item1 = new();
    item1.id = 10;
    item1.cfg.setting_a = 99;

    // --- Shallow Copy Test ---
    item2_shallow = new item1;

    // Modify original
    item1.cfg.setting_a = 55;

    // What is item2_shallow.cfg.setting_a?
    // It will be 55 because they share the same nested object!
    $display("Shallow Copy Nested Value: %0d (Expected 55)", item2_shallow.cfg.setting_a);

    // --- Deep Copy (Clone) Test ---
    item1.cfg.setting_a = 99; // Reset back to 99

    // TODO 6: Call the clone() method on item1 and assign it to item3_deep
    item3_deep = item1.clone();

    // Modify original again
    item1.cfg.setting_a = 55;

    // What is item3_deep.cfg.setting_a?
    // It should STILL be 99 because clone() created an independent nested object!
    if (item3_deep != null)
      $display("Deep Copy Nested Value: %0d (Expected 99)", item3_deep.cfg.setting_a);
    else
      $display("Deep Copy Nested Value: Failed, clone not implemented.");
  end

endmodule
