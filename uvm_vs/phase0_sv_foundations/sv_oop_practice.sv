// -------------------------------------------------------------------------
// Phase 0: SystemVerilog OOP Practice
// -------------------------------------------------------------------------

module sv_oop_practice;

  // -----------------------------------------------------------------------
  // TODO 1: Create a Base Class
  // Create a class named 'base_packet'
  // - Add a property: bit [31:0] addr
  // - Add a virtual function void print() that displays "Base Packet: addr = <addr>"
  // -----------------------------------------------------------------------

  // // Write your code here

  // -----------------------------------------------------------------------
  // TODO 2: Create a Derived Class
  // Create a class named 'axi_packet' that extends 'base_packet'
  // - Add a property: bit [3:0] id
  // - Override the print() function to display "AXI Packet: addr = <addr>, id = <id>"
  // -----------------------------------------------------------------------

  // // Write your code here

  initial begin
    // ---------------------------------------------------------------------
    // TODO 3: Polymorphism in Action
    // - Declare a handle of type 'base_packet' named 'bp'
    // - Declare a handle of type 'axi_packet' named 'ap'
    // - Instantiate 'ap' using new()
    // - Assign addr = 32'hDEADBEEF and id = 4'hA to 'ap'
    // - Assign 'bp = ap'
    // - Call 'bp.print()'
    // What is printed? (Write as a comment)
    // ---------------------------------------------------------------------

    // // Write your code here

  end

endmodule
