`ifndef AXI_COVERAGE_SOLUTION_SV
`define AXI_COVERAGE_SOLUTION_SV

// include transaction type
// `include "../phase1_foundation/axi_seq_item.sv"

// TODO 4: Extend the class from uvm_subscriber parameterized with axi_seq_item
class axi_coverage_solution extends uvm_subscriber #(axi_seq_item);
  `uvm_component_utils(axi_coverage_solution)

  // Declare a transaction handle to hold the incoming item for sampling
  axi_seq_item m_item;

  // TODO 5: Define a covergroup named cg_axi_transaction
  covergroup cg_axi_transaction;

    // 1. Create a coverpoint for write_enable (bins: write_op=1, read_op=0)
    cp_op_type: coverpoint m_item.write_enable {
      bins write_op = {1};
      bins read_op  = {0};
    }

    // 2. Create a coverpoint for bresp (bins: okay=0, exokay=1, slverr=2, decerr=3)
    cp_resp: coverpoint m_item.bresp {
      bins okay   = {0}; // OKAY
      bins exokay = {1}; // EXOKAY
      bins slverr = {2}; // SLVERR
      bins decerr = {3}; // DECERR
    }

    // 3. Create a cross between the write_enable coverpoint and the bresp coverpoint
    cross_op_resp: cross cp_op_type, cp_resp;

  endgroup

  function new(string name, uvm_component parent);
    super.new(name, parent);
    // Instantiate the covergroup
    cg_axi_transaction = new();
  endfunction

  // TODO 6: Implement the required write() function for the subscriber
  virtual function void write(axi_seq_item t);
    // 1. Assign the incoming transaction 't' to 'm_item'
    m_item = t;

    // 2. Call the sample() method on your covergroup
    cg_axi_transaction.sample();
  endfunction

endclass
`endif
