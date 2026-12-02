export DESIGNS="exercicio"
export USER=11
export PROJECT_DIR=/prj/ci/workarea/aluno11/projetos/turma2/atividades_atrasadas/exercicio
cd ${PROJECT_DIR}/frontend
xrun -64bit -sv -uvm soma_if.sv soma.sv top_tb.sv -f files.f -access +rwc -xmlibdirname ${PROJECT_DIR}/work/xcelium.d -l ${PROJECT_DIR}/reports/simulacao.log
rm -rf ${PROJECT_DIR}/frontend/xrun.* ${PROJECT_DIR}/frontend/.simvision
