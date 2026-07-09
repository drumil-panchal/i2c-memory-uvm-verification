package i2c_pkg;
  import uvm_pkg::*;
  `include "uvm_macros.svh"

  `include "transaction.sv"
  
  `include "write_data.sv"
  `include "read_data.sv"
  `include "reset_dut.sv"
  `include "wr_rd_same_addr_seq.sv"
  `include "boundary_addr_seq.sv"
  `include "special_data_seq.sv"
  `include "overwrite_same_addr_seq.sv"
  `include "read_unwritten_seq.sv"
  `include "addr_data_cross_seq.sv"
  
  `include "driver.sv"
  `include "monitor.sv"
  `include "sco.sv"
  `include "i2c_coverage.sv"
  `include "agent.sv"
  `include "env.sv"
  `include "test.sv"
  
endpackage