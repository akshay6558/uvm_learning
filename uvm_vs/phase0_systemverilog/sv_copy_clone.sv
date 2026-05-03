// ============================================================================
// SystemVerilog Copy & Clone Practice
// ============================================================================
// Objective: Understand shallow copy vs deep copy, and implement a custom copy function.
// ============================================================================

module sv_copy_clone_practice;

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

    // TODO 1: Implement a custom deep copy function that takes a packet handle as an argument.
    // It should copy 'id' and create a NEW payload object with the same data.

    // TODO 2: Implement a 'clone' function that creates a new packet, calls the copy function,
    // and returns the new packet.

  endclass

  initial begin
    // TODO 3: Declare handles for packet: pkt1, pkt2 (for shallow copy), pkt3 (for deep copy/clone).

    // TODO 4: Instantiate pkt1 with id=1, data=100.

    // TODO 5: Perform a SHALLOW copy from pkt1 to pkt2 using the 'new' operator.

    // TODO 6: Perform a DEEP copy/clone from pkt1 to pkt3 using your implemented function.

    // TODO 7: Modify pkt1's payload data to 999.

    // TODO 8: Print the payload data of pkt1, pkt2, and pkt3. Observe which ones changed.


    $display("Copy/Clone practice completed.");
    $finish;
  end

endmodule
