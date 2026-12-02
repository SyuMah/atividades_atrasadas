# exercicio_systemverilog_divisor_com_restauracao_de_resto_rda

Enunciado: implementar em SystemVerilog o divisor com restauracao de resto (RDA), fazer o testbench em SystemVerilog e verificar o funcionamento.

## 1) Logica do codigo
- rda.sv: divisor de N=8 bits pelo algoritmo de restauracao de resto, FSM de 5 estados. O resto parcial A tem N+1 bits para guardar o sinal.
  - IDLE: espera start, carrega dividendo em Q e divisor em M, zera A. Divisor zero vai direto a FIM com erro=1.
  - SHIFT: desloca o par {A,Q} um bit a esquerda.
  - SUB: A = A - M (tentativa de subtracao).
  - REST: se A ficou negativo (bit N), restaura A = A + M e o bit do quociente e 0; senao o bit e 1. Repete N vezes.
  - FIM: ativa done por um ciclo; q e o quociente e r=A[N-1:0] e o resto.
- tb_rda.sv: 8 casos dirigidos (incluindo 0/9, 9/9, 7/10 e divisao por zero) mais 20 pares aleatorios, comparados com os operadores / e %; imprime PASS/FAIL e o total.

## 2) Scripts usados para colher reports
- scripts/run_first.sh: ajusta DESIGNS, USER e PROJECT_DIR, entra em work e roda o xrun (Xcelium) com log em reports/simulacao.log. Linha comentada para abrir o SimVision com work/waves.shm.

## 3) Arvore de pastas
- frontend/: rda.sv (DUT) e tb_rda.sv (testbench)
- scripts/: run_first.sh
- reports/: simulacao.log (log completo) e resultados.txt (linhas PASS/FAIL e total)
- work/: arquivos gerados pelo simulador

## 4) Detalhes relevantes
- Resultado: 28/28 testes PASS.
- Os 20 casos aleatorios usam $urandom_range com a semente padrao do simulador, entao a sequencia e a mesma a cada execucao.
- Sem comentarios no codigo, pois o enunciado nao exige.
- Para reexecutar: load_ci e depois bash scripts/run_first.sh.
