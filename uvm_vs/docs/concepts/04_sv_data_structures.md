# Concept 4: SystemVerilog Data Structures

SystemVerilog provides several dynamic data structures that are incredibly useful for verification, specifically: Queues, Dynamic Arrays, and Associative Arrays.

## 1. Queues (`$`)

A queue is a variable-size, ordered collection of homogeneous elements. It's like a dynamic array but optimized for adding and removing elements from the front or back.

**Syntax:** `data_type queue_name[$];`

```systemverilog
int my_queue[$];        // Declare a queue of integers
my_queue = {1, 2, 3};   // Initialize queue with values

// Key Queue Methods:
my_queue.push_back(4);  // Adds '4' to the end: {1, 2, 3, 4}
my_queue.push_front(0); // Adds '0' to the front: {0, 1, 2, 3, 4}

int val = my_queue.pop_back();   // Removes and returns last element ('4')
int val = my_queue.pop_front();  // Removes and returns first element ('0')

my_queue.insert(1, 99); // Inserts '99' at index 1: {1, 99, 2, 3}
my_queue.delete(1);     // Deletes element at index 1: {1, 2, 3}
```

### Use Case for Queues:
- **Scoreboards:** Storing expected transactions until they match actual ones.
- **FIFOs:** Modeling hardware FIFOs in testbenches.

```mermaid
graph LR
    A[Queue] --> B[Front]
    B --> C(1)
    C --> D(2)
    D --> E(3)
    E --> F[Back]
    A -.->|pop_front| G(Removes 1)
    A -.->|push_back| H(Adds 4)
```

## 2. Dynamic Arrays (`new[]`)

A dynamic array is an array whose size can be set or changed during runtime.

**Syntax:** `data_type array_name[];`

```systemverilog
int dyn_arr[];           // Declare a dynamic array (size is 0)
dyn_arr = new[5];        // Allocate space for 5 elements
dyn_arr = {10, 20, 30, 40, 50}; // Initialize values

// Key Methods:
$display(dyn_arr.size()); // Prints '5'
dyn_arr.delete();         // Deallocates the array (size becomes 0)

// Resizing while keeping old elements:
dyn_arr = new[10](dyn_arr); // Copies old elements, sizes to 10
```

### Use Case for Dynamic Arrays:
- **Payloads:** Storing variable-length packet data (like AXI burst data).

## 3. Associative Arrays (Hashes/Dictionaries)

An associative array does not have contiguous memory allocation. Elements are stored and accessed using a "key" of any data type (not just contiguous integers). It's a key-value store.

**Syntax:** `data_type array_name[key_type];`

```systemverilog
int memory[int];           // Key = int, Value = int
string dictionary[string]; // Key = string, Value = string

// Assigning values using keys:
memory[32'hA000] = 55; // Store 55 at address 0xA000
memory[32'hB000] = 99; // Store 99 at address 0xB000

// Key Methods:
if (memory.exists(32'hA000)) begin // Check if key exists
  $display("Found value: %0d", memory[32'hA000]);
end

memory.delete(32'hA000); // Remove entry
```

### Use Case for Associative Arrays:
- **Sparse Memories:** Modeling a huge address space (e.g., 4GB RAM) where you only access a few addresses.
- **Lookups:** Mapping string names to integer IDs or objects.

```mermaid
graph TD
    A[Associative Array `memory`] --> B{Key: 32'hA000}
    B --> C(Value: 55)
    A --> D{Key: 32'hB000}
    D --> E(Value: 99)
    A -.-> F{Key: 32'hC000}
    F -.-> G(Value: null)
```

## Summary Table

| Data Structure     | Indexing Type       | Size           | Best For                               |
|--------------------|---------------------|----------------|----------------------------------------|
| **Queue**          | Integer (0 to N)    | Dynamic        | FIFOs, Scoreboards, push/pop operations|
| **Dynamic Array**  | Integer (0 to N)    | Settable/Fixed | Variable-length payloads/bursts        |
| **Assoc. Array**   | Any type (Key/Val)  | Sparse         | Huge address spaces, Dictionary lookups|
