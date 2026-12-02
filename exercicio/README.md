# exercicio (Exercicio 28/08/2026 - TLM fifo no scoreboard)

Enunciado: copiar o codigo de /prj/ci/archives/somador_tlm, inserir uma TLM fifo no scoreboard que armazene 10 dados enviados pelo monitor antes de verificar, e praticar a conexao de porta TLM fifo usando as funcoes de get.

## 1) Logica do codigo
- frontend/: copia do ambiente UVM do somador (soma_if.sv, soma.sv, top_tb.sv, add_item, add_sequencer, add_sequence, add_driver, add_monitor, add_agent, add_env, add_test, files.f). Unico arquivo alterado: add_scoreboard.sv.
- add_scoreboard.sv:
  - cria uvm_tlm_analysis_fifo #(add_item) item_fifo e mantem o export item_collected_export com o mesmo nome, de modo que add_env.sv continua ligando agent_ap ao scoreboard sem alteracao.
  - connect_phase liga item_collected_export a item_fifo.analysis_export.
  - run_phase: espera wait(item_fifo.used() >= BATCH_SIZE) com BATCH_SIZE=10, mostra a mensagem do lote e faz 10 item_fifo.get(trans), conferindo cada um (a+b com 33 bits, comparando result e carry_o).
  - verifica() substituiu o write() original (nome check conflita com metodo da uvm_component).

## 2) Scripts usados para colher reports
- scripts/run_first.sh: ajusta DESIGNS, USER e PROJECT_DIR, entra em frontend e roda xrun -64bit -sv -uvm soma_if.sv soma.sv top_tb.sv -f files.f -access +rwc, com log em reports/simulacao.log e biblioteca em work/xcelium.d.

## 3) Arvore de pastas
- frontend/: codigo do ambiente UVM e files.f
- scripts/: run_first.sh
- reports/: simulacao.log (log completo) e resultados.txt (mensagens de lote e de falha do scoreboard)
- work/: arquivos gerados pelo simulador

## 4) Detalhes relevantes
- A simulacao tem 4 lotes de 10 dados verificados (nos tempos 215, 415, 615 e 815).
- A simulacao termina em top_tb.sv com $finish em #1000, antes da report_phase, por isso o resumo final do scoreboard nao chega a ser impresso; os resultados estao nas mensagens de lote e de erro.
- Ha 9 mensagens "Transaction FAILED" no log. A primeira e a amostra inicial com a e b indefinidos (x), e as demais ocorrem em torno de 615 e 815 ns, com o DUT devolvendo resultado diferente do esperado. O codigo original, sem a fifo, rodado em separado, tambem apresenta falhas nesses mesmos pontos (12 mensagens, 595 e 615 ns entre elas), entao essas falhas vem do monitor/driver do exemplo e nao da fifo. Nao foram corrigidas, pois o exercicio pede apenas a TLM fifo.
- Sem comentarios no codigo, pois o enunciado nao exige.
- Para reexecutar: load_ci e depois bash scripts/run_first.sh.
