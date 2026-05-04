// Solution: SV Data Structures

module tb;
    // 1: Queue declaration
    int my_queue[$];

    // 2: Associative array declaration
    logic [31:0] memory_map[int];

    initial begin
        // 3: Push values
        my_queue.push_back(10);
        my_queue.push_back(20);
        my_queue.push_back(30);
        $display("Queue size after pushes: %0d", my_queue.size());

        // 4: Pop and print
        $display("Popped value: %0d", my_queue.pop_front());
        $display("Queue size after pop: %0d", my_queue.size());

        // 5: Add to memory map
        memory_map[32'h1000] = 32'hDEADBEEF;

        // 6: Add another value
        memory_map[32'h2000] = 32'hCAFEBABE;

        // 7: Check existence
        if (memory_map.exists(32'h1000)) begin
            $display("Value at 0x1000: %h", memory_map[32'h1000]);
        end else begin
            $display("Address 0x1000 not found!");
        end
    end
endmodule
