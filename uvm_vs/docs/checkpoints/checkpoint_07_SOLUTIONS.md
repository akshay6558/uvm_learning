# Checkpoint 7 Solutions

## Task 1: Class Memory Model
**Question 1:** At the end of the `initial` block, what is the value of `pkt_a.id`?

**Answer:** `20`.
**Explanation:** `pkt_a` and `pkt_b` are handles. When `pkt_b = pkt_a;` is executed, both handles point to the same object in memory. Modifying `pkt_b.id` modifies the single shared object.

---

## Task 2: Polymorphism Check
**Question 2:** What will be printed by the `a.speak();` call? Why?

**Answer:** `"Animal Sound"`.
**Explanation:** Because the `speak()` method in the base class `animal` is **not** declared as `virtual`. Without `virtual`, the compiler decides which method to call based on the type of the *handle* (`animal`), not the object it points to (`dog`). To print "Bark", the base class method must be `virtual function void speak();`.

---

## Task 3: Queue Operations
**Question 3:** What number is printed by the `$display` statement?

**Answer:** `2`.
**Explanation:**
1. `push_back(1)` -> `{1}`
2. `push_back(2)` -> `{1, 2}`
3. `push_front(0)` -> `{0, 1, 2}`
4. `pop_back()` removes and returns the last element, which is `2`. The queue becomes `{0, 1}`.

---

## Task 4: Associative Arrays
**Question 4:** How would you check if the key `"bananas"` exists in this array without throwing an out-of-bounds error?

**Answer:** Using the `exists()` method.
```systemverilog
if (my_assoc.exists("bananas")) begin
  // Do something
end
```