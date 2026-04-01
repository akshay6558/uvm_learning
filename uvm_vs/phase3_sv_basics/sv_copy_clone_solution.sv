// Copy and Clone Solution

class address_tag;
  int id;
endclass

class transaction;
  int data;
  address_tag tag;

  function new();
    tag = new();
  endfunction

  // Custom deep copy function
  function void copy(transaction rhs);
    this.data = rhs.data;
    this.tag = new rhs.tag; // Deep copy the inner object
  endfunction

endclass

module tb_copy_clone;

  initial begin
    transaction tr1, tr2, tr3;

    tr1 = new();
    tr1.data = 100;
    tr1.tag.id = 1;

    // --- Shallow Copy ---
    tr2 = new tr1;
    tr2.data = 200; // Changes only tr2.data
    tr2.tag.id = 2; // Changes BOTH tr1 and tr2's shared tag.id!

    // --- Deep Copy ---
    tr3 = new();
    tr3.copy(tr1);

    tr3.data = 300; // Changes only tr3.data
    tr3.tag.id = 3; // Changes only tr3's tag.id (tr1.tag.id is safe!)

  end
endmodule