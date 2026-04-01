# Checkpoint 7: OOP & Data Structures

## Task 1: Class Memory Model
Look at the following SystemVerilog code and answer the questions.

```systemverilog
class my_packet;
  int id;
endclass

initial begin
  my_packet pkt_a, pkt_b;
  pkt_a = new();
  pkt_a.id = 10;

  pkt_b = pkt_a;
  pkt_b.id = 20;
end
```

**Question 1:** At the end of the `initial` block, what is the value of `pkt_a.id`?
Your Answer:
[Type your answer here]

---

## Task 2: Polymorphism Check
```systemverilog
class animal;
  function void speak();
    $display("Animal Sound");
  endfunction
endclass

class dog extends animal;
  function void speak();
    $display("Bark");
  endfunction
endclass

initial begin
  animal a;
  dog d;
  d = new();
  a = d;
  a.speak();
end
```

**Question 2:** What will be printed by the `a.speak();` call? Why?
Your Answer:
[Type your answer here]

---

## Task 3: Queue Operations
```systemverilog
int my_q[$];
initial begin
  my_q.push_back(1);
  my_q.push_back(2);
  my_q.push_front(0);
  // Current state?
  $display(my_q.pop_back());
end
```

**Question 3:** What number is printed by the `$display` statement?
Your Answer:
[Type your answer here]

---

## Task 4: Associative Arrays
```systemverilog
int my_assoc [string];
initial begin
  my_assoc["apples"] = 5;
  my_assoc["oranges"] = 10;
end
```

**Question 4:** How would you check if the key `"bananas"` exists in this array without throwing an out-of-bounds error?
Your Answer:
[Type your answer here]