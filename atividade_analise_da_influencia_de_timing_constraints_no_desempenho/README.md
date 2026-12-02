# atividade_analise_da_influencia_de_timing_constraints_no_desempenho

Enunciado: analisar, na sintese do somador com Genus, a influencia das timing constraints sobre o timing e as design rules (clock e input delay, output delay, incerteza e latencia de clock, cargas de saida de 50fF, 300fF e 500fF, volta a 50fF e syn_opt).

## 1) Logica do codigo
- frontend/somador.sv: somador de N=16 bits com registradores nas entradas (ra, rb) e na saida (s, 17 bits), reset assincrono ativo em baixo. Cria caminhos entrada-registrador, registrador-registrador e registrador-saida.
- scripts/somador.tcl: cabecalho do modelo (variaveis, path.tcl, tech.tcl) seguido do fluxo: read_hdl, elaborate, syn_generic, syn_map e as etapas:
  1. report_timing sem constraints
  2. create_clock periodo 10 e input delay 1
  3. output delay 1.5, clock uncertainty 0.5 e clock latency 1.25
  4. para cada carga de saida (50fF, 300fF, 500fF): report_timing e report_design_rules
  5. volta a carga para 50fF, syn_opt e relatorios finais (timing, area, gates, qor, design rules)
  Em seguida grava deliverables/somador.v e somador_worst.sdf.

## 2) Scripts usados para colher reports
- scripts/run_first.tcl: ajusta DESIGNS, USER e PROJECT_DIR e roda o Genus (cd work; genus -files scripts/somador.tcl). Rodar com load_ci ativo: bash backend/synthesis/scripts/run_first.tcl a partir de backend/synthesis/work.

## 3) Arvore de pastas
- frontend/: somador.sv
- backend/synthesis/scripts/: somador.tcl, run_first.tcl e common/ (path.tcl, tech.tcl, copiados do modelo)
- backend/synthesis/reports/: relatorios numerados de 1 a 5 (timing, drc, area, gates, qor)
- backend/synthesis/deliverables/: netlist somador.v e somador_worst.sdf
- backend/synthesis/work/: arquivos de trabalho e log do Genus
- backend/synthesis/constraints/: vazia (as constraints sao aplicadas dentro do somador.tcl, em etapas, para comparar)

## 4) Resultados e detalhes relevantes
- Slack de setup (ps) por etapa: sem constraints, sem relatorio de slack (nao ha clock); clock e input delay, 5581; com output delay, incerteza e latencia, 5081; carga 50fF, 5081; 300fF, 3733; 500fF, 1046; apos syn_opt a 50fF, 5081.
- A carga maior reduz o slack (caminho para a saida fica mais lento) e aumenta as violacoes de design rules: Max_transition (total) 17639 a 50fF, 122509 a 300fF e 206406 a 500fF; Max_capacitance aparece em 300fF (899.3) e 500fF (4299.3).
- O syn_opt a 50fF nao mudou o slack (ja positivo), mas eliminou as violacoes de max_transition que existiam a 50fF (17639): somador_5_syn_opt_drc.rpt nao tem violacoes de max_transition nem de max_capacitance.
- Sem comentarios no codigo, pois o enunciado nao exige.
