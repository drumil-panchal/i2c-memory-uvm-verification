

///BOUNDARY ADDRESS TEST///
class boundary_addr_seq extends uvm_sequence #(transaction);

	`uvm_object_utils(boundary_addr_seq)

	transaction tr;
	logic [6:0] addr_list [4] = '{7'd0, 7'd1, 7'd126, 7'd127};

	function new(input string name = "boundary_addr_seq");
		super.new(name);
	endfunction

	virtual task body();

		foreach(addr_list[i]) begin
			// WRITE
			tr = transaction::type_id::create("tr");
			start_item(tr);
			tr.op   = writed;
			tr.addr = addr_list[i];
			tr.din  = 8'h10 + i;
			finish_item(tr);

			// READ
			tr = transaction::type_id::create("tr");
			start_item(tr);
			tr.op   = readd;
			tr.addr = addr_list[i];
			tr.din  = 0;
			finish_item(tr);
		end

	endtask

endclass