

///SPECIAL DATA PATTERN TEST///
class special_data_seq extends uvm_sequence #(transaction);

	`uvm_object_utils(special_data_seq)

	transaction tr;
	logic [7:0] data_list [6] = '{8'h00, 8'hFF, 8'hAA, 8'h55, 8'h01, 8'h80};

	function new(input string name = "special_data_seq");
		super.new(name);
	endfunction

	virtual task body();

		foreach(data_list[i]) begin
			// WRITE
			tr = transaction::type_id::create("tr");
			start_item(tr);
			tr.op   = writed;
			tr.addr = i[6:0];
			tr.din  = data_list[i];
			finish_item(tr);

			// READ
			tr = transaction::type_id::create("tr");
			start_item(tr);
			tr.op   = readd;
			tr.addr = i[6:0];
			tr.din  = 0;
			finish_item(tr);
		end

	endtask

endclass