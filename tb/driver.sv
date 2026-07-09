

///DRIVER///
class driver extends uvm_driver #(transaction);

	`uvm_component_utils(driver)

	virtual i2c_i vif;		
	transaction tr;

	///default constructor
	function new( input string path = "driver", uvm_component parent = null);
		super.new(path, parent);
	endfunction

	//build phase
	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		tr = transaction :: type_id :: create("tr");

		//get method for uvm_config_db
		if (!uvm_config_db #(virtual i2c_i) :: get(this, "", "vif", vif))
			`uvm_error("DRV", "Unable to access interface");
	endfunction

	//reset task
	task reset_dut();
		begin
			`uvm_info("DRV", "RESET", UVM_MEDIUM);
			vif.rst <= 1'b1;
			vif.addr <= 0;
			vif.din <= 0;
			vif.wr <= 0;
			@(posedge vif.clk);
		end
	endtask
	

	//write task
	task write_dut();
			`uvm_info("DRV", $sformatf("MODE -> WRITE | din=%0d | address=%0d", tr.din, tr.addr), UVM_NONE);
			vif.rst <= 1'b0;
			vif.addr <= tr.addr;
			vif.din <= tr.din;
			vif.wr <= 1'b1;
			@(posedge vif.done);
	endtask
	

	//read task
	task read_dut();
			`uvm_info("DRV", $sformatf("MODE -> READ | address=%0d", tr.addr), UVM_NONE);
			vif.rst <= 1'b0;
			vif.addr <= tr.addr;
			vif.din <= 0;
			vif.wr <= 1'b0;
			@(posedge vif.done);
	endtask

	//run phase
	virtual task run_phase(uvm_phase phase);
		forever begin
			seq_item_port.get_next_item(tr);
		
				if(tr.op == rstdut) begin
					reset_dut();
				end

				else if(tr.op == writed) begin
					write_dut();
				end

				else if(tr.op == readd) begin
					read_dut();
				end
			
			seq_item_port.item_done();
		end
	endtask
	
endclass