

///OVERWRITE SAME ADDRESS TEST///
class overwrite_same_addr_seq extends uvm_sequence #(transaction);

	`uvm_object_utils(overwrite_same_addr_seq)

	transaction tr;

	function new(input string name = "overwrite_same_addr_seq");
		super.new(name);
	endfunction

	virtual task body();

		// first write
		tr = transaction::type_id::create("tr");
		start_item(tr);
		tr.op   = writed;
		tr.addr = 7'd3;
		tr.din  = 8'h11;
		finish_item(tr);

		// second write same address
		tr = transaction::type_id::create("tr");
		start_item(tr);
		tr.op   = writed;
		tr.addr = 7'd3;
		tr.din  = 8'h22;
		finish_item(tr);

		// read should return latest data 8'h22
		tr = transaction::type_id::create("tr");
		start_item(tr);
		tr.op   = readd;
		tr.addr = 7'd3;
		tr.din  = 0;
		finish_item(tr);

	endtask

endclass