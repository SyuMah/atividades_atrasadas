export DESIGNS="multiplicador"
export USER=11
export PROJECT_DIR=/prj/ci/workarea/aluno11/projetos/turma2/atividades_atrasadas/atividade_sistema_verilog
cd ${PROJECT_DIR}/work
xrun -sv -access +r -timescale 1ns/1ps -top tb_dirigido ${PROJECT_DIR}/frontend/multiplicador.sv ${PROJECT_DIR}/frontend/tb_dirigido.sv -l ${PROJECT_DIR}/reports/simulacao_exercicio1_dirigido.log
xrun -sv -access +r -timescale 1ns/1ps -top tb_constraints ${PROJECT_DIR}/frontend/pacote_transacao.sv ${PROJECT_DIR}/frontend/multiplicador.sv ${PROJECT_DIR}/frontend/tb_constraints.sv -l ${PROJECT_DIR}/reports/simulacao_exercicio2_constraints.log
