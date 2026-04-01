// Copy and Clone Practice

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
    // TODO 1: Implement the deep copy of the inner 'tag' object
  endfunction

endclass

module tb_copy_clone;

  initial begin
    transaction tr1, tr2, tr3;

    tr1 = new();
    tr1.data = 100;
    tr1.tag.id = 1;

    // --- Shallow Copy ---
    // TODO 2: Perform a shallow copy of tr1 into tr2 using 'new tr1'

    // TODO 3: Change tr2.data to 200 and tr2.tag.id to 2.
    // Question to ponder: Did tr1.tag.id change too?

    // --- Deep Copy ---
    tr3 = new();
    // TODO 4: Use the copy() method you wrote to deep copy tr1 into tr3

    // TODO 5: Change tr3.data to 300 and tr3.tag.id to 3.
    // Question to ponder: Did tr1.tag.id change this time?

  end
endmodule