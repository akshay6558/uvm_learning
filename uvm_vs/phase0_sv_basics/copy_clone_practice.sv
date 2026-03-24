// Phase 0: SystemVerilog Copy/Clone Practice

class Config;
  int baud_rate;

  // TODO 1: Implement a `copy()` method for the Config class

endclass

class UART_Agent;
  int id;
  Config cfg;

  function new(int _id);
    id = _id;
    cfg = new();
  endfunction

  // TODO 2: Implement a `copy()` method for UART_Agent that performs a DEEP COPY


  // TODO 3: Implement a `clone()` method for UART_Agent that returns a new deep-copied object


  function void print();
    $display("Agent ID: %0d, Baud Rate: %0d", id, cfg.baud_rate);
  endfunction
endclass

module copy_test;
  initial begin
    UART_Agent a1, a2, a3;

    a1 = new(1);
    a1.cfg.baud_rate = 9600;

    // --- SHALLOW COPY TEST ---
    a2 = new a1;
    a2.id = 2;
    a2.cfg.baud_rate = 115200; // This will unintentionally change a1's baud rate!

    $display("After Shallow Copy Modification:");
    a1.print(); // Expected: 115200 (BUG)
    a2.print(); // Expected: 115200

    // --- DEEP COPY / CLONE TEST ---
    // Reset a1
    a1.cfg.baud_rate = 9600;

    // TODO 4: Use your clone() method to create a1 into a3
    // a3 = ...

    if (a3 != null) begin
      a3.id = 3;
      a3.cfg.baud_rate = 115200; // Should NOT affect a1

      $display("\nAfter Clone Modification:");
      a1.print(); // Expected: 9600 (Safe!)
      a3.print(); // Expected: 115200
    end else begin
      $display("\nClone method not implemented yet.");
    end

    $display("Copy/Clone Test Completed");
  end
endmodule
