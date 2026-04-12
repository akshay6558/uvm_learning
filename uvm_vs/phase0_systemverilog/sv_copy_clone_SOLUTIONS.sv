// -------------------------------------------------------------------
// Practice File: SystemVerilog Copy and Clone (SOLUTIONS)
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
  function void copy(OuterClass rhs);
    this.outer_val = rhs.outer_val;
    // Deep copy requires creating a new inner object
    this.inner_h = new();
    this.inner_h.inner_val = rhs.inner_h.inner_val;
  endfunction

  // TODO 2: Implement a 'clone' function
  function OuterClass clone();
    OuterClass c = new();
    c.copy(this);
    return c;
  endfunction
endclass

module tb_copy_clone;
  initial begin
    OuterClass objA, objB, objC;

    objA = new();
    objA.outer_val = 10;
    objA.inner_h.inner_val = 20;

    // --- Shallow Copy ---
    // TODO 3: Create a shallow copy of objA into objB
    objB = new objA;

    // TODO 4: Change objB.inner_h.inner_val to 99.
    objB.inner_h.inner_val = 99;
    // Because it's a shallow copy, objA and objB share the SAME inner_h.
    // objA.inner_h.inner_val is now also 99!
    $display("objA inner: %0d", objA.inner_h.inner_val);

    // --- Deep Copy / Clone ---
    // TODO 5: Use your clone() method to create a deep copy of objA into objC
    objC = objA.clone();

    // TODO 6: Change objC.inner_h.inner_val to 55.
    objC.inner_h.inner_val = 55;
    // Because it's a deep copy, objA is unaffected.
    $display("objA inner after clone modification: %0d", objA.inner_h.inner_val);
  end
endmodule
