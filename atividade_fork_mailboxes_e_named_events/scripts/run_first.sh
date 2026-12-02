export DESIGNS="tb_fork_mailbox"
export USER=11
export PROJECT_DIR=/prj/ci/workarea/aluno11/projetos/turma2/atividades_atrasadas/atividade_fork_mailboxes_e_named_events
cd ${PROJECT_DIR}/work
xrun -sv -access +r -timescale 1ns/1ps -top tb_fork_mailbox ${PROJECT_DIR}/frontend/tb_fork_mailbox.sv -l ${PROJECT_DIR}/reports/simulacao.log
