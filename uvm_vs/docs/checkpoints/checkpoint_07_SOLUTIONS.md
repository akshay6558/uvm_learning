# Checkpoint 07: SystemVerilog Foundation - SOLUTIONS

## Question 1: OOP Handles vs Objects
Given the following code:
```systemverilog
class my_packet;
  int id;
endclass

my_packet p1, p2;
initial begin
  p1 = new();
  p1.id = 5;
  p2 = p1;
  p2.id = 10;
  $display(p1.id);
end
```
What will be printed and why?

**Solution:**
It will print `10`.
`p1` and `p2` are handles. `p1 = new()` creates one object in memory. `p2 = p1` makes `p2` point to the *exact same* object. Changing `p2.id` changes the single shared object, so `p1.id` also reflects that change.

## Question 2: Copying
You have a packet class containing a header sub-object. You want to duplicate the packet. Should you use shallow copy (`p2 = new p1;`) or deep copy (`p2 = p1.clone();`)? Explain the difference in what happens to the header sub-object.

**Solution:**
You should use a **deep copy**.
If you use a shallow copy, the `p2` packet is a new object, but its header handle will still point to `p1`'s header object in memory (they share the header).
If you use a deep copy (properly implemented), `p2` gets its own newly allocated packet object AND its own newly allocated header object.

## Question 3: Queues
Write the SV code to declare an integer queue, push the numbers 1 and 2 to the back of it, and then pop the first element.

**Solution:**
```systemverilog
int my_q[$];
my_q.push_back(1);
my_q.push_back(2);
int val = my_q.pop_front(); // val will be 1
```

## Question 4: Associative Arrays
Why would we use an associative array over a dynamic array when modeling a 4GB memory space where we only write to 10 random addresses?

**Solution:**
A dynamic array of 4GB would try to allocate 4GB of physical RAM on your host machine just to simulate the memory, causing an out-of-memory crash.
An associative array is sparse. It only allocates memory for the specific indexes (addresses) you actually use. Writing to 10 addresses only uses memory for 10 entries, saving massive amounts of RAM.
