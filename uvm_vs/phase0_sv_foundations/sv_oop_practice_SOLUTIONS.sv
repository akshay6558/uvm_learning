// -------------------------------------------------------------------------
// Phase 0: SystemVerilog OOP Solutions
// -------------------------------------------------------------------------

module sv_oop_practice_SOLUTIONS;

  // -----------------------------------------------------------------------
  // TODO 1: Create a Base Class
  // -----------------------------------------------------------------------
  class base_packet;
    bit [31:0] addr;

    virtual function void print();
      $display("Base Packet: addr = %0h", addr);
    endfunction
  endclass

  // -----------------------------------------------------------------------
  // TODO 2: Create a Derived Class
  // -----------------------------------------------------------------------
  class axi_packet extends base_packet;
    bit [3:0] id;

    virtual function void print();
      $display("AXI Packet: addr = %0h, id = %0h", addr, id);
    endfunction
  endclass

  initial begin
    // ---------------------------------------------------------------------
    // TODO 3: Polymorphism in Action
    // ---------------------------------------------------------------------
    base_packet bp;
    axi_packet ap;

    ap = new();
    ap.addr = 32'hDEADBEEF;
    ap.id = 4'hA;

    bp = ap;
    bp.print(); // Prints: AXI Packet: addr = deadbeef, id = a
                // Because print() is virtual, it looks at the object type (axi_packet)
                // not the handle type (base_packet).
  end

endmodule
