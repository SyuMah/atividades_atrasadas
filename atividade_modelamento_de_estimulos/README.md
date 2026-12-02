# atividade_modelamento_de_estimulos

Gerador de operacoes de memoria (64 posicoes x 8 bits, atraso de 0 a 2 ciclos) em UVM. A sequence cria, randomiza e imprime transacoes; nao ha driver, DUT nem sequencer.

## 1. Logica do codigo

- `memory_transaction` (uvm_sequence_item): campos aleatorios `write`, `address[5:0]`, `data[7:0]`, `delay`. Constraints: `delay` em 0..2, `write -> data != 0`, `write` com distribuicao 60% escrita / 40% leitura. `convert2string` imprime WRITE ou READ; `get_transaction_type` retorna o nome da classe.
- `memory_sequence`: `number_of_items` aleatorio entre 5 e 20; o `body` cria cada transacao com `type_id::create`, randomiza e imprime com `uvm_info`.
- `write_transaction` / `read_transaction` (extra): herdam de `memory_transaction` e forcam `write==1` / `write==0`.
- `poly_sequence` (extra): sorteia com `$urandom_range(0,1)` qual classe criar, guarda em uma variavel `base_transaction`, randomiza e imprime o tipo concreto.
- `memory_test`: cria a sequence pela factory, randomiza com `number_of_items == 10`, executa com `start(null)` e informa a quantidade gerada; depois executa a `poly_sequence`.
- `memory_pkg.sv` reune as classes e `top.sv` chama `run_test("memory_test")`.

## 2. Scripts usados

`scripts/run_first.sh` roda `xrun -64bit -sv -uvm -incdir frontend frontend/memory_pkg.sv frontend/top.sv` e grava `reports/simulacao.log`. Basta executar `bash scripts/run_first.sh` apos `load_ci`.

## 3. Arvore de pastas

- `frontend/` : codigo SystemVerilog/UVM (transacoes, sequences, teste, pacote, top)
- `scripts/` : `run_first.sh`
- `reports/` : `simulacao.log` (10 operacoes da `memory_sequence` + 6 da `poly_sequence`, 0 UVM_ERROR, 0 UVM_FATAL)
- `README.md`

## 4. Detalhes relevantes

- Codigo sem comentarios; o enunciado nao exige comentarios nesta atividade.
- A sequence usa `start(null)`, entao funciona sem sequencer.
- Os valores variam com a semente do simulador; o log entregue e de uma execucao.

## Respostas as perguntas

1. **Diferenca entre sequence e transaction?** A transaction (sequence_item) e o dado: representa uma operacao com seus campos e constraints. A sequence e quem gera: decide quantas transacoes, cria, randomiza e entrega em que ordem. A transaction descreve "o que", a sequence descreve "quantas e em que ordem".
2. **Efeito de remover a constraint de `delay`?** `delay` e um `rand int` de 32 bits; sem a constraint ele assumiria qualquer valor inteiro, inclusive negativo ou enorme, o que nao representa o atraso de 0 a 2 ciclos da memoria e geraria estimulos invalidos.
3. **Por que `data != 0` so nas escritas?** Em uma leitura o campo `data` nao e usado (nao e enviado nem impresso), entao restringi-lo seria desnecessario e reduziria o espaco de busca sem motivo. A restricao so faz sentido quando o dado e escrito, e por isso e condicional (`write -> data != 0`).
4. **A distribuicao produziu exatamente 60% de escritas?** Nao. `dist` define probabilidade por sorteio, nao uma proporcao exata; com poucas amostras (10 ou 20) o resultado oscila (por exemplo 6 escritas em 10 ou 5 em 10). So com muitas transacoes a proporcao tende a 60%.
5. **Funcao do driver neste ambiente?** Receber as transacoes do sequencer e converte-las em sinais no pino da memoria (enderecos, dados, write, respeitando o delay). Aqui nao ha driver, entao as transacoes so sao geradas e impressas; em um ambiente completo ele seria o elo entre a sequence e o DUT.
6. **Por que `type_id::create()` em vez de `new()`?** Porque usa a factory do UVM: permite substituir a classe por outra derivada (type/instance override) sem alterar o codigo da sequence, alem de registrar o objeto corretamente. Com `new()` o tipo fica fixo e o override nao funciona.

## Polimorfismo (extra)

`base_transaction` e uma variavel do tipo da classe base `memory_transaction`. Em SystemVerilog uma variavel de classe base pode apontar para objetos de qualquer classe derivada (`read_transaction` ou `write_transaction`), pois cada derivada "e uma" `memory_transaction`. Como `get_transaction_type` e `convert2string` sao virtuais, a chamada executa a versao da classe concreta do objeto, e por isso o log mostra `tipo=read_transaction` ou `tipo=write_transaction`.

## Fluxo Test -> Sequence -> Transaction

O Test sobe na run_phase, cria a sequence pela factory, randomiza `number_of_items` e chama `start(null)`. A Sequence executa o `body`: em cada iteracao cria uma Transaction pela factory, randomiza (aplicando as constraints) e imprime. A Transaction apenas carrega os dados e sabe se descrever. Ao final o Test baixa a objection e a simulacao termina.
