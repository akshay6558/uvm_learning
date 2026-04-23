class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  // TODO 1: Declare the virtual interface (axi_if)
  // Use 'vif' as the handle name


  // TODO 2: Declare the analysis port
  // It should be parameterized with axi_seq_item
  // Name it 'ap'


  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 3: Instantiate the analysis port


    // TODO 4: Get the virtual interface from the config_db
    // Throw a uvm_fatal error if it's not found


  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item item;

    forever begin
      // Wait for a valid transaction start (e.g., AWVALID or ARVALID)
      // For simplicity, we'll wait for a clock edge first
      @(posedge vif.clk);

      // TODO 5: Implement logic to capture a Write transaction
      // A write is valid when awvalid AND awready are high.
      // 1. Check if awvalid and awready are high.
      // 2. If so, create the item.
      // 3. Assign item.write_enable = 1.
      // 4. Sample item.addr from vif.awaddr.
      // 5. Wait for the data phase (wvalid and wready).
      // 6. Sample item.wdata from vif.wdata.
      // 7. Write the item to the analysis port (ap).



      // TODO 6: Implement logic to capture a Read transaction
      // A read is valid when arvalid AND arready are high.
      // 1. Check if arvalid and arready are high.
      // 2. If so, create the item.
      // 3. Assign item.write_enable = 0.
      // 4. Sample item.addr from vif.araddr.
      // 5. Wait for the data/response phase (rvalid and rready).
      // 6. Sample item.rdata from vif.rdata.
      // 7. Write the item to the analysis port (ap).



    end
  endtask

endclass
