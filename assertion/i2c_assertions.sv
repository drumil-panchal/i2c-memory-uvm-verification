module i2c_assertions (
	input logic clk,
	input logic rst,
	input logic wr,
	input logic [6:0] addr,
	input logic [7:0] din,
	input logic [7:0] datard,
	input logic done
);

	// 1. Reset should clear visible outputs
	property p_reset_outputs;
		@(posedge clk)
		rst |=> (done == 1'b0 && datard == 8'h00);
	endproperty

	assert property (p_reset_outputs)
		else $error("ASSERTION FAILED: Reset did not clear done/datard");


	// 2. Done should not be unknown
	property p_done_known;
		@(posedge clk)
		disable iff (rst)
		!$isunknown(done);
	endproperty

	assert property (p_done_known)
		else $error("ASSERTION FAILED: done is X/Z");


	// 3. datard should not be unknown after reset is released
	property p_datard_known;
		@(posedge clk)
		disable iff (rst)
		!$isunknown(datard);
	endproperty

	assert property (p_datard_known)
		else $error("ASSERTION FAILED: datard is X/Z");


	// 4. Address should be stable during active transaction
	/*property p_addr_stable_until_done;
		@(posedge clk)
		disable iff (rst)
		(!done) |-> $stable(addr);
	endproperty

	assert property (p_addr_stable_until_done)
		else $error("ASSERTION FAILED: addr changed before done");*/


	// 5. wr should be stable during active transaction
	/*property p_wr_stable_until_done;
		@(posedge clk)
		disable iff (rst)
		(!done) |-> $stable(wr);
	endproperty

	assert property (p_wr_stable_until_done)
		else $error("ASSERTION FAILED: wr changed before done");*/


	// 6. din should be stable during write transaction
	/*property p_din_stable_during_write;
		@(posedge clk)
		disable iff (rst)
		(wr && !done) |-> $stable(din);
	endproperty

	assert property (p_din_stable_during_write)
		else $error("ASSERTION FAILED: din changed during write transaction"); */


	// 7. Write transaction should complete
	property p_write_done_eventually;
		@(posedge clk)
		disable iff (rst)
		$rose(wr) |-> ##[1:60] done;
	endproperty

	assert property (p_write_done_eventually)
		else $error("ASSERTION FAILED: Write transaction did not complete");


	// 8. Read transaction should complete
	property p_read_done_eventually;
		@(posedge clk)
		disable iff (rst)
		$fell(wr) |-> ##[1:60] done;
	endproperty

	assert property (p_read_done_eventually)
		else $error("ASSERTION FAILED: Read transaction did not complete");


	// 9. datard must be known when done rises
	property p_datard_known_on_done;
		@(posedge clk)
		disable iff (rst)
		$rose(done) |-> !$isunknown(datard);
	endproperty

	assert property (p_datard_known_on_done)
		else $error("ASSERTION FAILED: datard unknown when done asserted");


	// 10. done should be one-cycle pulse
	property p_done_one_cycle;
		@(posedge clk)
		disable iff (rst)
		done |=> !done;
	endproperty

	assert property (p_done_one_cycle)
		else $error("ASSERTION FAILED: done stayed high for more than one cycle");

endmodule