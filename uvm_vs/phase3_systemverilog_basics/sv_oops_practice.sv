module sv_oops_practice;

  // 1. Define a base class 'packet'
  class packet;
    // TODO: Add a random 8-bit variable 'data'
    // TODO: Add a random 4-bit variable 'address'

    // TODO: Create a virtual function 'display' that prints address and data
  endclass

  // 2. Define a derived class 'tagged_packet' extending 'packet'
  class tagged_packet extends packet;
    // TODO: Add a random 2-bit variable 'tag'

    // TODO: Override the 'display' function to print tag, address, and data
    // Hint: Use super.display() to reuse the parent's print logic
  endclass

  initial begin
    packet p1;
    tagged_packet tp1;

    // 3. Object Creation and Polymorphism
    // TODO: Instantiate tp1

    // TODO: Randomize tp1 and assert success

    // TODO: Assign tp1 to p1 (parent handle pointing to child object)

    // TODO: Call p1.display(). Because display() is virtual, it should print the tag too!


    // 4. Shallow Copy Practice
    // TODO: Create another tagged_packet handle 'tp2' and shallow copy 'tp1' into it

    // TODO: Change tp2.tag to a new value

    // TODO: Call tp1.display() and tp2.display() to observe that only tp2's tag changed

  end

endmodule