// SystemVerilog Copy and Clone Solutions File

module sv_copy_clone_solutions;

  // NESTED CLASS
  class axi_header;
    int id;
    bit [3:0] qos;

    function new(int id = 0, bit[3:0] qos = 0);
      this.id = id;
      this.qos = qos;
    endfunction

    // TODO 1: Implement custom deep copy for header
    function axi_header copy();
      axi_header h = new();
      h.id = this.id;
      h.qos = this.qos;
      return h;
    endfunction
  endclass

  // MAIN TRANSACTION CLASS
  class axi_transaction;
    bit [31:0] addr;
    bit [31:0] data;
    axi_header header; // Handle to nested class

    function new(bit[31:0] addr = 0, bit[31:0] data = 0);
      this.addr = addr;
      this.data = data;
      header = new();
    endfunction

    // TODO 2: Implement custom deep copy for axi_transaction
    function axi_transaction copy();
      axi_transaction tx = new();
      tx.addr = this.addr;
      tx.data = this.data;
      // CRITICAL: Call the nested object's copy method!
      tx.header = this.header.copy();
      return tx;
    endfunction
  endclass

  initial begin
    axi_transaction tx1, tx_shallow, tx_deep;

    // Setup initial transaction
    tx1 = new(32'h1000, 32'hAA);
    tx1.header.id = 5;

    // TODO 3: SHALLOW COPY
    tx_shallow = new tx1;

    // TODO 4: DEEP COPY
    tx_deep = tx1.copy();

    // Modifying the original object
    tx1.addr = 32'h2000;
    tx1.header.id = 99;

    // TODO 5: Print and analyze
    $display("=== Original Modified ===");
    $display("tx1 Addr: %0h, ID: %0d", tx1.addr, tx1.header.id); // Expect: 2000, 99

    $display("=== Shallow Copy ===");
    $display("tx_shallow Addr: %0h", tx_shallow.addr); // Expect: 1000 (copied before modification)
    $display("tx_shallow ID: %0d", tx_shallow.header.id); // Expect: 99! (Shares handle with tx1)

    $display("=== Deep Copy ===");
    $display("tx_deep Addr: %0h", tx_deep.addr); // Expect: 1000
    $display("tx_deep ID: %0d", tx_deep.header.id); // Expect: 5 (Copied own instance of header before modification)

  end

endmodule
