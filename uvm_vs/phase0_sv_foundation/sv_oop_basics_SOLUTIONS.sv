// Solution: SV OOP Basics

class packet;
    int id;
    string name;

    virtual function void print();
        $display("Packet ID: %0d, Name: %s", id, name);
    endfunction
endclass

class burst_packet extends packet;
    int burst_len;

    virtual function void print();
        $display("Packet ID: %0d, Name: %s, Burst Length: %0d", id, name, burst_len);
    endfunction
endclass

module tb;
    initial begin
        packet p;
        burst_packet bp;
        packet base_handle; // To demonstrate polymorphism

        p = new();
        p.id = 1;
        p.name = "BasePacket";

        bp = new();
        bp.id = 2;
        bp.name = "BurstPacket";
        bp.burst_len = 16;

        $display("--- Calling print on actual types ---");
        p.print();
        bp.print();

        $display("\n--- Calling print using base handle (Polymorphism) ---");
        base_handle = bp; // Assigning derived object to base handle
        base_handle.print(); // Should call burst_packet's print due to 'virtual'
    end
endmodule
