// Phase 0: SV OOP Practice - SOLUTIONS

module sv_oop_practice_SOLUTIONS;

  class Transaction;
    rand bit [31:0] addr;

    function new(bit [31:0] a = 0);
      addr = a;
    endfunction

    // Solution 1
    virtual function void display();
      $display("Transaction - Addr: %0h", addr);
    endfunction

    // Solution 2
    virtual function Transaction clone();
      Transaction t = new();
      t.addr = this.addr;
      return t;
    endfunction
  endclass

  // Solution 3
  class WriteTransaction extends Transaction;
    rand bit [31:0] data;

    // Solution 4
    function new(bit [31:0] a = 0, bit [31:0] d = 0);
      super.new(a);
      data = d;
    endfunction

    // Solution 5
    virtual function void display();
      $display("WriteTransaction - Addr: %0h, Data: %0h", addr, data);
    endfunction

    // Solution 6
    virtual function Transaction clone();
      WriteTransaction wt = new();
      wt.addr = this.addr;
      wt.data = this.data;
      return wt;
    endfunction
  endclass

  initial begin
    Transaction tr_base;
    WriteTransaction wr_tr1, wr_tr2;

    $display("--- Starting OOP Practice ---");

    // Solution 7
    wr_tr1 = new(32'hAA, 32'hBB);

    // Solution 8
    wr_tr1.display();

    // Solution 9
    // clone returns a base handle, so we must downcast
    if (!$cast(wr_tr2, wr_tr1.clone())) begin
      $error("Cast failed!");
    end

    // Solution 10
    wr_tr2.data = 32'hCC;
    $display("After Modifying wr_tr2:");
    wr_tr1.display(); // Should still be BB
    wr_tr2.display(); // Should be CC

    $display("--- OOP Practice Done ---");
  end

endmodule
