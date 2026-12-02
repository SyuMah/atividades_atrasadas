
class add_env extends uvm_env;
    `uvm_component_utils(add_env)
    
    add_agent agent;
    add_scoreboard scoreboard;
    
    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction
    
    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        agent = add_agent::type_id::create("agent", this);
        scoreboard = add_scoreboard::type_id::create("scoreboard", this);
    endfunction
    
    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        agent.agent_ap.connect(scoreboard.item_collected_export);
    endfunction
endclass
