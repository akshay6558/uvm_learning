module sv_oops_solution;

  // 1. Define a base class 'packet'
  class packet;
    rand bit [7:0] data;
    rand bit [3:0] address;

    virtual function void display();
      $display("Address: %h, Data: %h", address, data);
    endfunction
  endclass

  // 2. Define a derived class 'tagged_packet' extending 'packet'
  class tagged_packet extends packet;
    rand bit [1:0] tag;

    // Override the 'display' function to print tag, address, and data
    function void display();
      super.display();
      $display("Tag: %b", tag);
    endfunction
  endclass

  initial begin
    packet p1;
    tagged_packet tp1;

    // 3. Object Creation and Polymorphism
    tp1 = new();

    if (!tp1.randomize()) $error("Randomization failed!");

    // Polymorphism: Assign child object to parent handle
    p1 = tp1;

    // Because display() is virtual in the base class, the overridden child method executes
    $display("--- p1.display() output ---");
    p1.display();

    // 4. Shallow Copy Practice
    tagged_packet tp2;
    // Shallow copy: tp2 points to a new object with identical property values
    tp2 = new tp1;

    // Modifying tp2 does not affect tp1
    tp2.tag = ~tp1.tag; // Flip the tag

    $display("--- tp1.display() after shallow copy ---");
    tp1.display();

    $display("--- tp2.display() after modification ---");
    tp2.display();

  end

endmodule