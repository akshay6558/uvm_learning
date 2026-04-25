# Checkpoint 7: Scoreboards and Analysis Ports

Test your understanding of UVM scoreboards and analysis ports. Write your answers below each question.

### Question 1
Why do monitors use `uvm_analysis_port` instead of standard blocking TLM ports (like `uvm_put_port`)?

**Your Answer:**
[Write your answer here]


### Question 2
You have a scoreboard with two analysis imports of type `uvm_analysis_imp#(axi_seq_item, my_scoreboard)`. When the `write()` function is called, how does the scoreboard know which port the data came from?

**Your Answer:**
[Write your answer here]


### Question 3
What is the purpose of the `` `uvm_analysis_imp_decl `` macro? Give an example of how it alters the required implementation function.

**Your Answer:**
[Write your answer here]


### Question 4
Look at the following code snippet inside a scoreboard's `write_expected` function:

```systemverilog
function void write_expected(axi_seq_item req);
  expected_queue.push_back(req);
endfunction
```

What is the critical bug in this implementation? Explain why it will cause problems and how to fix it.

**Your Answer:**
[Write your answer here]
