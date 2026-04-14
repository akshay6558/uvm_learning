// SOLUTIONS: SystemVerilog OOP Basics

// Base class
class animal;
  string name;

  function new(string n);
    name = n;
  endfunction

  // TODO 1: Declare a virtual method called 'make_sound'
  // that prints "Animal sound".
  virtual function void make_sound();
    $display("%s makes an Animal sound", name);
  endfunction
endclass

// Derived class
class dog extends animal;

  function new(string n);
    super.new(n);
  endfunction

  // TODO 2: Override the 'make_sound' method
  // to print "Woof!" instead.
  function void make_sound();
    $display("%s says: Woof!", name);
  endfunction
endclass

// Derived class
class cat extends animal;

  function new(string n);
    super.new(n);
  endfunction

  // TODO 3: Override the 'make_sound' method
  // to print "Meow!" instead.
  function void make_sound();
    $display("%s says: Meow!", name);
  endfunction
endclass

module test_oop;
  initial begin
    // Array of base class handles
    animal zoo[2];

    // TODO 4: Instantiate a dog named "Buddy" and put it in zoo[0]
    zoo[0] = new("Buddy");

    // TODO 5: Instantiate a cat named "Whiskers" and put it in zoo[1]
    zoo[1] = new("Whiskers");

    // TODO 6: Loop through the 'zoo' array and call 'make_sound' for each element.
    foreach (zoo[i]) begin
      zoo[i].make_sound();
    end

  end
endmodule
