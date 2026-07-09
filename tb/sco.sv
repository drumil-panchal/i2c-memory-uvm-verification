

///SCOREBOARD////
class sco extends uvm_scoreboard;
	`uvm_component_utils(sco)
	
	uvm_analysis_imp #(transaction, sco) recv;
	bit [7:0] arr[128] = '{default:0};
	bit [7:0] temp_readd = 0;
	
	///default constructor
	function new( input string path = "sco", uvm_component parent = null);
		super.new(path, parent);
	endfunction	

	//build phase
	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		recv = new("recv", this);
	endfunction

	//main scoreboard logic
	virtual function void write(transaction tr);
	
		if(tr.op == rstdut) begin
			`uvm_info("SCO", "RESET", UVM_NONE);
		end

		else if(tr.op == writed) begin
			arr[tr.addr] = tr.din;
			`uvm_info("SCO", $sformatf("MODE -> WRITE | din=%0d | address=%0d", tr.din, tr.addr), UVM_NONE);
		end	

		else if(tr.op == readd) begin
			temp_readd = arr[tr.addr];
			
			if(temp_readd == tr.datard) begin
				`uvm_info("SCO", "DATA MATCHED", UVM_NONE);
			end

			else begin
				`uvm_info("SCO", "TEST FAILED", UVM_NONE);
			end
		end	
	
		$display("--------------------------------------------------");
	endfunction
endclass