// ============================================================================
// SystemVerilog Copy & Clone Solutions
// ============================================================================

module sv_copy_clone_solutions;

  // Class containing some payload
  class payload;
    int data;
    function new(int d);
      data = d;
    endfunction
  endclass

  // Main packet class
  class packet;
    int id;
    payload p;

    function new(int i, int d);
      id = i;
      p = new(d);
    endfunction

    // SOLUTION 1: Deep copy
    function void copy(packet rhs);
      if (rhs == null) return;
      this.id = rhs.id;
      this.p = new(rhs.p.data); // Create new object for deep copy
    endfunction

    // SOLUTION 2: Clone
    function packet clone();
      packet tmp;
      tmp = new(0,0); // Dummy initialization
      tmp.copy(this);
      return tmp;
    endfunction

  endclass

  initial begin
    // SOLUTION 3
    packet pkt1, pkt2, pkt3;

    // SOLUTION 4
    pkt1 = new(1, 100);

    // SOLUTION 5: Shallow copy
    pkt2 = new pkt1;

    // SOLUTION 6: Deep copy / Clone
    pkt3 = pkt1.clone();

    // SOLUTION 7
    pkt1.p.data = 999;

    // SOLUTION 8
    $display("pkt1 data: %0d", pkt1.p.data); // 999
    $display("pkt2 data (Shallow): %0d", pkt2.p.data); // 999 (affected)
    $display("pkt3 data (Deep): %0d", pkt3.p.data); // 100 (unaffected)

    $display("Copy/Clone practice solutions executed.");
    $finish;
  end

endmodule
