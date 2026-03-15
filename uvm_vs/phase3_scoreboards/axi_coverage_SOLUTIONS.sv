`ifndef AXI_COVERAGE_SOLUTIONS_SV
`define AXI_COVERAGE_SOLUTIONS_SV

class axi_coverage extends uvm_subscriber #(axi_seq_item);
  `uvm_component_utils(axi_coverage)

  // A local variable to hold the transaction for sampling
  axi_seq_item m_item;

  // SOLUTION 1: Declare the covergroup named 'axi_cg'
  covergroup axi_cg;
    // Coverpoint for read/write
    cp_we: coverpoint m_item.write_enable {
      bins read  = {0};
      bins write = {1};
    }

    // Coverpoint for addresses
    cp_addr: coverpoint m_item.addr {
      bins low_addr  = {[32'h0000_0000 : 32'h3FFF_FFFF]};
      bins mid_addr  = {[32'h4000_0000 : 32'h7FFF_FFFF]};
      bins high_addr = {[32'h8000_0000 : 32'hFFFF_FFFF]};
    }

    // Coverpoint for Write Response (0 = OKAY)
    cp_bresp: coverpoint m_item.bresp {
      bins okay   = {2'b00};
      bins exokay = {2'b01};
      bins slverr = {2'b10};
      bins decerr = {2'b11};
    }

    // Coverpoint for Read Response (0 = OKAY)
    cp_rresp: coverpoint m_item.rresp {
      bins okay   = {2'b00};
      bins exokay = {2'b01};
      bins slverr = {2'b10};
      bins decerr = {2'b11};
    }

    // Cross coverage: See which addresses were read vs written
    cross_we_addr: cross cp_we, cp_addr;
  endgroup

  function new(string name="axi_coverage", uvm_component parent=null);
    super.new(name, parent);
    // SOLUTION 2: Instantiate the covergroup
    axi_cg = new();
  endfunction

  virtual function void write(axi_seq_item t);
    // SOLUTION 3: Sample the transaction
    m_item = t;      // assign the local variable
    axi_cg.sample(); // sample the covergroup
  endfunction

endclass

`endif
