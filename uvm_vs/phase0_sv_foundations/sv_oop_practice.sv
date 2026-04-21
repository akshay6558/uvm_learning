// sv_oop_practice.sv

// ==========================================
// OOP Practice
// ==========================================

// TODO 1: Create a base class named `transaction`
// - Add an integer property `id`
// - Add an integer property `data`
// - Add a virtual function `void print()` that displays the id and data

// TODO 2: Create a derived class `extended_transaction` extending from `transaction`
// - Add an integer property `address`
// - Override the `print()` function to also display the address

// TODO 3: Create a module `test_oop`
// - Inside an `initial` block:
//   - Instantiate a base class handle and an extended class handle
//   - Create an object of `extended_transaction`
//   - Assign values to id, data, and address
//   - Assign the extended class handle to the base class handle (polymorphism)
//   - Call `print()` using the base class handle. Observe which print gets called!
