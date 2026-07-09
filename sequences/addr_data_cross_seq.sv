

///COVERAGE CLOSURE: ADDRESS x DATA PATTERNS///
class addr_data_cross_seq extends uvm_sequence #(transaction);

	`uvm_object_utils(addr_data_cross_seq)

	transaction tr;

	logic [6:0] addr_list [5] = '{7'd0, 7'd1, 7'd5, 7'd126, 7'd127};
	logic [7:0] data_list [6] = '{8'h00, 8'hFF, 8'hAA, 8'h55, 8'h01, 8'h80};

	function new(input string name = "addr_data_cross_seq");
		super.new(name);
	endfunction

	virtual task body();

		foreach(addr_list[i]) begin
			foreach(data_list[j]) begin

				// WRITE selected data to selected address
				tr = transaction::type_id::create("tr");
				start_item(tr);
				tr.op   = writed;
				tr.addr = addr_list[i];
				tr.din  = data_list[j];
				finish_item(tr);

				// READ same address back
				tr = transaction::type_id::create("tr");
				start_item(tr);
				tr.op   = readd;
				tr.addr = addr_list[i];
				tr.din  = 0;
				finish_item(tr);

			end
		end

	endtask
	endclass