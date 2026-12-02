
class add_item extends uvm_sequence_item;
    `uvm_object_utils(add_item)
    
    rand logic [7:0] a;
    rand logic [7:0] b;
    logic [7:0] result;
    logic carry_o;
    
    // Constraints para valores razoáveis
    constraint reasonable_values {
        a inside {[0:8'hFF]};
	b inside {[0:8'hFF]};
    }

    covergroup add_coverage;
        coverpoint a { bins low = {[0:15]}; bins high = {[240:255]}; }
        coverpoint b { bins low = {[0:15]}; bins high = {[240:255]}; }

        cross a, b;
    endgroup

    function new(string name = "add_item");
        super.new(name);
        add_coverage = new();
    endfunction
    
    function string convert2string();
        return $sformatf("a=0x%8h, b=0x%8h -> result=0x%8h, carry_o=%0d", 
                         a, b, result, carry_o);
    endfunction
    
endclass

