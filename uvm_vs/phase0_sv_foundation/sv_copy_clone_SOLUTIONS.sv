// Solution: SV Copy vs Clone

class Payload;
    int data;
endclass

class Packet;
    int id;
    Payload p;

    function new();
        p = new();
    endfunction

    // Deep copy implementation
    function void copy(Packet rhs);
        if (rhs == null) return;
        this.id = rhs.id;
        // Deep copy the nested object!
        this.p.data = rhs.p.data;
    endfunction
endclass

module tb;
    initial begin
        Packet p1, p_shallow, p_deep;

        p1 = new();
        p1.id = 1;
        p1.p.data = 100;

        // Shallow copy
        p_shallow = new p1;

        // Deep copy
        p_deep = new();
        p_deep.copy(p1);

        // Modify original nested object
        p1.p.data = 200;

        $display("Original p1 data: %0d", p1.p.data);
        $display("Shallow copy p_shallow data: %0d", p_shallow.p.data); // Will be 200!
        $display("Deep copy p_deep data: %0d", p_deep.p.data);       // Will remain 100!
    end
endmodule
