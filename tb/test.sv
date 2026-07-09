

///TEST///
class test extends uvm_test;

	`uvm_component_utils(test)

	env e;
	write_data wdata;
	read_data rdata;
	reset_dut rstdut;
	wr_rd_same_addr_seq      wr_rd_seq;
    boundary_addr_seq        baddr_seq;
    special_data_seq         sdata_seq;
    overwrite_same_addr_seq  overwrite_seq;
    read_unwritten_seq       unwritten_seq;
  	addr_data_cross_seq addr_data_seq;

	///default constructor
	function new( input string path = "test", uvm_component parent = null);
		super.new(path, parent);
	endfunction		

	//build phase
	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		e = env :: type_id :: create("e", this);
		wdata = write_data :: type_id :: create("wdata");
		rdata = read_data :: type_id :: create("rdata");
		rstdut = reset_dut :: type_id :: create("rstdut");	
		wr_rd_seq      = wr_rd_same_addr_seq::type_id::create("wr_rd_seq");
        baddr_seq      = boundary_addr_seq::type_id::create("baddr_seq");
        sdata_seq      = special_data_seq::type_id::create("sdata_seq");
        overwrite_seq  = overwrite_same_addr_seq::type_id::create("overwrite_seq");
        unwritten_seq  = read_unwritten_seq::type_id::create("unwritten_seq");
      	addr_data_seq = addr_data_cross_seq::type_id::create("addr_data_seq");
	endfunction
	
		//run phase
	virtual task run_phase(uvm_phase phase);
		phase.raise_objection(this);
		rstdut.start(e.a.seqr);

		wdata.start(e.a.seqr);
		rdata.start(e.a.seqr);

		wr_rd_seq.start(e.a.seqr);
		baddr_seq.start(e.a.seqr);
		sdata_seq.start(e.a.seqr);
		overwrite_seq.start(e.a.seqr);
		unwritten_seq.start(e.a.seqr);
      	addr_data_seq.start(e.a.seqr);
		phase.drop_objection(this);
	endtask
endclass