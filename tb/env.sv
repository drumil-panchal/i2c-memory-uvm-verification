

///ENVIRONMENT
class env extends uvm_env;

	`uvm_component_utils(env)

	agent a;
	sco s;
	i2c_coverage cov;

	///default constructor
	function new( input string path = "env", uvm_component parent = null);
		super.new(path, parent);
	endfunction	

	//build phase
	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		a = agent :: type_id :: create("a", this);
		s = sco :: type_id :: create("s", this);
		cov = i2c_coverage::type_id::create("cov", this);
	endfunction

	//connect phase
	virtual function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		a.m.send.connect(s.recv);
		a.m.send.connect(cov.analysis_export);
	endfunction	
endclass