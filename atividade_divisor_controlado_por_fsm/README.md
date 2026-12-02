# atividade_divisor_controlado_por_fsm

Enunciado: simular o divisor controlado por FSM em SystemVerilog, com pelo menos 10 valores de teste diferentes, entregando codigos e prints das simulacoes.

## 1) Logica do codigo
- divisor_fsm.sv: divisor sequencial de N=8 bits (shift-subtract com restauracao) controlado por FSM de 3 estados.
  - IDLE: espera start; carrega dividendo em Q, divisor em M, zera o resto A e o contador. Se o divisor e 0 vai direto para FIM.
  - STEP: executa N vezes: t={A,Q[N-1]}; se t>=M entao A=t-M e o bit do quociente e 1, senao A=t e o bit e 0; o quociente desloca para Q.
  - FIM: ativa done por um ciclo e volta para IDLE.
  - Saidas: q (quociente), r (resto), done, erro (divisor igual a zero).
- tb_divisor_fsm.sv: aplica 12 pares (a,b) incluindo casos de borda (0/9, 9/9, 7/10, 255/255, divisao por zero), compara q e r com os operadores / e % e imprime PASS/FAIL e o total.

## 2) Scripts usados para colher reports
- scripts/run_first.sh: ajusta DESIGNS, USER e PROJECT_DIR, entra em work e roda o xrun (Xcelium) com log em reports/simulacao.log. Ha uma linha comentada para abrir o SimVision com work/waves.shm.

## 3) Arvore de pastas
- frontend/: divisor_fsm.sv (DUT) e tb_divisor_fsm.sv (testbench)
- scripts/: run_first.sh
- reports/: simulacao.log (log completo do xrun com os 12 testes)
- work/: arquivos gerados pelo simulador (xcelium.d, waves.shm)

## 4) Detalhes relevantes
- Resultado: 12/12 testes PASS, incluindo a divisao por zero sinalizada em erro.
- Sem comentarios no codigo, pois o enunciado nao exige.
- Para reexecutar: load_ci e depois bash scripts/run_first.sh.
