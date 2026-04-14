// Practice: SystemVerilog OOP Basics
// Objective: Implement inheritance and polymorphism.

// Base class
class animal;
  string name;

  function new(string n);
    name = n;
  endfunction

  // TODO 1: Declare a virtual method called 'make_sound'
  // that prints "Animal sound".

endclass

// Derived class
class dog extends animal;

  function new(string n);
    super.new(n);
  endfunction

  // TODO 2: Override the 'make_sound' method
  // to print "Woof!" instead.

endclass

// Derived class
class cat extends animal;

  function new(string n);
    super.new(n);
  endfunction

  // TODO 3: Override the 'make_sound' method
  // to print "Meow!" instead.

endclass

module test_oop;
  initial begin
    // Array of base class handles
    animal zoo[2];

    // TODO 4: Instantiate a dog named "Buddy" and put it in zoo[0]

    // TODO 5: Instantiate a cat named "Whiskers" and put it in zoo[1]

    // TODO 6: Loop through the 'zoo' array and call 'make_sound' for each element.
    // If polymorphism is working, it should print "Woof!" then "Meow!".

  end
endmodule
