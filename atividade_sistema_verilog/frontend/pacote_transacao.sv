package pacote_transacao;
class transacao;
  rand bit [7:0] a,b;
  rand bit en;
  constraint c_en {en dist {1:=8,0:=2};}
  constraint c_a {a dist {8'h00:=1,8'hFF:=1,[8'h01:8'hFE]:/8};}
  constraint c_b {b dist {8'h00:=1,8'hFF:=1,[8'h01:8'hFE]:/8};}
  function string convert2string();
    return $sformatf("a=%0d b=%0d en=%0b",a,b,en);
  endfunction
endclass
endpackage
