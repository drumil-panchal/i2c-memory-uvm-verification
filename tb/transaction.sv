

/////keep track of operating mode
typedef enum bit [1:0] {readd=0 , writed=1 , rstdut = 2} oper_mode;
/////



///transaction class///
class transaction extends uvm_sequence_item;
	`uvm_object_utils(transaction)
	
	//variables that are not randomized
	oper_mode op;
	logic wr;
	logic done;
	logic [7:0] datard;
	
	//variables randomized
	randc logic [6:0] addr;
	rand logic [7:0] din;
	
	//constraint to limit address < 10 to check initially
	constraint addr_c {addr <= 10;}
	
	//default constructor
	function new( input string name = "transaction");
		super.new(name);
	endfunction

endclass
