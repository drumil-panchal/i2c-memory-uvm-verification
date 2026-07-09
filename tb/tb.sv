    `include "uvm_macros.svh"
import uvm_pkg::*;
import i2c_pkg::*;  //package containing compile order of different files

module tb;

	i2c_i vif();
	
	    bind i2c_mem i2c_assertions i2c_assertions_inst(
        .clk(clk),
        .rst(rst),
        .wr(wr),
        .addr(addr),
        .din(din),
        .datard(datard),
        .done(done)
    );

	i2c_mem dut (.clk(vif.clk), .rst(vif.rst), .wr(vif.wr), .addr(vif.addr), .din(vif.din), .datard(vif.datard), .done(vif.done));
  
	initial begin
		vif.clk <= 0;
 	end

	always #10 vif.clk <= ~vif.clk;

  
  
  	initial begin
    		uvm_config_db#(virtual i2c_i)::set(null, "*", "vif", vif);
    		run_test("test");
   	end
  
  
  	initial begin
    		$dumpfile("dump.vcd");
    		$dumpvars;
  	end
	

endmodule



























