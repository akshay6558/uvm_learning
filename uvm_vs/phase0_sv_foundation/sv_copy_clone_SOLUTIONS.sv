// Solution: SystemVerilog Copy vs Clone

class inner_config;
  int delay = 5;
endclass

class my_txn;
  int id;
  inner_config cfg;

  function new(int _id = 0);
    id = _id;
    cfg = new();
  endfunction

  function void copy(my_txn src);
    this.id = src.id;
    this.cfg = new(); // Create independent inner object
    this.cfg.delay = src.cfg.delay; // Copy inner value
  endfunction
endclass

module tb_copy;
  initial begin
    my_txn t1, t2_shallow, t3_deep;

    t1 = new(100);
    t1.cfg.delay = 10;

    // Shallow copy
    t2_shallow = new t1;

    // Deep copy
    t3_deep = new();
    t3_deep.copy(t1);

    // Modify original
    t1.cfg.delay = 99;

    // Verification
    $display("t1 delay: %0d", t1.cfg.delay); // 99
    $display("t2_shallow delay: %0d", t2_shallow.cfg.delay); // 99 (Shared inner object)
    $display("t3_deep delay: %0d", t3_deep.cfg.delay); // 10 (Independent inner object)
  end
endmodule
