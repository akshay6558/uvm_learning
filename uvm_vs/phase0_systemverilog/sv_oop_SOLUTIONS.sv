// SystemVerilog OOP Solution File

module sv_oop_practice_solutions;

  // BASE CLASS
  class axi_base_tx;
    bit [31:0] addr;
    bit [31:0] data;
    bit        write_en;

    // TODO 1: Create a custom constructor
    function new(bit[31:0] addr = 0, bit[31:0] data = 0, bit write_en = 0);
      this.addr = addr;
      this.data = data;
      this.write_en = write_en;
    endfunction

    // TODO 2: Create a virtual function named 'display'
    virtual function void display();
      $display("[axi_base_tx] Addr: %0h, Data: %0h, Write: %0b", addr, data, write_en);
    endfunction
  endclass

  // DERIVED CLASS
  class axi_burst_tx extends axi_base_tx;
    int burst_len;

    // TODO 3: Create a constructor
    function new(bit[31:0] addr = 0, bit[31:0] data = 0, bit write_en = 0, int burst_len = 1);
      super.new(addr, data, write_en);
      this.burst_len = burst_len;
    endfunction

    // TODO 4: Override the 'display' function.
    virtual function void display();
      super.display();
      $display("[axi_burst_tx] Burst Length: %0d", burst_len);
    endfunction
  endclass

  initial begin
    axi_base_tx base_tx;
    axi_burst_tx burst_tx;

    // TODO 5: Instantiate the burst_tx object
    burst_tx = new(32'h1000, 32'hAABBCCDD, 1, 4);

    // TODO 6: Demonstrate polymorphism
    base_tx = burst_tx; // Polymorphism: Base handle points to derived object

    $display("Calling display via base class handle:");
    base_tx.display();
    // EXPECTATION: Because display() is virtual in the base class, SystemVerilog
    // resolves the method call based on the *object type* (axi_burst_tx), not the
    // *handle type* (axi_base_tx). Both base properties and burst_len will print.
  end

endmodule
