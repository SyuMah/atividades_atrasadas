`timescale 1ns/1ps
// Modulo de testbench com gerador e driver (consumidor)
module tb_fork_mailbox;
  // Define a struct packet_t com id de 4 bits e payload de 8 bits
  typedef struct {
    bit [3:0] id;      // Campo id do pacote, 4 bits
    bit [7:0] payload; // Campo payload do pacote, 8 bits
  } packet_t;
  // Mailbox tipada com packet_t e limite de 1 mensagem
  mailbox #(packet_t) mbx = new(1);
  // Evento usado pelo driver para avisar ao gerador que terminou o processamento
  event drv_done;
  // Tarefa que produz os pacotes
  task generator_process();
    // Declara o pacote que sera enviado
    packet_t pkt;
    // Laco de 5 iteracoes, uma por pacote
    for (int i = 0; i < 5; i++) begin
      // Usa o indice do laco como id
      pkt.id = i;
      // Sorteia payload com distribuicao uniforme entre 10 e 20
      pkt.payload = $urandom_range(10, 20);
      // Mostra o pacote antes de tentar enviar
      $display("%0t [GEN] tentando enviar pacote id=%0d payload=%0d", $time, pkt.id, pkt.payload);
      // Coloca o pacote na mailbox (bloqueia se estiver cheia)
      mbx.put(pkt);
      // Mostra o pacote depois do put
      $display("%0t [GEN] pacote id=%0d enviado", $time, pkt.id);
      // Espera o driver sinalizar que terminou de processar
      wait (drv_done.triggered);
      // Delay fixo que emula o tempo de producao
      #5;
    // Fim do laco
    end
    // Informa que todos os pacotes foram produzidos
    $display("%0t [GEN] producao de mensagens terminada", $time);
  // Fim da tarefa do gerador
  endtask
  // Tarefa que consome os pacotes
  task driver_process();
    // Declara o pacote recebido
    packet_t pkt;
    // Laco infinito que coleta mensagens
    forever begin
      // Retira o pacote da mailbox (bloqueia se estiver vazia)
      mbx.get(pkt);
      // Mostra que o pacote foi retirado e seu id
      $display("%0t [DRV] pacote retirado da mailbox, id=%0d payload=%0d", $time, pkt.id, pkt.payload);
      // Delay fixo que emula o atraso do hardware
      #10;
      // Dispara o evento avisando que terminou
      -> drv_done;
    // Fim do laco
    end
  // Fim da tarefa do driver
  endtask
  // Bloco inicial que coordena a simulacao
  initial begin
    // Lanca as duas tarefas em paralelo
    fork
      // Primeira thread: gerador
      generator_process();
      // Segunda thread: driver
      driver_process();
    // Continua quando o gerador terminar
    join_any
    // Aguarda o driver processar o ultimo pacote
    #20;
    // Encerra a simulacao
    $finish;
  // Fim do bloco inicial
  end
// Fim do modulo
endmodule
