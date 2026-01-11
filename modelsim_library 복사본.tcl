#QuartusII가 설치된 디렉토리를 설정한다.
#아래의 setting을 현재 QuartusII가 설치된 디렉토리로 수정한다.
#set QUARTUS_ROOTDIR c:/altera/quartus60
#set QUARTUS_ROOTDIR C:/altera/12.1/quartus
set QUARTUS_ROOTDIR C:/altera/14.1/quartus
#아래의 setting을 Modelsim 정품이 설치된 디렉토리로 수정한다. 수정시 win32 폴더의 위치까지 기입한다.
#set MODEL_TECH C:/EDA/Modeltech_5.7g/win32
#set MODEL_TECH C:/Modeltech_6.1f/win32
set MODEL_TECH c:/modelsim_dlx64_10.7c/win64pe
#모델심을 실행시킨후 -> Tools -> Excute Mecro.. -> 현재 파일 선택 

vlib $MODEL_TECH/../altera
cd $MODEL_TECH/../altera

vlib work
vmap work work

if { [ file isdirectory vhdl ] == 0 } \
   { \
     puts "Create vhdl directory... \n" 
     file mkdir vhdl
   } \
else \
   { \
     puts "Exist vhdl directory... \n"
   }

cd vhdl

# vlib altera_mf
# vmap altera_mf altera_mf
# vcom -93 -work altera_mf $QUARTUS_ROOTDIR/eda/sim_lib/altera_mf_components.vhd
# #vcom -87 -work altera_mf $QUARTUS_ROOTDIR/eda/sim_lib/altera_mf_87.vhd
# vcom -93 -work altera_mf $QUARTUS_ROOTDIR/eda/sim_lib/altera_mf.vhd
# 
# vlib lpm
# vmap lpm lpm
# vcom -93 -work lpm $QUARTUS_ROOTDIR/eda/sim_lib/220pack.vhd
# #vcom -87 -work lpm $QUARTUS_ROOTDIR/eda/sim_lib/220model_87.vhd
# vcom -93 -work lpm $QUARTUS_ROOTDIR/eda/sim_lib/220model.vhd
# 
#vlib stratix
#vmap stratix stratix
#vcom -93 -work stratix $QUARTUS_ROOTDIR/eda/sim_lib/stratix_atoms.vhd
#vcom -93 -work stratix $QUARTUS_ROOTDIR/eda/sim_lib/stratix_components.vhd
#
#vlib stratixii
#vmap stratixii stratixii
#vcom -93 -work stratixii $QUARTUS_ROOTDIR/eda/sim_lib/stratixii_atoms.vhd
#vcom -93 -work stratixii $QUARTUS_ROOTDIR/eda/sim_lib/stratixii_components.vhd
#
#vlib cyclone
#vmap cyclone cyclone
#vcom -93 -work cyclone $QUARTUS_ROOTDIR/eda/sim_lib/cyclone_atoms.vhd
#vcom -93 -work cyclone $QUARTUS_ROOTDIR/eda/sim_lib/cyclone_components.vhd
#
#vlib cycloneii
#vmap cycloneii cycloneii
#vcom -93 -work cycloneii $QUARTUS_ROOTDIR/eda/sim_lib/cycloneii_atoms.vhd
#vcom -93 -work cycloneii $QUARTUS_ROOTDIR/eda/sim_lib/cycloneii_components.vhd
#
#
#vlib stratixgx
#vmap stratixgx stratixgx
#vcom -93 -work stratixgx $QUARTUS_ROOTDIR/eda/sim_lib/stratixgx_atoms.vhd
#vcom -93 -work stratixgx $QUARTUS_ROOTDIR/eda/sim_lib/stratixgx_components.vhd
# 
# vlib sgate
# vmap sgate sgate
# vcom -93 -work sgate $QUARTUS_ROOTDIR/eda/sim_lib/sgate_pack.vhd
# vcom -93 -work sgate $QUARTUS_ROOTDIR/eda/sim_lib/sgate.vhd

# vlib altgxb
# vmap altgxb altgxb
# vcom -93 -work altgxb $QUARTUS_ROOTDIR/eda/sim_lib/stratixgx_mf.vhd
# vcom -93 -work altgxb $QUARTUS_ROOTDIR/eda/sim_lib/stratixgx_mf_components.vhd
# 
# vlib stratixgx_gxb
# vmap stratixgx_gxb stratixgx_gxb
# vcom -93 -work stratixgx_gxb $QUARTUS_ROOTDIR/eda/sim_lib/stratixgx_mf.vhd
# vcom -93 -work stratixgx_gxb $QUARTUS_ROOTDIR/eda/sim_lib/stratixgx_mf_components.vhd
# vcom -93 -work stratixgx_gxb $QUARTUS_ROOTDIR/eda/sim_lib/stratixgx_hssi_atoms.vhd
# vcom -93 -work stratixgx_gxb $QUARTUS_ROOTDIR/eda/sim_lib/stratixgx_hssi_components.vhd
# 
# vlib stratixgx_hssi
# vmap stratixgx_hssi stratixgx_hssi
# vcom -93 -work stratixgx_hssi $QUARTUS_ROOTDIR/eda/sim_lib/stratixgx_hssi_atoms.vhd
# vcom -93 -work stratixgx_hssi $QUARTUS_ROOTDIR/eda/sim_lib/stratixgx_hssi_components.vhd
# 
# vlib stratixiigx
# vmap stratixiigx stratixiigx
# vcom -93 -work stratixiigx $QUARTUS_ROOTDIR/eda/sim_lib/stratixiigx_atoms.vhd
# vcom -93 -work stratixiigx $QUARTUS_ROOTDIR/eda/sim_lib/stratixiigx_components.vhd
# 
# vlib stratixiigx_hssi
# vmap stratixiigx_hssi stratixiigx_hssi
# vcom -93 -work stratixiigx_hssi $QUARTUS_ROOTDIR/eda/sim_lib/stratixiigx_hssi_components.vhd
# vcom -93 -work stratixiigx_hssi $QUARTUS_ROOTDIR/eda/sim_lib/stratixiigx_hssi_atoms.vhd

# vlib apex20k
# vmap apex20k apex20k
# vcom -93 -work apex20k $QUARTUS_ROOTDIR/eda/sim_lib/apex20k_atoms.vhd
# vcom -93 -work apex20k $QUARTUS_ROOTDIR/eda/sim_lib/apex20k_components.vhd

# vlib apex20ke
# vmap apex20ke apex20ke
# vcom -93 -work apex20ke $QUARTUS_ROOTDIR/eda/sim_lib/apex20ke_atoms.vhd
# vcom -87 -work apex20ke $QUARTUS_ROOTDIR/eda/sim_lib/apex20ke_atoms_87.vhd
# vcom -93 -work apex20ke $QUARTUS_ROOTDIR/eda/sim_lib/apex20ke_components.vhd

# vlib apexii
# vmap apexii apexii
# vcom -93 -work apexii $QUARTUS_ROOTDIR/eda/sim_lib/apexii_atoms.vhd
# vcom -93 -work apexii $QUARTUS_ROOTDIR/eda/sim_lib/apexii_components.vhd

vlib max
vmap max max
vcom -93 -work max $QUARTUS_ROOTDIR/eda/sim_lib/max_atoms.vhd
vcom -93 -work max $QUARTUS_ROOTDIR/eda/sim_lib/max_components.vhd

vlib maxii
vmap maxii maxii
vcom -93 -work maxii $QUARTUS_ROOTDIR/eda/sim_lib/maxii_atoms.vhd
vcom -93 -work maxii $QUARTUS_ROOTDIR/eda/sim_lib/maxii_components.vhd

# vlib flex10ke
# vmap flex10ke flex10ke
# vcom -93 -work flex10ke $QUARTUS_ROOTDIR/eda/sim_lib/flex10ke_atoms.vhd
# vcom -93 -work flex10ke $QUARTUS_ROOTDIR/eda/sim_lib/flex10ke_components.vhd

# vlib flex6000
# vmap flex6000 flex6000
# vcom -93 -work flex6000 $QUARTUS_ROOTDIR/eda/sim_lib/flex6000_atoms.vhd
# vcom -93 -work flex6000 $QUARTUS_ROOTDIR/eda/sim_lib/flex6000_components.vhd

#sclee
#vlib mercury
#vmap mercury mercury
#vcom -93 -work mercury $QUARTUS_ROOTDIR/eda/sim_lib/mercury_atoms.vhd
#vcom -93 -work mercury $QUARTUS_ROOTDIR/eda/sim_lib/mercury_components.vhd

# vlib hcstratix
# vmap hcstratix hcstratix
# vcom -93 -work hcstratix $QUARTUS_ROOTDIR/eda/sim_lib/hcstratix_atoms.vhd
# vcom -93 -work hcstratix $QUARTUS_ROOTDIR/eda/sim_lib/hcstratix_components.vhd

# vlib hardcopyii
# vmap hardcopyii hardcopyii
# vcom -93 -work hardcopyii $QUARTUS_ROOTDIR/eda/sim_lib/hardcopyii_atoms.vhd
# vcom -93 -work hardcopyii $QUARTUS_ROOTDIR/eda/sim_lib/hardcopyii_components.vhd


vlib altera
vmap altera altera

vlib lpm
vmap lpm lpm

vlib sgate
vmap sgate sgate

vlib altera_mf
vmap altera_mf altera_mf


vcom     "$QUARTUS_ROOTDIR/eda/sim_lib/altera_syn_attributes.vhd"        -work altera      
vcom     "$QUARTUS_ROOTDIR/eda/sim_lib/altera_standard_functions.vhd"    -work altera      
vcom     "$QUARTUS_ROOTDIR/eda/sim_lib/alt_dspbuilder_package.vhd"       -work altera      
vcom     "$QUARTUS_ROOTDIR/eda/sim_lib/altera_europa_support_lib.vhd"    -work altera      
vcom     "$QUARTUS_ROOTDIR/eda/sim_lib/altera_primitives_components.vhd" -work altera      
vcom     "$QUARTUS_ROOTDIR/eda/sim_lib/altera_primitives.vhd"            -work altera      
vcom     "$QUARTUS_ROOTDIR/eda/sim_lib/220pack.vhd"                      -work lpm         
vcom     "$QUARTUS_ROOTDIR/eda/sim_lib/220model.vhd"                     -work lpm         
vcom     "$QUARTUS_ROOTDIR/eda/sim_lib/sgate_pack.vhd"                   -work sgate       
vcom     "$QUARTUS_ROOTDIR/eda/sim_lib/sgate.vhd"                        -work sgate       
vcom     "$QUARTUS_ROOTDIR/eda/sim_lib/altera_mf_components.vhd"         -work altera_mf   
vcom     "$QUARTUS_ROOTDIR/eda/sim_lib/altera_mf.vhd"                    -work altera_mf  



vlib cycloneiv
vmap cycloneiv cycloneiv
vcom -93 -work cycloneiv $QUARTUS_ROOTDIR/eda/sim_lib/cycloneiv_atoms.vhd
vcom -93 -work cycloneiv $QUARTUS_ROOTDIR/eda/sim_lib/cycloneiv_components.vhd

vlib cycloneive
vmap cycloneive cycloneive
vcom -93 -work cycloneive $QUARTUS_ROOTDIR/eda/sim_lib/cycloneive_atoms.vhd
vcom -93 -work cycloneive $QUARTUS_ROOTDIR/eda/sim_lib/cycloneive_components.vhd

# vlib cyclonev
# vmap cyclonev cyclonev
# 
# vlog -sv "$QUARTUS_ROOTDIR/eda/sim_lib/mentor/cyclonev_atoms_ncrypt.v"   -work cyclonev    
# vcom     "$QUARTUS_ROOTDIR/eda/sim_lib/cyclonev_atoms.vhd"               -work cyclonev    
# vcom     "$QUARTUS_ROOTDIR/eda/sim_lib/cyclonev_components.vhd"          -work cyclonev    



cd ..
pwd

if { [ file isdirectory verilog ] == 0 } \
   { \
     puts "Create verilog directory... \n" 
     file mkdir verilog
   } \
else \
   { \
     puts "Exist verilog directory... \n"
   }


cd verilog
pwd

vlib altera_mf_ver
vmap altera_mf_ver altera_mf_ver
vlog -work altera_mf_ver $QUARTUS_ROOTDIR/eda/sim_lib/altera_mf.v

vlib lpm_ver
vmap lpm_ver lpm_ver
vlog -work lpm_ver $QUARTUS_ROOTDIR/eda/sim_lib/220model.v

# vlib stratix_ver
# vmap stratix_ver stratix_ver
# vlog -work stratix_ver $QUARTUS_ROOTDIR/eda/sim_lib/stratix_atoms.v
# 
# vlib stratixii_ver
# vmap stratixii_ver stratixii_ver
# vlog -work stratixii_ver $QUARTUS_ROOTDIR/eda/sim_lib/stratixii_atoms.v
# 
# vlib cyclone_ver
# vmap cyclone_ver cyclone_ver
# vlog -work cyclone_ver $QUARTUS_ROOTDIR/eda/sim_lib/cyclone_atoms.v
# 
# vlib cycloneii_ver
# vmap cycloneii_ver cycloneii_ver
# vlog -work cycloneii_ver $QUARTUS_ROOTDIR/eda/sim_lib/cycloneii_atoms.v
# 
# vlib stratixgx_ver
# vmap stratixgx_ver stratixgx_ver
# vlog -work stratixgx_ver $QUARTUS_ROOTDIR/eda/sim_lib/stratixgx_atoms.v

vlib sgate_ver
vmap sgate_ver sgate_ver
vlog -work sgate_ver $QUARTUS_ROOTDIR/eda/sim_lib/sgate.v

# vlib altgxb_ver
# vmap altgxb_ver altgxb_ver
# vlog -work altgxb_ver $QUARTUS_ROOTDIR/eda/sim_lib/stratixgx_mf.v
# 
# vlib stratixgx_gxb_ver
# vmap stratixgx_gxb_ver stratixgx_gxb_ver
# vlog -work stratixgx_gxb_ver $QUARTUS_ROOTDIR/eda/sim_lib/stratixgx_mf.v
# vlog -work stratixgx_gxb_ver $QUARTUS_ROOTDIR/eda/sim_lib/stratixgx_hssi_atoms.v
# 
# vlib stratixgx_hssi_ver
# vmap stratixgx_hssi_ver stratixgx_hssi_ver
# vlog -work stratixgx_gxb_ver $QUARTUS_ROOTDIR/eda/sim_lib/stratixgx_hssi_atoms.v
# 
# vlib stratixiigx_ver
# vmap stratixiigx_ver stratixiigx_ver
# vlog -work stratixiigx_ver $QUARTUS_ROOTDIR/eda/sim_lib/stratixiigx_atoms.v
# 
# vlib stratixiigx_hssi_ver
# vmap stratixiigx_hssi_ver stratixiigx_hssi_ver
# vlog -work stratixiigx_hssi_ver $QUARTUS_ROOTDIR/eda/sim_lib/stratixiigx_hssi_atoms.v

# vlib apex20k_ver
# vmap apex20k_ver apex20k_ver
# vlog -work apex20k_ver $QUARTUS_ROOTDIR/eda/sim_lib/apex20k_atoms.v

# vlib apex20ke_ver
# vmap apex20ke_ver apex20ke_ver
# vlog -work apex20ke_ver $QUARTUS_ROOTDIR/eda/sim_lib/apex20ke_atoms.v

# vlib apexii_ver
# vmap apexii_ver apexii_ver
# vlog -work apexii_ver $QUARTUS_ROOTDIR/eda/sim_lib/apexii_atoms.v

vlib max_ver
vmap max_ver max_ver
vlog -work max_ver $QUARTUS_ROOTDIR/eda/sim_lib/max_atoms.v

vlib maxii_ver
vmap maxii_ver maxii_ver
vlog -work maxii_ver $QUARTUS_ROOTDIR/eda/sim_lib/maxii_atoms.v

# vlib flex10ke_ver
# vmap flex10ke_ver flex10ke_ver
# vlog -work flex10ke_ver $QUARTUS_ROOTDIR/eda/sim_lib/flex10ke_atoms.v

# vlib flex6000_ver
# vmap flex6000_ver flex6000_ver
# vlog -work flex6000_ver $QUARTUS_ROOTDIR/eda/sim_lib/flex6000_atoms.v

#sclee
#vlib mercury_ver
#vmap mercury_ver mercury_ver
#vlog -work mercury_ver $QUARTUS_ROOTDIR/eda/sim_lib/mercury_atoms.v

# vlib hcstratix_ver
# vmap hcstratix_ver hcstratix_ver
# vlog -work hcstratix_ver $QUARTUS_ROOTDIR/eda/sim_lib/hcstratix_atoms.v

# vlib hardcopyii_ver
# vmap hardcopyii_ver hardcopyii_ver
# vlog -work hardcopyii_ver $QUARTUS_ROOTDIR/eda/sim_lib/hardcopyii_atoms.v




vlib cycloneiv_ver
vmap cycloneiv_ver cycloneiv_ver
vlog -work cycloneiv_ver $QUARTUS_ROOTDIR/eda/sim_lib/cycloneiv_atoms.v

vlib cycloneive_ver
vmap cycloneive_ver cycloneive_ver
vlog -work cycloneive_ver $QUARTUS_ROOTDIR/eda/sim_lib/cycloneive_atoms.v

# ensure_lib                       cyclonev_ver/         
# vmap       cyclonev_ver          cyclonev_ver/         
#  
# vlog     "$QUARTUS_INSTALL_DIR/eda/sim_lib/mentor/cyclonev_atoms_ncrypt.v"          -work cyclonev_ver         
# vlog     "$QUARTUS_INSTALL_DIR/eda/sim_lib/mentor/cyclonev_hmi_atoms_ncrypt.v"      -work cyclonev_ver         
# vlog     "$QUARTUS_INSTALL_DIR/eda/sim_lib/cyclonev_atoms.v"                        -work cyclonev_ver         

proc ensure_lib { lib } { if ![file isdirectory $lib] { vlib $lib } }

#ensure_lib                       altera_ver/           
#vmap       altera_ver            altera_ver/   
ensure_lib                       lpm_ver/              
vmap       lpm_ver               lpm_ver/              
      

#vlog     "$QUARTUS_ROOTDIR/eda/sim_lib/altera_primitives.v"                     -work altera_ver     
vlog     "$QUARTUS_ROOTDIR/eda/sim_lib/220model.v"                              -work lpm_ver                    


cd ..
cd ..
pwd

file attribute modelsim.ini -readonly 0
set input [open modelsim.ini r]
set test1 [read $input]
regsub {(\[Library\])\n([A-Z,a-z,;,0-9,\n])} $test1 {\1

altera_mf = $MODEL_TECH/../altera/vhdl/altera_mf
altera_mf_ver = $MODEL_TECH/../altera/verilog/altera_mf_ver
lpm = $MODEL_TECH/../altera/vhdl/lpm
lpm_ver = $MODEL_TECH/../altera/verilog/lpm_ver

altera = $MODEL_TECH/../altera/vhdl/altera
;altera_ver = $MODEL_TECH/../altera/verilog/altera_ver

;altgxb = $MODEL_TECH/../altera/vhdl/altgxb
;altgxb_ver = $MODEL_TECH/../altera/verilog/altgxb_ver
sgate = $MODEL_TECH/../altera/vhdl/sgate
sgate_ver = $MODEL_TECH/../altera/verilog/sgate_ver
;cyclone = $MODEL_TECH/../altera/vhdl/cyclone
;cyclone_ver = $MODEL_TECH/../altera/verilog/cyclone_ver
;cycloneii = $MODEL_TECH/../altera/vhdl/cycloneii
;cycloneii_ver = $MODEL_TECH/../altera/verilog/cycloneii_ver
;stratix = $MODEL_TECH/../altera/vhdl/stratix
;stratix_ver = $MODEL_TECH/../altera/verilog/stratix_ver
;stratixii = $MODEL_TECH/../altera/vhdl/stratixii
;stratixii_ver = $MODEL_TECH/../altera/verilog/stratixii_ver
;stratixgx = $MODEL_TECH/../altera/vhdl/stratixgx
;stratixgx_ver = $MODEL_TECH/../altera/verilog/stratixgx_ver
;stratixgx_gxb = $MODEL_TECH/../altera/vhdl/stratixgx_gxb
;stratixgx_hssi = $MODEL_TECH/../altera/vhdl/stratixgx_hssi
;stratixgx_gxb_ver = $MODEL_TECH/../altera/verilog/stratixgx_gxb_ver
;stratixgx_hssi_ver = $MODEL_TECH/../altera/verilog/stratixgx_hssi_ver
;stratixiigx = $MODEL_TECH/../altera/vhdl/stratixiigx
;stratixiigx_hssi = $MODEL_TECH/../altera/vhdl/stratixiigx_hssi
;stratixiigx_ver = $MODEL_TECH/../altera/verilog/stratixiigx_ver
;stratixiigx_hssi_ver = $MODEL_TECH/../altera/verilog/stratixiigx_hssi_ver

;apex20k = $MODEL_TECH/../altera/vhdl/apex20k
;apex20k_ver = $MODEL_TECH/../altera/verilog/apex20k_ver
;apex20ke = $MODEL_TECH/../altera/vhdl/apex20ke
;apex20ke_ver = $MODEL_TECH/../altera/verilog/apex20ke_ver
;apexii = $MODEL_TECH/../altera/vhdl/apexii
;apexii_ver = $MODEL_TECH/../altera/verilog/apexii_ver
max = $MODEL_TECH/../altera/vhdl/max
max_ver = $MODEL_TECH/../altera/verilog/max_ver
maxii = $MODEL_TECH/../altera/vhdl/maxii
maxii_ver = $MODEL_TECH/../altera/verilog/maxii_ver
;flex10ke = $MODEL_TECH/../altera/vhdl/flex10ke
;flex10ke_ver = $MODEL_TECH/../altera/verilog/flex10ke_ver
;flex6000 = $MODEL_TECH/../altera/vhdl/flex6000
;flex6000_ver = $MODEL_TECH/../altera/verilog/flex6000_ver
;sclee
;mercury = $MODEL_TECH/../altera/vhdl/mercury
;mercury_ver = $MODEL_TECH/../altera/verilog/mercury_ver
;hcstratix = $MODEL_TECH/../altera/vhdl/hcstratix
;hcstratix_ver = $MODEL_TECH/../altera/verilog/hcstratix_ver
;hardcopyii = $MODEL_TECH/../altera/vhdl/hardcopyii
;hardcopyii_ver = $MODEL_TECH/../altera/verilog/hardcopyii_ver

cycloneiv = $MODEL_TECH/../altera/vhdl/cycloneiv
cycloneiv_ver = $MODEL_TECH/../altera/verilog/cycloneiv_ver
cycloneive = $MODEL_TECH/../altera/vhdl/cycloneive
cycloneive_ver = $MODEL_TECH/../altera/verilog/cycloneive_ver
;cyclonev = $MODEL_TECH/../altera/vhdl/cyclonev
;cyclonev_ver = $MODEL_TECH/../altera/verilog/cyclonev_ver



\2} altera
close $input
set input [open modelsim.ini w]
puts $input "$altera"
flush $input
close $input
file attribute modelsim.ini -readonly 1

puts "modelsim library......
setting....
successful !!!!!"


# END SETTING #
