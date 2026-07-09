

///FUNCTIONAL COVERAGE SUBSCRIBER///
class i2c_coverage extends uvm_subscriber #(transaction);

	`uvm_component_utils(i2c_coverage)

	transaction tr;

	covergroup i2c_cg;
      
      option.per_instance = 1;

		// operation coverage
		cp_op : coverpoint tr.op {
			bins reset_op = {rstdut};
			bins write_op = {writed};
			bins read_op  = {readd};
		}

		// address coverage based on your mem[128]
		cp_addr : coverpoint tr.addr {
			bins addr_0      = {7'd0};
			bins addr_1      = {7'd1};
			bins addr_low    = {[7'd2:7'd10]};
			bins addr_mid    = {[7'd11:7'd126]};
			bins addr_127    = {7'd127};
		}

		// write data coverage
		cp_din : coverpoint tr.din iff (tr.op == writed) {
			bins data_00 = {8'h00};
			bins data_ff = {8'hFF};
			bins data_aa = {8'hAA};
			bins data_55 = {8'h55};
			bins data_01 = {8'h01};
			bins data_80 = {8'h80};
			bins others  = default;
		}

		// read data coverage
		cp_datard : coverpoint tr.datard iff (tr.op == readd) {
			bins rdata_00 = {8'h00};
			bins rdata_ff = {8'hFF};
			bins rdata_aa = {8'hAA};
			bins rdata_55 = {8'h55};
			bins rdata_01 = {8'h01};
			bins rdata_80 = {8'h80};
			bins others   = default;
		}

		cross_wr_addr : cross cp_op, cp_addr {
          ignore_bins ignore_non_write = binsof(cp_op) intersect {readd, rstdut};
        }

		cross_rd_addr : cross cp_op, cp_addr {
   			 ignore_bins ignore_non_read = binsof(cp_op) intersect {writed, rstdut};
		}
		
		cross_addr_din : cross cp_addr, cp_din;

		cross_addr_datard : cross cp_addr, cp_datard;

	endgroup

	function new(string name = "i2c_coverage", uvm_component parent = null);
		super.new(name, parent);
		i2c_cg = new();
	endfunction

	virtual function void write(transaction t);
		tr = t;
		i2c_cg.sample();

		`uvm_info("COV", $sformatf("Coverage sampled | op=%0d addr=%0d din=%0h datard=%0h coverage=%0.2f%%",
					   tr.op, tr.addr, tr.din, tr.datard, i2c_cg.get_coverage()), UVM_LOW)
	endfunction

endclass