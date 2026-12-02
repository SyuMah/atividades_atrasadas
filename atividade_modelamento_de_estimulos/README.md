# atividade_modelamento_de_estimulos

PENDENTE: README provisorio. Codigo UVM pronto e simulado (0 erros); faltam as respostas as perguntas do enunciado.

## 1) Logica do codigo
- memory_transaction.sv: uvm_sequence_item da memoria 64x8 (write, address[5:0], data, delay), constraints (delay 0 a 2, data diferente de 0 em escrita, 60% de escritas) e convert2string.
- memory_sequence.sv: number_of_items entre 5 e 20; cria, randomiza e mostra cada transacao.
- write_transaction.sv e read_transaction.sv: especializacoes que forcam escrita ou leitura; poly_sequence.sv sorteia o tipo e usa polimorfismo.
- memory_test.sv: randomiza a sequencia com number_of_items >= 10 e executa seq.start(null).
- memory_pkg.sv e top.sv: pacote e modulo de topo com run_test.

## 2) Scripts usados para colher reports
- scripts/run_first.sh: roda o xrun -uvm com log em reports/simulacao.log.

## 3) Arvore de pastas
- frontend/: classes UVM e top
- scripts/: run_first.sh
- reports/: simulacao.log
- work/: arquivos do simulador

## 4) Detalhes relevantes
- Sem comentarios no codigo, pois o enunciado nao exige.
