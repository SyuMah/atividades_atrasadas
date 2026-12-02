export DESIGNS="memory"
export USER=11
export PROJECT_DIR=/prj/ci/workarea/aluno11/projetos/turma2/atividades_atrasadas/atividade_modelamento_de_estimulos
cd ${PROJECT_DIR}/work
xrun -64bit -sv -uvm -incdir ${PROJECT_DIR}/frontend ${PROJECT_DIR}/frontend/memory_pkg.sv ${PROJECT_DIR}/frontend/top.sv -l ${PROJECT_DIR}/reports/simulacao.log
