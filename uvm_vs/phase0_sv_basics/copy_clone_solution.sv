// Phase 0: SystemVerilog Copy/Clone Solution

class Config;
  int baud_rate;

  function void copy(Config rhs);
    this.baud_rate = rhs.baud_rate;
  endfunction
endclass

class UART_Agent;
  int id;
  Config cfg;

  function new(int _id);
    id = _id;
    cfg = new();
  endfunction

  function void copy(UART_Agent rhs);
    this.id = rhs.id;
    this.cfg.copy(rhs.cfg); // DEEP COPY: Call copy on nested object
  endfunction

  function UART_Agent clone();
    UART_Agent temp = new(this.id);
    temp.copy(this);
    return temp;
  endfunction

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
    a1.print(); // Output: 115200 (BUG)
    a2.print(); // Output: 115200

    // --- DEEP COPY / CLONE TEST ---
    // Reset a1
    a1.cfg.baud_rate = 9600;

    a3 = a1.clone(); // Instantiate AND Deep Copy

    a3.id = 3;
    a3.cfg.baud_rate = 115200; // Should NOT affect a1

    $display("\nAfter Clone Modification:");
    a1.print(); // Output: 9600 (Safe!)
    a3.print(); // Output: 115200

    $display("Copy/Clone Test Completed");
  end
endmodule
