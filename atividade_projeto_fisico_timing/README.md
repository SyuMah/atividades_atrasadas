# atividade_projeto_fisico_timing

Enunciado: adicionar constraints de timing na sintese (output delay 1.5, incerteza de clock 0.5, latencia de clock 1.25, carga de saida de 50fF, 300fF e 500fF), voltar a carga para 50fF, executar syn_opt e verificar violacoes.

## 1) Logica do codigo
- frontend/weekend.vhd: design do modelo de estrutura (decisao go_to_work/go_to_beach registrada em clk, reset assincrono).
- scripts/weekend.tcl: cabecalho do modelo (variaveis, path.tcl, tech.tcl) e fluxo read_hdl, elaborate, syn_generic, syn_map. Depois cria clock (periodo 10) e input delay 1 como base e aplica, com report_timing apos cada passo: a) output delay 1.5; b) clock uncertainty 0.5; c) clock latency 1.25; d) set_load 0.05, 0.3 e 0.5 pF (50fF, 300fF, 500fF) com report_timing e report_design_rules; e) carga de volta a 50fF, syn_opt e relatorios finais. Grava netlist e SDF em deliverables.

## 2) Scripts usados para colher reports
- scripts/run_first.tcl: ajusta DESIGNS, USER e PROJECT_DIR e roda o Genus (cd work; genus -files scripts/weekend.tcl). Com load_ci ativo, a partir de backend/synthesis/work: bash ../scripts/run_first.tcl

## 3) Arvore de pastas
- frontend/: weekend.vhd
- backend/synthesis/scripts/: weekend.tcl, run_first.tcl e common/ (path.tcl, tech.tcl)
- backend/synthesis/reports/: weekend_0_base, a, b, c, d (por carga) e e (syn_opt: timing, area, gates, qor, drc)
- backend/synthesis/deliverables/: weekend.v e weekend_worst.sdf
- backend/synthesis/work/: arquivos de trabalho e log do Genus
- backend/synthesis/constraints/: vazia (as constraints sao aplicadas em etapas dentro do weekend.tcl)

## 4) Resultados e detalhes relevantes
- Slack de setup (ps): base 8400; a) output delay 8240; b) incerteza 7740; c) latencia 7740; d) carga 50fF 7091, 300fF 3733, 500fF 1046; e) syn_opt a 50fF 7527. Nao ha violacao de setup em nenhuma etapa.
- Violacoes de design rules (total) por carga: 50fF max_transition 1038; 300fF max_transition 7206 e max_capacitance 52.9; 500fF max_transition 12142 e max_capacitance 252.9.
- Apos o syn_opt a 50fF o relatorio de design rules nao tem violacoes (max_transition e max_capacitance); o syn_opt corrigiu as 1038 violacoes de max_transition que existiam antes.
- Periodo 10 e input delay 1 foram escolhidos por nao constarem no enunciado.
- Sem comentarios no codigo, pois o enunciado nao exige.
