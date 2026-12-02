# atividade_sistema_verilog

Enunciado: Ex.1) separar o exemplo de somador em varios arquivos e testar um multiplicador sincrono com enable (entradas de 8 bits, saida de 16 bits); Ex.2) adicionar ao modelo a geracao de vetores com randomizacao restrita (pacote de transacao e testbench com constraints).
O arquivo exemplo_completo_somador_corrigido_tb.sv nao estava disponivel no servidor; a separacao em arquivos foi feita direto para o multiplicador.

## 1) Logica do codigo
- multiplicador.sv: p <= a*b a cada borda de subida do clock quando en=1; mantem p quando en=0; reset assincrono ativo em baixo.
- tb_dirigido.sv (Ex.1): 12 vetores dirigidos, incluindo extremos (255x255, 0xN), e casos com en=0 que devem manter o produto anterior. Um modelo de referencia (esp) e atualizado apenas quando en=1 e comparado com p.
- pacote_transacao.sv (Ex.2): package com a classe transacao, campos rand a, b e en e constraints: en=1 com peso 8 e en=0 com peso 2; a e b com peso para 0 e 255 e o restante do intervalo, para exercitar os extremos. Tem convert2string.
- tb_constraints.sv (Ex.2): 40 iteracoes com t.randomize(), aplica a transacao ao DUT e compara com o modelo de referencia.

## 2) Scripts usados para colher reports
- scripts/run_first.sh: ajusta DESIGNS, USER e PROJECT_DIR, entra em work e roda o xrun duas vezes (Ex.1 e Ex.2), com logs em reports/.

## 3) Arvore de pastas
- frontend/: multiplicador.sv, pacote_transacao.sv, tb_dirigido.sv, tb_constraints.sv
- scripts/: run_first.sh
- reports/: simulacao_exercicio1_dirigido.log e simulacao_exercicio2_constraints.log (logs completos) e resultados_*.log (linhas PASS/FAIL e total)
- work/: arquivos gerados pelo simulador

## 4) Detalhes relevantes
- Resultados: Ex.1 12/12 PASS; Ex.2 40/40 PASS (36 transacoes com enable=1).
- A semente de randomizacao e a padrao do simulador, entao a sequencia e a mesma a cada execucao.
- Sem comentarios no codigo, pois o enunciado nao exige.
- Para reexecutar: load_ci e depois bash scripts/run_first.sh.
