# atividade_algoritmo_mdc

Enunciado: simular o projeto do MDC em SystemVerilog, com pelo menos 10 valores de teste diferentes, entregando codigos e prints das simulacoes.

## 1) Logica do codigo
- mdc_fsm.sv: MDC de N=8 bits pelo algoritmo de Euclides por subtracoes, controlado por FSM de 3 estados.
  - IDLE: espera start e carrega a e b em x e y.
  - CALC: se x==y ou algum dos dois e zero, termina; senao subtrai o menor do maior.
  - FIM: ativa done por um ciclo e volta a IDLE.
  - A saida g=x|y vale o MDC: quando x==y e igual a x, e quando um dos valores e zero e igual ao outro.
- tb_mdc_fsm.sv: aplica 12 pares (a,b), incluindo zeros, valores iguais, primos entre si e valores maximos, compara com uma funcao de referencia (Euclides por resto) e imprime PASS/FAIL e o total.

## 2) Scripts usados para colher reports
- scripts/run_first.sh: ajusta DESIGNS, USER e PROJECT_DIR, entra em work e roda o xrun (Xcelium) com log em reports/simulacao.log. Linha comentada para abrir o SimVision com work/waves.shm.

## 3) Arvore de pastas
- frontend/: mdc_fsm.sv (DUT) e tb_mdc_fsm.sv (testbench)
- scripts/: run_first.sh
- reports/: simulacao.log (log completo) e resultados.txt (linhas PASS/FAIL e total)
- work/: arquivos gerados pelo simulador

## 4) Detalhes relevantes
- Resultado: 12/12 testes PASS.
- Sem comentarios no codigo, pois o enunciado nao exige.
- Para reexecutar: load_ci e depois bash scripts/run_first.sh.
