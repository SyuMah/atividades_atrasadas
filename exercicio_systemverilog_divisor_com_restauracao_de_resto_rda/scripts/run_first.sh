export DESIGNS="rda"
export USER=11
export PROJECT_DIR=/prj/ci/workarea/aluno11/projetos/turma2/atividades_atrasadas/exercicio_systemverilog_divisor_com_restauracao_de_resto_rda
cd ${PROJECT_DIR}/work
xrun -sv -access +r -timescale 1ns/1ps -top tb_rda ${PROJECT_DIR}/frontend/rda.sv ${PROJECT_DIR}/frontend/tb_rda.sv -l ${PROJECT_DIR}/reports/simulacao.log
#simvision waves.shm &
