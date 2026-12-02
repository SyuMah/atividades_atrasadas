
export DESIGNS="somador" ;# put here the name of current design
export USER=11 ;# put here YOUR user name at this machine
export PROJECT_DIR=/prj/ci/workarea/aluno11/projetos/turma2/atividades_atrasadas/atividade_analise_da_influencia_de_timing_constraints_no_desempenho
export BACKEND_DIR=${PROJECT_DIR}/backend
export TECH_DIR=/pdk/gpdk045 ;# technology dependent
export HDL_NAME=${DESIGNS}
#
#module add cdn/genus/genus211 		;# GENUS
#module add cdn/xcelium/xcelium2209 	;# XCELIUM
#module add cdn/innovus/innovus211 	;# INNOVUS
#module add cdn/ic/ic231 		;# VIRTUOSO
#module add cdn/assura/assura41 		;# ASSURA


# Para executar o GENUS
cd ${PROJECT_DIR}/backend/synthesis/work
# apenas o programa
#genus -abort_on_error -lic_startup Genus_Synthesis -lic_startup_options Genus_Physical_Opt -log genus -overwrite
# programa e carrega script para síntese automatizada
genus -abort_on_error -lic_startup Genus_Synthesis -lic_startup_options Genus_Physical_Opt -log genus -overwrite -files ${PROJECT_DIR}/backend/synthesis/scripts/${DESIGNS}.tcl


