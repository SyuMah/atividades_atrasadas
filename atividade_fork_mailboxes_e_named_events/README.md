# atividade_fork_mailboxes_e_named_events

Enunciado: testbench SystemVerilog com gerador e consumidor (driver) usando fork, mailbox tipada e named event, com cada linha comentada.

## 1) Logica do codigo
- tb_fork_mailbox.sv:
  - struct packet_t com id (4 bits) e payload (8 bits).
  - mailbox #(packet_t) com limite de 1 mensagem e evento drv_done.
  - generator_process: laco de 5 iteracoes; id igual ao indice; payload com $urandom_range(10,20) (uniforme); mostra o pacote antes e depois do put; espera wait(drv_done.triggered); delay fixo de 5; ao final mostra que a producao terminou.
  - driver_process: forever com get(), mostra id e payload, delay fixo de 10 e dispara -> drv_done.
  - O initial lanca as duas tarefas com fork...join_any, espera 20 unidades para o driver tratar o ultimo pacote e chama $finish.

## 2) Scripts usados para colher reports
- scripts/run_first.sh: ajusta DESIGNS, USER e PROJECT_DIR, entra em work e roda o xrun (Xcelium) com log em reports/simulacao.log.

## 3) Arvore de pastas
- frontend/: tb_fork_mailbox.sv
- scripts/: run_first.sh
- reports/: simulacao.log (log completo) e resultados.txt (linhas [GEN] e [DRV])
- work/: arquivos gerados pelo simulador

## 4) Detalhes relevantes
- O enunciado exige comentar cada linha; por isso este codigo tem comentarios em todas as linhas, ao contrario dos demais trabalhos.
- Com o limite de 1 na mailbox e a espera por drv_done, o gerador so envia o pacote seguinte depois que o driver termina, entao os tempos mostram o handshake (pacote a cada 15 ns).
- Para reexecutar: load_ci e depois bash scripts/run_first.sh.
