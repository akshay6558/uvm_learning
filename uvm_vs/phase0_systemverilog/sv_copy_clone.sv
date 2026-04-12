// -------------------------------------------------------------------
// Practice File: SystemVerilog Copy and Clone
// -------------------------------------------------------------------

class InnerClass;
  int inner_val;
endclass

class OuterClass;
  int outer_val;
  InnerClass inner_h;

  function new();
    inner_h = new();
  endfunction

  // TODO 1: Implement a custom 'copy' function for deep copying
  // It should take another OuterClass object as an argument ('rhs')
  // Copy 'outer_val'
  // Create a new 'inner_h' object and copy 'inner_val' from rhs.inner_h

  // TODO 2: Implement a 'clone' function
  // It should instantiate a new OuterClass object
  // Call the 'copy' function on the new object, passing 'this'
  // Return the newly created object
endclass

module tb_copy_clone;
  initial begin
    OuterClass objA, objB, objC;

    objA = new();
    objA.outer_val = 10;
    objA.inner_h.inner_val = 20;

    // --- Shallow Copy ---
    // TODO 3: Create a shallow copy of objA into objB

    // TODO 4: Change objB.inner_h.inner_val to 99.
    // What happens to objA.inner_h.inner_val?

    // --- Deep Copy / Clone ---
    // TODO 5: Use your clone() method to create a deep copy of objA into objC

    // TODO 6: Change objC.inner_h.inner_val to 55.
    // Ensure objA.inner_h.inner_val remains unchanged.

  end
endmodule
