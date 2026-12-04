
export DESIGNS="picorv32" ;# put here the name of current design
export USER=11 ;# put here YOUR user name at this machine
export PROJECT_DIR=/prj/ci/workarea/aluno11/projetos/turma2/atividades_atrasadas/atividade_timing_reports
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
# programa e carrega script para síntese automatizada


for S in p1_timing p1_sweep p2_loads; do
genus -abort_on_error -lic_startup Genus_Synthesis -lic_startup_options Genus_Physical_Opt -log genus_${S} -overwrite -files ${PROJECT_DIR}/backend/synthesis/scripts/${S}.tcl
done
cd ${PROJECT_DIR}/backend/synthesis/reports
python3 -I ${PROJECT_DIR}/backend/synthesis/scripts/path_schematic.py p1_10MHz_timing_pins.rpt p1_esquematico_caminho_critico
for K in completo compacto; do
dot -Tsvg p1_esquematico_caminho_critico_${K}.dot -o p1_esquematico_caminho_critico_${K}.svg
done
cd ${PROJECT_DIR}/backend/synthesis/work
