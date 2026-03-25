# Advanced SystemVerilog Data Structures

SystemVerilog provides powerful built-in data structures essential for verification, especially when dealing with transactions and memory modeling.

## 1. Dynamic Arrays

Dynamic arrays are sized at runtime rather than at compile time.

**Syntax & Key Methods:**
```systemverilog
int my_array[]; // Declaration

// Allocation
my_array = new[5];

// Initialization
foreach(my_array[i])
  my_array[i] = i * 2;

// Key Methods
$display("Size: %0d", my_array.size()); // Returns 5
my_array.delete();                     // Frees memory
```

**Use Case:** Passing variable-length payload arrays to a sequence item.

## 2. Queues

Queues are variable-size ordered collections (FIFO or LIFO) that grow and shrink automatically. They are heavily used in UVM (e.g., driver item queues, scoreboards).

**Syntax & Key Methods:**
```systemverilog
int my_queue[$]; // Declaration

// Initialization
my_queue = '{1, 2, 3};

// Key Methods
my_queue.push_back(4);     // Adds 4 to end: {1, 2, 3, 4}
my_queue.push_front(0);    // Adds 0 to start: {0, 1, 2, 3, 4}
int x = my_queue.pop_front(); // Removes 0, queue is now: {1, 2, 3, 4}
int y = my_queue.pop_back();  // Removes 4, queue is now: {1, 2, 3}
my_queue.insert(1, 10);       // Inserts 10 at index 1: {1, 10, 2, 3}
my_queue.delete(2);           // Deletes element at index 2: {1, 10, 3}

// Finding size
int s = my_queue.size();      // Returns 3
```

**Use Case:** Scoreboards (FIFO), transaction buffers, waiting queues.

## 3. Associative Arrays

Associative arrays use a data type as an index rather than a continuous integer range. They are sparse arrays that allocate memory only when elements are written. They act like dictionaries or hash maps.

**Syntax & Key Methods:**
```systemverilog
// Declaration: type array_name [index_type];
int mem[longint];     // Integer values indexed by longint
string names[string]; // String values indexed by string

// Assignment
mem[64'hA000_0000] = 32'hFFFF_FFFF;
mem[64'hB000_1234] = 32'h1234_5678;

// Key Methods
if (mem.exists(64'hA000_0000))
  $display("Address exists in memory.");

longint idx;
if (mem.first(idx)) begin
  $display("First entry index: %0h, Value: %0h", idx, mem[idx]);
end

mem.delete(64'hA000_0000); // Delete specific entry
mem.delete();              // Delete all entries
```

**Use Case:** Modeling large memory maps (sparse memory), lookup tables, scoreboards matching transaction IDs.
