///reset///
class reset_dut extends uvm_sequence #(transaction);

	`uvm_object_utils(reset_dut)

	transaction tr;

	///default constructor
	function new( input string name = "reset_dut");
		super.new(name);
	endfunction

	//body
	virtual task body();
			tr = transaction :: type_id :: create("tr");
			start_item(tr);
			assert(tr.randomize());
			tr.op = rstdut;
			`uvm_info("SEQ", $sformatf("MODE -> RESET"), UVM_NONE);
			finish_item(tr);
	endtask
endclass