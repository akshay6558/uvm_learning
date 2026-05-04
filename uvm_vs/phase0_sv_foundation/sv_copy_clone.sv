// Practice File: SV Copy vs Clone
// Objective: Implement shallow and deep copy

class Payload;
    int data;
endclass

class Packet;
    int id;
    Payload p;

    function new();
        p = new();
    endfunction

    // TODO 1: Implement a custom deep `copy` function
    // It should take a `Packet` handle as an argument
    // Copy the `id` and deep copy the payload `p`
    function void copy(Packet rhs);
        // Your code here
    endfunction
endclass

module tb;
    initial begin
        Packet p1, p_shallow, p_deep;

        p1 = new();
        p1.id = 1;
        p1.p.data = 100;

        // TODO 2: Perform a shallow copy of p1 into p_shallow using `new`

        // TODO 3: Create p_deep and use your custom `copy` method to deep copy p1

        // TODO 4: Change p1.p.data to 200. Print the data values for all three packets.
        // What do you observe about p_shallow.p.data vs p_deep.p.data?
    end
endmodule
