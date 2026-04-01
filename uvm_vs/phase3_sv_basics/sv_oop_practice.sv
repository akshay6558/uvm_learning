// OOP Practice

class parent_packet;
  int size;

  function new(int s);
    size = s;
  endfunction

  // TODO 1: Create a virtual method called display() that prints the size

endclass

// TODO 2: Create a child_packet class that extends parent_packet
// - It should have a new integer property: 'id'
// - Its constructor should accept both 's' and 'i', and call super.new(s)
// - Override the display() method to print BOTH size and id

module tb_oop;
  initial begin
    parent_packet p;
    // TODO 3: Declare a handle for child_packet called 'c'

    // TODO 4: Instantiate 'c' with size=100 and id=5

    // TODO 5: Assign the child handle 'c' to the parent handle 'p'

    // TODO 6: Call p.display(). Because it is virtual, it should print the child's display method!

  end
endmodule