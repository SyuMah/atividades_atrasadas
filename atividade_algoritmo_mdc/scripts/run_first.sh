export DESIGNS="mdc_fsm"
export USER=11
export PROJECT_DIR=/prj/ci/workarea/aluno11/projetos/turma2/atividades_atrasadas/atividade_algoritmo_mdc
cd ${PROJECT_DIR}/work
xrun -sv -access +r -timescale 1ns/1ps -top tb_mdc_fsm ${PROJECT_DIR}/frontend/mdc_fsm.sv ${PROJECT_DIR}/frontend/tb_mdc_fsm.sv -l ${PROJECT_DIR}/reports/simulacao.log
#simvision waves.shm &
