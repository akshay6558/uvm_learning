// SystemVerilog Copy and Clone Practice File

module sv_copy_clone_practice;

  // NESTED CLASS
  class axi_header;
    int id;
    bit [3:0] qos;

    function new(int id = 0, bit[3:0] qos = 0);
      this.id = id;
      this.qos = qos;
    endfunction

    // TODO 1: Implement a custom deep 'copy' function for the header that returns an axi_header object.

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

    // TODO 2: Implement a custom deep 'copy' function for axi_transaction.
    // Make sure to correctly copy the nested 'header' object to avoid shallow copy bugs!

  endclass

  initial begin
    axi_transaction tx1, tx_shallow, tx_deep;

    // Setup initial transaction
    tx1 = new(32'h1000, 32'hAA);
    tx1.header.id = 5;

    // TODO 3: Perform a SHALLOW COPY of tx1 into tx_shallow using the 'new' operator syntax.


    // TODO 4: Perform a DEEP COPY of tx1 into tx_deep using your custom copy() method.


    // Modifying the original object
    tx1.addr = 32'h2000;
    tx1.header.id = 99;

    // TODO 5: Add print statements to check the values of tx_shallow.addr, tx_shallow.header.id,
    // tx_deep.addr, and tx_deep.header.id.
    // Think about what values you expect them to hold based on the type of copy performed.

  end

endmodule
