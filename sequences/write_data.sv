

/// write sequence////
class write_data extends uvm_sequence #(transaction);

	`uvm_object_utils(write_data)

	transaction tr;

	///default constructor
	function new( input string name = "write_data");
		super.new(name);
	endfunction

	//body
	virtual task body();
		repeat(15) begin
			tr = transaction :: type_id :: create("tr");
			start_item(tr);
			assert(tr.randomize());
			tr.op = writed;
			`uvm_info("SEQ", $sformatf("MODE -> WRITE | din=%0d | address=%0d", tr.din, tr.addr), UVM_NONE);
			finish_item(tr);
		end
	endtask
endclass
