

///MONITOR///
class monitor extends uvm_monitor;
	
	`uvm_component_utils(monitor)

	virtual i2c_i vif;
	transaction tr;
	uvm_analysis_port #(transaction) send;		//to send data to scoreboard
	
	///default constructor
	function new( input string path = "monitor", uvm_component parent = null);
		super.new(path, parent);
	endfunction

	//build phase
	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		send = new("send", this);
		tr = transaction :: type_id :: create("tr");

		//get method for uvm_config_db
		if (!uvm_config_db #(virtual i2c_i) :: get(this, "", "vif", vif))
			`uvm_error("MON", "Unable to access interface");
	endfunction

	//run phase
	virtual task run_phase(uvm_phase phase);
		forever begin
			@(posedge vif.clk);
		
			if(vif.rst) begin
				tr.op = rstdut;
				`uvm_info("MON", "RESET", UVM_NONE);
				send.write(tr);
			end

			else begin
				if(vif.wr) begin
					tr.op = writed;
					tr.addr = vif.addr;
					tr.din = vif.din;
					tr.wr = 1;
					@(posedge vif.done);
					`uvm_info("MON", $sformatf("MODE -> WRITE | din=%0d | address=%0d", tr.din, tr.addr), UVM_NONE);
					send.write(tr);
				end

				else if(!vif.wr) begin
					tr.op = readd;
					tr.addr = vif.addr;
					tr.din = vif.din;
					tr.wr = 0;
					@(posedge vif.done);
					tr.datard = vif.datard;
					`uvm_info("MON", $sformatf("MODE -> READ | address=%0d | data read=%0d", tr.addr, tr.datard), UVM_NONE);
					send.write(tr);
				end


			end
		end
	endtask	

endclass