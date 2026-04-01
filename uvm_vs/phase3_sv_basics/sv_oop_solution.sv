// OOP Solution

class parent_packet;
  int size;

  function new(int s);
    size = s;
  endfunction

  // Virtual method
  virtual function void display();
    $display("Size: %0d", size);
  endfunction

endclass

// Child class extending parent
class child_packet extends parent_packet;
  int id;

  function new(int s, int i);
    super.new(s);
    id = i;
  endfunction

  // Overridden virtual method
  function void display();
    super.display(); // Optional: Call parent's display
    $display("ID: %0d", id);
  endfunction

endclass

module tb_oop;
  initial begin
    parent_packet p;
    child_packet c; // Child handle

    c = new(100, 5); // Instantiate child

    p = c; // Parent handle points to child object

    // Calls child's display because method is virtual
    p.display();
  end
endmodule