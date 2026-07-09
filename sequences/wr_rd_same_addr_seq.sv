

///WRITE-READ SAME ADDRESS///
class wr_rd_same_addr_seq extends uvm_sequence #(transaction);

	`uvm_object_utils(wr_rd_same_addr_seq)

	transaction tr;

	function new(input string name = "wr_rd_same_addr_seq");
		super.new(name);
	endfunction

	virtual task body();

		// WRITE
		tr = transaction::type_id::create("tr");
		start_item(tr);
		tr.op   = writed;
		tr.addr = 7'd5;
		tr.din  = 8'hA5;
		finish_item(tr);

		// READ same address
		tr = transaction::type_id::create("tr");
		start_item(tr);
		tr.op   = readd;
		tr.addr = 7'd5;
		tr.din  = 0;
		finish_item(tr);

	endtask

endclass