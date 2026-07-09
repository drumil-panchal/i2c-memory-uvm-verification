
///READ UNWRITTEN ADDRESS TEST///
class read_unwritten_seq extends uvm_sequence #(transaction);

	`uvm_object_utils(read_unwritten_seq)

	transaction tr;

	function new(input string name = "read_unwritten_seq");
		super.new(name);
	endfunction

	virtual task body();

		tr = transaction::type_id::create("tr");
		start_item(tr);
		tr.op   = readd;
		tr.addr = 7'd9;
		tr.din  = 0;
		finish_item(tr);

	endtask

endclass