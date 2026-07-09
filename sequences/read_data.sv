

///read sequence///
class read_data extends uvm_sequence #(transaction);

	`uvm_object_utils(read_data)

	transaction tr;

	///default constructor
	function new( input string name = "read_data");
		super.new(name);
	endfunction

	//body
	virtual task body();
		repeat(15) begin
			tr = transaction :: type_id :: create("tr");
			start_item(tr);
			assert(tr.randomize());
			tr.op = readd;
			`uvm_info("SEQ", $sformatf("MODE -> READ | address=%0d", tr.addr), UVM_NONE);
			finish_item(tr);
		end
	endtask
endclass
