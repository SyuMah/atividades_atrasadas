# atividade_timing_reports

Análise de timing do PicoRV32 (`picorv32.v`) com o Genus (gpdk045, library worst `slow_vdd1v0`, 0,9 V / 125 C). O RTL foi copiado de uma pasta antiga da turma2; scripts, constraints e reports foram refeitos do zero.

## 1. Lógica do código

Todos os scripts partem do mesmo núcleo (`scripts/common/load_design.tcl`): `read_hdl`, `elaborate`, `syn_generic`, `syn_map` sem `syn_opt` (portanto "sem otimização"). As constraints são aplicadas depois, pelo procedimento `apply_sdc <periodo_ns> <carga_pF>` (`scripts/common/sdc.tcl`): `create_clock`, input/output delay de 1 ns e carga em todas as saídas. Assim o mesmo netlist pode ser reavaliado em vários períodos.

- `p1_timing.tcl` (exercício 1, 10 MHz = 100 ns): gera o report de timing com `-path_type full_clock -nets` (uma versão com `-fields {cell fanout load transition delay arrival}` e outra com os nomes dos pinos). `common/arcs.tcl` lê o report com nomes de pinos, extrai as nets e os pinos de saída do caminho crítico e chama `report_net_cap_calculation` (rise e fall, cada net) e `report_slew_calculation` (rise e fall, cada pino driver).
- `p1_sweep.tcl` (item e): reaplica o clock em 100, 50, 25, 15, 13, 12,7, 12,6, 12,5, 12,4, 12 e 10 ns, extrai o slack de cada report e grava a tabela e o período mínimo sem violação (`fmax_period.txt`).
- `p2_loads.tcl` (exercício 2): usa o período de Fmax, aplica 50 fF e 200 fF em dois bits de saída, gera timing, cap, DRC, gates e QoR **sem otimização**, roda `syn_opt` e gera os mesmos reports **com otimização** (buffers de saída).
- `path_schematic.py`: monta o esquemático do caminho crítico (graphviz) a partir do report do Genus.

## 2. Scripts usados para colher os reports

`scripts/run_first.tcl` (script bash, `source` no terminal depois do `load_ci`) exporta `DESIGNS`, `USER=11`, `PROJECT_DIR` etc., entra em `work` e executa em sequência `p1_timing`, `p1_sweep`, `p2_loads` (um Genus por script, ~1 a 2 min cada) e gera os esquemáticos. Depois do `source`, o terminal fica em `work`; use caminhos absolutos com `$PROJECT_DIR`.

## 3. Árvore de pastas

```
atividade_timing_reports/
  README.md
  frontend/picorv32.v                     RTL do PicoRV32
  backend/synthesis/
    scripts/
      run_first.tcl                       ambiente + execução dos 3 scripts
      p1_timing.tcl  p1_sweep.tcl  p2_loads.tcl
      path_schematic.py                   esquemático via graphviz
      common/ path.tcl tech.tcl           caminhos e tecnologia (modelo weekend)
              load_design.tcl sdc.tcl arcs.tcl
    constraints/                          vazia (constraints em common/sdc.tcl)
    reports/
      p1_10MHz_timing_fields.rpt          caminho crítico com load/trans/delay
      p1_10MHz_timing_pins.rpt            mesmo caminho com nomes de pinos
      p1_clocks.rpt                       definição do clock
      p1_net_cap.rpt                      report_net_cap_calculation, rise/fall, por net
      p1_slew.rpt                         report_slew_calculation, rise/fall, por pino driver
      p1_esquematico_caminho_critico_{completo,compacto}.{dot,svg}
      p1_sweep_freq.rpt  sweep/           tabela de Fmax e um report por período
      fmax_period.txt
      p2_noopt_*.rpt  p2_opt_*.rpt        fase 2 sem e com otimização
    work/                                 logs do Genus (fora do zip)
    deliverables/
```

## 4. Resultados e detalhes relevantes

### Exercício 1 (10 MHz)

- a) Caminho crítico: `count_instr_reg[0]/CK -> count_instr_reg[63]/D` (contador de instruções de 64 bits). Cadeia: flop `DFFHQX1` (CK->Q 245 ps), 62 `ADDHX1` em cascata (carry), `CLKXOR2X1`, `MXI2X1`, `NOR2X1` e o D do último flop. Esquemático: `reports/p1_esquematico_caminho_critico_compacto.svg` (os 60 somadores idênticos agrupados) e `_completo.svg` (todos os estágios). **O esquemático é gerado por graphviz a partir do report do Genus, não é a tela do schematic viewer do Genus.**
- b) Slack de setup: **+87,419 ns** (MET). Data path 12,383 ns, setup 198 ps, período 100 ns.
- c) Caminho do dado com cap/slew: cada estágio `ADDHX1` carrega ~3,5 fF e sai com transição de 88 ps (atraso 185 ps). O flop de saída vê 6,8 fF (0,4 + 0,2 + 0,4 fF de pinos + 5,8 fF de fio estimado) e transição de 150 ps. O cálculo por arco, com a interpolação da .lib (S1, S2, L1, L2, K-factor), está em `p1_net_cap.rpt` e `p1_slew.rpt` (rise e fall).
- d) Caminho do clock: clock ideal, sem árvore de clock na síntese. A porta `clk` chega diretamente ao pino CK de `count_instr_reg[0]` (latência 0, fanout 1556 flops); o mesmo vale para o capture. Ver o início de `p1_10MHz_timing_pins.rpt` e `p1_clocks.rpt`.
- e) Sweep de frequência (`p1_sweep_freq.rpt`):

| Período (ns) | Freq. (MHz) | Slack (ps) | Status |
|---|---|---|---|
| 100 | 10,00 | 87419 | MET |
| 50 | 20,00 | 37419 | MET |
| 25 | 40,00 | 12419 | MET |
| 15 | 66,67 | 2419 | MET |
| 13 | 76,92 | 419 | MET |
| 12,7 | 78,74 | 119 | MET |
| 12,6 | 79,37 | 19 | MET |
| 12,5 | 80,00 | -81 | VIOLATED |
| 12,4 | 80,65 | -181 | VIOLATED |
| 12 | 83,33 | -581 | VIOLATED |
| 10 | 100,00 | -2581 | VIOLATED |

  **Fmax = 79,37 MHz (12,6 ns)** com o netlist sem otimização; a conta analítica (12,383 ns + 198 ps = 12,581 ns) dá ~79,5 MHz, coerente.
- f) Códigos: pasta `scripts/`.

### Exercício 2 (Fmax = 12,6 ns)

**Interpretação adotada:** o enunciado fala em `Q(1)` e `Q(0)`, que não existem no PicoRV32. Usei os dois bits menos significativos da saída de dados, `mem_wdata[1]` (50 fF) e `mem_wdata[0]` (200 fF); os demais outputs ficam com 50 fF. Primeiro tentei `mem_addr[1:0]`, mas esses bits são constantes 0 no PicoRV32 (endereço alinhado em palavra): o Genus removeu os flops e o report deu "No paths found".

| | Sem otimização | Com `syn_opt` |
|---|---|---|
| `mem_wdata[0]` (200 fF): carga vista | 202,9 fF | 202,9 fF |
| transição na saída do driver | 5019 ps | 300 ps |
| atraso até a porta | 2928 ps (flop `EDFFHQX1` direto na carga) | 688 ps (flop + `BUFX3` + `BUFX16` + `CLKBUFX20`) |
| `mem_wdata[1]` (50 fF): transição / atraso | 1318 ps / 915 ps | 196 ps / 352 ps (flop redimensionado para `EDFFHQX8`, sem buffer) |
| slack até `mem_wdata[0]` / `[1]` | 8670 / 10684 ps | 10912 / 11248 ps |
| pior slack de setup do projeto | +19 ps | +62 ps |
| `max_transition`, total de violações | 334151 | 32 |
| `max_capacitance` | sem violações | sem violações |
| buffers (`report_gates`) | 43 | 85 |
| área de células (µm²) | 21168,09 | 21518,98 (+1,7%) |

- a) Violações e carga: não há violação de setup (todos os slacks positivos em 12,6 ns); a violação é de DRC. Sem otimização, `max_transition` (limite 280 ps) é violado em massa (pior caso: 812 ps em `lt_1238_22_g752/B`), e `mem_wdata[0]` com 200 fF tem 5,0 ns de transição na saída do flop. O limite de capacitância não é violado. A carga de 200 fF é o que degrada o atraso e a transição da saída (de 915 para 2928 ps no mesmo tipo de driver, entre 50 e 200 fF).
- b) Os buffers ajudaram: o atraso de `mem_wdata[0]` caiu de 2928 para 688 ps, a transição de 5019 para 300 ps, as violações de `max_transition` de 334151 para 32 e o pior slack subiu de +19 para +62 ps, ao custo de +1,7% de área. Sobraram violações pequenas: a saída do `CLKBUFX20` fica em 300 ps (limite 280) e `g89431/A` em 286 ps.
- c) Códigos: pasta `scripts/`.

Detalhes: o código Tcl/Python não tem comentários (o enunciado não exige). Os caminhos do Genus mostram as nets de saída com nome `mem_wdata[n]`; o `report_net_cap_calculation` dessas nets está em `p2_*_net_cap.rpt`. Os reports de `p1_net_cap.rpt` e `p1_slew.rpt` são grandes (66 nets e 68 pinos, rise e fall) porque cobrem o caminho inteiro.
