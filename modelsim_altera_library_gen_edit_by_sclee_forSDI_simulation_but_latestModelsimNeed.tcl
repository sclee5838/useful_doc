#QuartusII가 설치된 디렉토리를 설정한다.
#아래의 setting을 현재 QuartusII가 설치된 디렉토리로 수정한다.
#set QUARTUS_ROOTDIR c:/altera/quartus60
#set QUARTUS_ROOTDIR C:/altera/12.1/quartus

set QUARTUS_ROOTDIR C:/altera/13.1/quartus
set QUARTUS_INSTALL_DIR C:/altera/13.1/quartus
#set C5_CUSTOMPHY_QSYS_SIMDIR D:/work3/Modelsim/20150519_tlv420s_sim/source/sdi_customphy/sdI_c5_customphy_sim
#set C5_TRX_RECONFIG_QSYS_SIMDIR D:/work3/Modelsim/20150519_tlv420s_sim/source/sdi_trx_reconfig/c5_trx_reconfig_sim

set C5_CUSTOMPHY_QSYS_SIMDIR D:/work3/FPGA/TLV420S/v1/FPGA/xcvr_sdi2_version/source/sdi_customphy/sdI_c5_customphy_sim
set C5_TRX_RECONFIG_QSYS_SIMDIR D:/work3/FPGA/TLV420S/v1/FPGA/xcvr_sdi2_version/source/sdi_trx_reconfig/c5_trx_reconfig_sim
set C5_ALTSDI2_QSYS_SIMDIR D:/work3/FPGA/TLV420S/v1/FPGA/xcvr_sdi2_version/source/sdi_ii_megafunction/altsdi2_megaft_sim


#아래의 setting을 Modelsim 정품이 설치된 디렉토리로 수정한다. 수정시 win32 폴더의 위치까지 기입한다.
#set MODEL_TECH C:/EDA/Modeltech_5.7g/win32
set MODEL_TECH G:/M6.1f/win32
#set MODEL_TECH C:/modeltech_pe_10.4a/win32pe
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

#vlib altera_mf
#vmap altera_mf altera_mf
# vcom -93 -work altera_mf $QUARTUS_ROOTDIR/eda/sim_lib/altera_mf_components.vhd
# #vcom -87 -work altera_mf $QUARTUS_ROOTDIR/eda/sim_lib/altera_mf_87.vhd
# vcom -93 -work altera_mf $QUARTUS_ROOTDIR/eda/sim_lib/altera_mf.vhd

#vlib lpm
#vmap lpm lpm
#vcom -93 -work lpm $QUARTUS_ROOTDIR/eda/sim_lib/220pack.vhd
# #vcom -87 -work lpm $QUARTUS_ROOTDIR/eda/sim_lib/220model_87.vhd
#vcom -93 -work lpm $QUARTUS_ROOTDIR/eda/sim_lib/220model.vhd

#vlib altera
#vmap altera altera
#vcom -work altera -2002 -explicit $QUARTUS_ROOTDIR/eda/sim_lib/altera_primitives_components.vhd
#vcom -work altera -2002 -explicit $QUARTUS_ROOTDIR/eda/sim_lib/altera_primitives.vhd

#vlib sgate
#vmap sgate sgate
#vcom -work sgate -2002 -explicit $QUARTUS_ROOTDIR/eda/sim_lib/sgate_pack.vhd
#vcom -work sgate -2002 -explicit $QUARTUS_ROOTDIR/eda/sim_lib/sgate.vhd

#vlib altera_lnsim
#vmap altera_lnsim altera_lnsim
#vcom -work altera_lnsim -2002 -explicit $QUARTUS_ROOTDIR/eda/sim_lib/altera_lnsim_components.vhd

#vlib stratix
#vmap stratix stratix
#vcom -93 -work stratix $QUARTUS_ROOTDIR/eda/sim_lib/stratix_atoms.vhd
#vcom -93 -work stratix $QUARTUS_ROOTDIR/eda/sim_lib/stratix_components.vhd

#vlib stratixii
#vmap stratixii stratixii
#vcom -93 -work stratixii $QUARTUS_ROOTDIR/eda/sim_lib/stratixii_atoms.vhd
#vcom -93 -work stratixii $QUARTUS_ROOTDIR/eda/sim_lib/stratixii_components.vhd

#vlib cyclone
#vmap cyclone cyclone
#vcom -93 -work cyclone $QUARTUS_ROOTDIR/eda/sim_lib/cyclone_atoms.vhd
#vcom -93 -work cyclone $QUARTUS_ROOTDIR/eda/sim_lib/cyclone_components.vhd

#vlib cycloneii
#vmap cycloneii cycloneii
#vcom -93 -work cycloneii $QUARTUS_ROOTDIR/eda/sim_lib/cycloneii_atoms.vhd
#vcom -93 -work cycloneii $QUARTUS_ROOTDIR/eda/sim_lib/cycloneii_components.vhd

#vlib stratixgx
#vmap stratixgx stratixgx
#vcom -93 -work stratixgx $QUARTUS_ROOTDIR/eda/sim_lib/stratixgx_atoms.vhd
#vcom -93 -work stratixgx $QUARTUS_ROOTDIR/eda/sim_lib/stratixgx_components.vhd

#vlib sgate
#vmap sgate sgate
#vcom -93 -work sgate $QUARTUS_ROOTDIR/eda/sim_lib/sgate_pack.vhd
#vcom -93 -work sgate $QUARTUS_ROOTDIR/eda/sim_lib/sgate.vhd

#vlib altgxb
#vmap altgxb altgxb
#vcom -93 -work altgxb $QUARTUS_ROOTDIR/eda/sim_lib/stratixgx_mf.vhd
#vcom -93 -work altgxb $QUARTUS_ROOTDIR/eda/sim_lib/stratixgx_mf_components.vhd
#
#vlib stratixgx_gxb
#vmap stratixgx_gxb stratixgx_gxb
#vcom -93 -work stratixgx_gxb $QUARTUS_ROOTDIR/eda/sim_lib/stratixgx_mf.vhd
#vcom -93 -work stratixgx_gxb $QUARTUS_ROOTDIR/eda/sim_lib/stratixgx_mf_components.vhd
#vcom -93 -work stratixgx_gxb $QUARTUS_ROOTDIR/eda/sim_lib/stratixgx_hssi_atoms.vhd
#vcom -93 -work stratixgx_gxb $QUARTUS_ROOTDIR/eda/sim_lib/stratixgx_hssi_components.vhd

#vlib stratixgx_hssi
#vmap stratixgx_hssi stratixgx_hssi
#vcom -93 -work stratixgx_hssi $QUARTUS_ROOTDIR/eda/sim_lib/stratixgx_hssi_atoms.vhd
#vcom -93 -work stratixgx_hssi $QUARTUS_ROOTDIR/eda/sim_lib/stratixgx_hssi_components.vhd
#
#vlib stratixiigx
#vmap stratixiigx stratixiigx
#vcom -93 -work stratixiigx $QUARTUS_ROOTDIR/eda/sim_lib/stratixiigx_atoms.vhd
#vcom -93 -work stratixiigx $QUARTUS_ROOTDIR/eda/sim_lib/stratixiigx_components.vhd
#
#vlib stratixiigx_hssi
#vmap stratixiigx_hssi stratixiigx_hssi
#vcom -93 -work stratixiigx_hssi $QUARTUS_ROOTDIR/eda/sim_lib/stratixiigx_hssi_components.vhd
#vcom -93 -work stratixiigx_hssi $QUARTUS_ROOTDIR/eda/sim_lib/stratixiigx_hssi_atoms.vhd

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

#vlib max
#vmap max max
#vcom -93 -work max $QUARTUS_ROOTDIR/eda/sim_lib/max_atoms.vhd
#vcom -93 -work max $QUARTUS_ROOTDIR/eda/sim_lib/max_components.vhd
#
#vlib maxii
#vmap maxii maxii
#vcom -93 -work maxii $QUARTUS_ROOTDIR/eda/sim_lib/maxii_atoms.vhd
#vcom -93 -work maxii $QUARTUS_ROOTDIR/eda/sim_lib/maxii_components.vhd

# vlib flex10ke
# vmap flex10ke flex10ke
# vcom -93 -work flex10ke $QUARTUS_ROOTDIR/eda/sim_lib/flex10ke_atoms.vhd
# vcom -93 -work flex10ke $QUARTUS_ROOTDIR/eda/sim_lib/flex10ke_components.vhd

# vlib flex6000
# vmap flex6000 flex6000
# vcom -93 -work flex6000 $QUARTUS_ROOTDIR/eda/sim_lib/flex6000_atoms.vhd
# vcom -93 -work flex6000 $QUARTUS_ROOTDIR/eda/sim_lib/flex6000_components.vhd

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

# -------------------------------------------------------------

#by TELEVIEW
vlib altera
vmap altera altera

vlib lpm
vmap lpm lpm

vlib sgate
vmap sgate sgate

vlib altera_mf
vmap altera_mf altera_mf

vlib altera_lnsim
vmap altera_lnsim altera_lnsim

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

vlog -sv "$QUARTUS_ROOTDIR/eda/sim_lib/mentor/altera_lnsim_for_vhdl.sv"  -work altera_lnsim
vcom     "$QUARTUS_ROOTDIR/eda/sim_lib/altera_lnsim_components.vhd"      -work altera_lnsim


vlib cycloneiv
vmap cycloneiv cycloneiv
vcom -93 -work cycloneiv $QUARTUS_ROOTDIR/eda/sim_lib/cycloneiv_atoms.vhd
vcom -93 -work cycloneiv $QUARTUS_ROOTDIR/eda/sim_lib/cycloneiv_components.vhd

vlib cycloneive
vmap cycloneive cycloneive
vcom -93 -work cycloneive $QUARTUS_ROOTDIR/eda/sim_lib/cycloneive_atoms.vhd
vcom -93 -work cycloneive $QUARTUS_ROOTDIR/eda/sim_lib/cycloneive_components.vhd

vlib cyclonev
vmap cyclonev cyclonev
#vcom -93 -work cyclonev $QUARTUS_ROOTDIR/eda/sim_lib/cyclonev_atoms.vhd
#vcom -93 -work cyclonev $QUARTUS_ROOTDIR/eda/sim_lib/cyclonev_components.vhd


vlog -sv "$QUARTUS_ROOTDIR/eda/sim_lib/mentor/cyclonev_atoms_ncrypt.v"   -work cyclonev    
vcom     "$QUARTUS_ROOTDIR/eda/sim_lib/cyclonev_atoms.vhd"               -work cyclonev    
vcom     "$QUARTUS_ROOTDIR/eda/sim_lib/cyclonev_components.vhd"          -work cyclonev    


#by TELEVIEW
# -------------------------------------------------------------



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

#by TELEVIEW
#vlib altera_mf_ver
#vmap altera_mf_ver altera_mf_ver
#vlog -work altera_mf_ver $QUARTUS_ROOTDIR/eda/sim_lib/altera_mf.v
#
#vlib lpm_ver
#vmap lpm_ver lpm_ver
#vlog -work lpm_ver $QUARTUS_ROOTDIR/eda/sim_lib/220model.v
#

#vlib stratix_ver
#vmap stratix_ver stratix_ver
#vlog -work stratix_ver $QUARTUS_ROOTDIR/eda/sim_lib/stratix_atoms.v
#
#vlib stratixii_ver
#vmap stratixii_ver stratixii_ver
#vlog -work stratixii_ver $QUARTUS_ROOTDIR/eda/sim_lib/stratixii_atoms.v
#
#vlib cyclone_ver
#vmap cyclone_ver cyclone_ver
#vlog -work cyclone_ver $QUARTUS_ROOTDIR/eda/sim_lib/cyclone_atoms.v
#
#vlib cycloneii_ver
#vmap cycloneii_ver cycloneii_ver
#vlog -work cycloneii_ver $QUARTUS_ROOTDIR/eda/sim_lib/cycloneii_atoms.v


#
#vlib stratixgx_ver
#vmap stratixgx_ver stratixgx_ver
#vlog -work stratixgx_ver $QUARTUS_ROOTDIR/eda/sim_lib/stratixgx_atoms.v


#vlib altgxb_ver
#vmap altgxb_ver altgxb_ver
#vlog -work altgxb_ver $QUARTUS_ROOTDIR/eda/sim_lib/stratixgx_mf.v

#vlib stratixgx_gxb_ver
#vmap stratixgx_gxb_ver stratixgx_gxb_ver
#vlog -work stratixgx_gxb_ver $QUARTUS_ROOTDIR/eda/sim_lib/stratixgx_mf.v
#vlog -work stratixgx_gxb_ver $QUARTUS_ROOTDIR/eda/sim_lib/stratixgx_hssi_atoms.v
#
#vlib stratixgx_hssi_ver
#vmap stratixgx_hssi_ver stratixgx_hssi_ver
#vlog -work stratixgx_gxb_ver $QUARTUS_ROOTDIR/eda/sim_lib/stratixgx_hssi_atoms.v
#
#vlib stratixiigx_ver
#vmap stratixiigx_ver stratixiigx_ver
#vlog -work stratixiigx_ver $QUARTUS_ROOTDIR/eda/sim_lib/stratixiigx_atoms.v
#
#vlib stratixiigx_hssi_ver
#vmap stratixiigx_hssi_ver stratixiigx_hssi_ver
#vlog -work stratixiigx_hssi_ver $QUARTUS_ROOTDIR/eda/sim_lib/stratixiigx_hssi_atoms.v

# vlib apex20k_ver
# vmap apex20k_ver apex20k_ver
# vlog -work apex20k_ver $QUARTUS_ROOTDIR/eda/sim_lib/apex20k_atoms.v

# vlib apex20ke_ver
# vmap apex20ke_ver apex20ke_ver
# vlog -work apex20ke_ver $QUARTUS_ROOTDIR/eda/sim_lib/apex20ke_atoms.v

# vlib apexii_ver
# vmap apexii_ver apexii_ver
# vlog -work apexii_ver $QUARTUS_ROOTDIR/eda/sim_lib/apexii_atoms.v
#
#vlib max_ver
#vmap max_ver max_ver
#vlog -work max_ver $QUARTUS_ROOTDIR/eda/sim_lib/max_atoms.v
#
#vlib maxii_ver
#vmap maxii_ver maxii_ver
#vlog -work maxii_ver $QUARTUS_ROOTDIR/eda/sim_lib/maxii_atoms.v
#
# vlib flex10ke_ver
# vmap flex10ke_ver flex10ke_ver
# vlog -work flex10ke_ver $QUARTUS_ROOTDIR/eda/sim_lib/flex10ke_atoms.v

# vlib flex6000_ver
# vmap flex6000_ver flex6000_ver
# vlog -work flex6000_ver $QUARTUS_ROOTDIR/eda/sim_lib/flex6000_atoms.v

#vlib mercury_ver
#vmap mercury_ver mercury_ver
#vlog -work mercury_ver $QUARTUS_ROOTDIR/eda/sim_lib/mercury_atoms.v

# vlib hcstratix_ver
# vmap hcstratix_ver hcstratix_ver
# vlog -work hcstratix_ver $QUARTUS_ROOTDIR/eda/sim_lib/hcstratix_atoms.v

# vlib hardcopyii_ver
# vmap hardcopyii_ver hardcopyii_ver
# vlog -work hardcopyii_ver $QUARTUS_ROOTDIR/eda/sim_lib/hardcopyii_atoms.v


#by TELEVIEW

vlib cycloneiv_ver
vmap cycloneiv_ver cycloneiv_ver
vlog -work cycloneiv_ver $QUARTUS_ROOTDIR/eda/sim_lib/cycloneiv_atoms.v

vlib cycloneive_ver
vmap cycloneive_ver cycloneive_ver
vlog -work cycloneive_ver $QUARTUS_ROOTDIR/eda/sim_lib/cycloneive_atoms.v

#
# -- The following are copied from Atlera Custom SDI phy simulation msim_setup.tcl  by sclee
#


proc ensure_lib { lib } { if ![file isdirectory $lib] { vlib $lib } }
ensure_lib                  sdI_c5_customphy/
vmap       sdI_c5_customphy sdI_c5_customphy/

ensure_lib                       altera_ver/           
vmap       altera_ver            altera_ver/           
ensure_lib                       lpm_ver/              
vmap       lpm_ver               lpm_ver/              
ensure_lib                       sgate_ver/            
vmap       sgate_ver             sgate_ver/            
ensure_lib                       altera_mf_ver/        
vmap       altera_mf_ver         altera_mf_ver/        
ensure_lib                       altera_lnsim_ver/     
vmap       altera_lnsim_ver      altera_lnsim_ver/     
ensure_lib                       cyclonev_ver/         
vmap       cyclonev_ver          cyclonev_ver/         
ensure_lib                       cyclonev_hssi_ver/    
vmap       cyclonev_hssi_ver     cyclonev_hssi_ver/    
ensure_lib                       cyclonev_pcie_hip_ver/
vmap       cyclonev_pcie_hip_ver cyclonev_pcie_hip_ver/
 

vlog     "$QUARTUS_INSTALL_DIR/eda/sim_lib/altera_primitives.v"                     -work altera_ver           
vlog     "$QUARTUS_INSTALL_DIR/eda/sim_lib/220model.v"                              -work lpm_ver              
vlog     "$QUARTUS_INSTALL_DIR/eda/sim_lib/sgate.v"                                 -work sgate_ver            
vlog     "$QUARTUS_INSTALL_DIR/eda/sim_lib/altera_mf.v"                             -work altera_mf_ver        
vlog -sv "$QUARTUS_INSTALL_DIR/eda/sim_lib/altera_lnsim.sv"                         -work altera_lnsim_ver

vlog     "$QUARTUS_INSTALL_DIR/eda/sim_lib/mentor/cyclonev_atoms_ncrypt.v"          -work cyclonev_ver         
vlog     "$QUARTUS_INSTALL_DIR/eda/sim_lib/mentor/cyclonev_hmi_atoms_ncrypt.v"      -work cyclonev_ver         
vlog     "$QUARTUS_INSTALL_DIR/eda/sim_lib/cyclonev_atoms.v"                        -work cyclonev_ver         
vlog     "$QUARTUS_INSTALL_DIR/eda/sim_lib/mentor/cyclonev_hssi_atoms_ncrypt.v"     -work cyclonev_hssi_ver    
vlog     "$QUARTUS_INSTALL_DIR/eda/sim_lib/cyclonev_hssi_atoms.v"                   -work cyclonev_hssi_ver    
vlog     "$QUARTUS_INSTALL_DIR/eda/sim_lib/mentor/cyclonev_pcie_hip_atoms_ncrypt.v" -work cyclonev_pcie_hip_ver
vlog     "$QUARTUS_INSTALL_DIR/eda/sim_lib/cyclonev_pcie_hip_atoms.v"               -work cyclonev_pcie_hip_ver
	

vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/altera_xcvr_functions.sv"                       -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/altera_xcvr_functions.sv"                -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/altera_xcvr_custom.sv"                          -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/altera_xcvr_custom.sv"                   -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/av_xcvr_custom_nr.sv"                           -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/av_xcvr_custom_native.sv"                       -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/av_xcvr_custom_nr.sv"                    -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/av_xcvr_custom_native.sv"                -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/alt_xcvr_resync.sv"                             -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/alt_xcvr_resync.sv"                      -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/alt_xcvr_csr_common_h.sv"                       -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/alt_xcvr_csr_common.sv"                         -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/alt_xcvr_csr_pcs8g_h.sv"                        -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/alt_xcvr_csr_pcs8g.sv"                          -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/alt_xcvr_csr_selector.sv"                       -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/alt_xcvr_mgmt2dec.sv"                           -work sdI_c5_customphy
vlog     "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/altera_wait_generate.v"                         -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/alt_xcvr_csr_common_h.sv"                -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/alt_xcvr_csr_common.sv"                  -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/alt_xcvr_csr_pcs8g_h.sv"                 -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/alt_xcvr_csr_pcs8g.sv"                   -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/alt_xcvr_csr_selector.sv"                -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/alt_xcvr_mgmt2dec.sv"                    -work sdI_c5_customphy
vlog     "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/altera_wait_generate.v"                  -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/sv_reconfig_bundle_to_xcvr.sv"                  -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/sv_reconfig_bundle_to_ip.sv"                    -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/sv_reconfig_bundle_merger.sv"                   -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/sv_reconfig_bundle_to_xcvr.sv"           -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/sv_reconfig_bundle_to_ip.sv"             -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/sv_reconfig_bundle_merger.sv"            -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/av_xcvr_h.sv"                                   -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/av_xcvr_avmm_csr.sv"                            -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/av_tx_pma_ch.sv"                                -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/av_tx_pma.sv"                                   -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/av_rx_pma.sv"                                   -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/av_pma.sv"                                      -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/av_pcs_ch.sv"                                   -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/av_pcs.sv"                                      -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/av_xcvr_avmm.sv"                                -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/av_xcvr_native.sv"                              -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/av_xcvr_plls.sv"                                -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/av_xcvr_data_adapter.sv"                        -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/av_reconfig_bundle_to_basic.sv"                 -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/av_reconfig_bundle_to_xcvr.sv"                  -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/av_xcvr_h.sv"                            -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/av_xcvr_avmm_csr.sv"                     -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/av_tx_pma_ch.sv"                         -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/av_tx_pma.sv"                            -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/av_rx_pma.sv"                            -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/av_pma.sv"                               -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/av_pcs_ch.sv"                            -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/av_pcs.sv"                               -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/av_xcvr_avmm.sv"                         -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/av_xcvr_native.sv"                       -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/av_xcvr_plls.sv"                         -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/av_xcvr_data_adapter.sv"                 -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/av_reconfig_bundle_to_basic.sv"          -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/av_reconfig_bundle_to_xcvr.sv"           -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/av_hssi_8g_rx_pcs_rbc.sv"                       -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/av_hssi_8g_tx_pcs_rbc.sv"                       -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/av_hssi_common_pcs_pma_interface_rbc.sv"        -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/av_hssi_common_pld_pcs_interface_rbc.sv"        -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/av_hssi_pipe_gen1_2_rbc.sv"                     -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/av_hssi_rx_pcs_pma_interface_rbc.sv"            -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/av_hssi_rx_pld_pcs_interface_rbc.sv"            -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/av_hssi_tx_pcs_pma_interface_rbc.sv"            -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/av_hssi_tx_pld_pcs_interface_rbc.sv"            -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/av_hssi_8g_rx_pcs_rbc.sv"                -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/av_hssi_8g_tx_pcs_rbc.sv"                -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/av_hssi_common_pcs_pma_interface_rbc.sv" -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/av_hssi_common_pld_pcs_interface_rbc.sv" -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/av_hssi_pipe_gen1_2_rbc.sv"              -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/av_hssi_rx_pcs_pma_interface_rbc.sv"     -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/av_hssi_rx_pld_pcs_interface_rbc.sv"     -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/av_hssi_tx_pcs_pma_interface_rbc.sv"     -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/av_hssi_tx_pld_pcs_interface_rbc.sv"     -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/altera_xcvr_reset_control.sv"                   -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/alt_xcvr_reset_counter.sv"                      -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/altera_xcvr_reset_control.sv"            -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/alt_xcvr_reset_counter.sv"               -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/alt_xcvr_arbiter.sv"                            -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/alt_xcvr_m2s.sv"                                -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/alt_xcvr_arbiter.sv"                     -work sdI_c5_customphy
vlog -sv "$C5_CUSTOMPHY_QSYS_SIMDIR/altera_xcvr_custom_phy/mentor/alt_xcvr_m2s.sv"                         -work sdI_c5_customphy
vlog     "$C5_CUSTOMPHY_QSYS_SIMDIR/sdI_c5_customphy.v"                                                                          


ensure_lib                 c5_trx_reconfig/
vmap       c5_trx_reconfig c5_trx_reconfig/


vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/altera_xcvr_functions.sv"                                      -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/altera_xcvr_functions.sv"                               -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/av_xcvr_h.sv"                                                  -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/av_xcvr_h.sv"                                           -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_resync.sv"                                            -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/alt_xcvr_resync.sv"                                     -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig_h.sv"                                        -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/alt_xcvr_reconfig_h.sv"                                 -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig.sv"                                          -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/alt_xcvr_reconfig.sv"                                   -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig_cal_seq.sv"                                  -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/alt_xcvr_reconfig_cal_seq.sv"                           -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xreconf_cif.sv"                                            -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/alt_xreconf_cif.sv"                                     -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xreconf_uif.sv"                                            -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/alt_xreconf_uif.sv"                                     -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xreconf_basic_acq.sv"                                      -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/alt_xreconf_basic_acq.sv"                               -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig_analog.sv"                                   -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/alt_xcvr_reconfig_analog.sv"                            -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig_analog_av.sv"                                -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/alt_xcvr_reconfig_analog_av.sv"                         -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xreconf_analog_datactrl_av.sv"                             -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/alt_xreconf_analog_datactrl_av.sv"                      -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xreconf_analog_rmw_av.sv"                                  -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/alt_xreconf_analog_rmw_av.sv"                           -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xreconf_analog_ctrlsm.sv"                                  -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/alt_xreconf_analog_ctrlsm.sv"                           -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig_offset_cancellation.sv"                      -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/alt_xcvr_reconfig_offset_cancellation.sv"               -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig_offset_cancellation_av.sv"                   -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/alt_xcvr_reconfig_offset_cancellation_av.sv"            -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig_eyemon.sv"                                   -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/alt_xcvr_reconfig_eyemon.sv"                            -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig_dfe.sv"                                      -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/alt_xcvr_reconfig_dfe.sv"                               -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig_adce.sv"                                     -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/alt_xcvr_reconfig_adce.sv"                              -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig_dcd.sv"                                      -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/alt_xcvr_reconfig_dcd.sv"                               -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig_dcd_av.sv"                                   -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig_dcd_cal_av.sv"                               -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig_dcd_control_av.sv"                           -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/alt_xcvr_reconfig_dcd_av.sv"                            -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/alt_xcvr_reconfig_dcd_cal_av.sv"                        -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/alt_xcvr_reconfig_dcd_control_av.sv"                    -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig_mif.sv"                                      -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/alt_xcvr_reconfig_mif.sv"                               -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/av_xcvr_reconfig_mif.sv"                                       -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/av_xcvr_reconfig_mif_ctrl.sv"                                  -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/av_xcvr_reconfig_mif_avmm.sv"                                  -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/av_xcvr_reconfig_mif.sv"                                -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/av_xcvr_reconfig_mif_ctrl.sv"                           -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/av_xcvr_reconfig_mif_avmm.sv"                           -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig_pll.sv"                                      -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/alt_xcvr_reconfig_pll.sv"                               -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/av_xcvr_reconfig_pll.sv"                                       -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/av_xcvr_reconfig_pll_ctrl.sv"                                  -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/av_xcvr_reconfig_pll.sv"                                -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/av_xcvr_reconfig_pll_ctrl.sv"                           -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig_soc.sv"                                      -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig_cpu_ram.sv"                                  -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig_direct.sv"                                   -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_arbiter_acq.sv"                                            -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig_basic.sv"                                    -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/alt_arbiter_acq.sv"                                     -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/alt_xcvr_reconfig_basic.sv"                             -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/av_xrbasic_l2p_addr.sv"                                        -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/av_xrbasic_l2p_ch.sv"                                          -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/av_xrbasic_l2p_rom.sv"                                         -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/av_xrbasic_lif_csr.sv"                                         -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/av_xrbasic_lif.sv"                                             -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/av_xcvr_reconfig_basic.sv"                                     -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/av_xrbasic_l2p_addr.sv"                                 -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/av_xrbasic_l2p_ch.sv"                                   -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/av_xrbasic_l2p_rom.sv"                                  -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/av_xrbasic_lif_csr.sv"                                  -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/av_xrbasic_lif.sv"                                      -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/av_xcvr_reconfig_basic.sv"                              -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_arbiter.sv"                                           -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_m2s.sv"                                               -work c5_trx_reconfig
vlog     "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/altera_wait_generate.v"                                        -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_csr_selector.sv"                                      -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/alt_xcvr_arbiter.sv"                                    -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/alt_xcvr_m2s.sv"                                        -work c5_trx_reconfig
vlog     "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/altera_wait_generate.v"                                 -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/alt_xcvr_csr_selector.sv"                               -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/sv_reconfig_bundle_to_basic.sv"                                -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/sv_reconfig_bundle_to_basic.sv"                         -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/av_reconfig_bundle_to_basic.sv"                                -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/av_reconfig_bundle_to_xcvr.sv"                                 -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/av_reconfig_bundle_to_basic.sv"                         -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/mentor/av_reconfig_bundle_to_xcvr.sv"                          -work c5_trx_reconfig
vlog     "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig_cpu.v"                                       -work c5_trx_reconfig
vlog     "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig_cpu_reconfig_cpu.v"                          -work c5_trx_reconfig
vlog     "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig_cpu_reconfig_cpu_test_bench.v"               -work c5_trx_reconfig
vlog     "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig_cpu_mm_interconnect_0.v"                     -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig_cpu_irq_mapper.sv"                           -work c5_trx_reconfig
vlog     "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/altera_reset_controller.v"                                     -work c5_trx_reconfig
vlog     "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/altera_reset_synchronizer.v"                                   -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/altera_merlin_master_translator.sv"                            -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/altera_merlin_slave_translator.sv"                             -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/altera_merlin_master_agent.sv"                                 -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/altera_merlin_slave_agent.sv"                                  -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/altera_merlin_burst_uncompressor.sv"                           -work c5_trx_reconfig
vlog     "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/altera_avalon_sc_fifo.v"                                       -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig_cpu_mm_interconnect_0_addr_router.sv"        -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig_cpu_mm_interconnect_0_addr_router_001.sv"    -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig_cpu_mm_interconnect_0_id_router.sv"          -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig_cpu_mm_interconnect_0_id_router_001.sv"      -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig_cpu_mm_interconnect_0_cmd_xbar_demux.sv"     -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig_cpu_mm_interconnect_0_cmd_xbar_demux_001.sv" -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/altera_merlin_arbitrator.sv"                                   -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig_cpu_mm_interconnect_0_cmd_xbar_mux.sv"       -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig_cpu_mm_interconnect_0_cmd_xbar_mux_001.sv"   -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig_cpu_mm_interconnect_0_rsp_xbar_mux.sv"       -work c5_trx_reconfig
vlog -sv "$C5_TRX_RECONFIG_QSYS_SIMDIR/alt_xcvr_reconfig/alt_xcvr_reconfig_cpu_mm_interconnect_0_rsp_xbar_mux_001.sv"   -work c5_trx_reconfig
vlog     "$C5_TRX_RECONFIG_QSYS_SIMDIR/c5_trx_reconfig.v"                                                                                    



# -----------------------------------------------
# from here for SDI2 IP core test

ensure_lib                     tx_rst_coreclk_sync/
vmap       tx_rst_coreclk_sync tx_rst_coreclk_sync/
ensure_lib                     u_tx_phy_mgmt/      
vmap       u_tx_phy_mgmt       u_tx_phy_mgmt/      
ensure_lib                     u_tx_protocol/      
vmap       u_tx_protocol       u_tx_protocol/      
ensure_lib                     u_tx_phy_rst_ctrl/  
vmap       u_tx_phy_rst_ctrl   u_tx_phy_rst_ctrl/  
ensure_lib                     u_phy/              
vmap       u_phy               u_phy/              
ensure_lib                     u_phy_adapter/      
vmap       u_phy_adapter       u_phy_adapter/      
ensure_lib                     altsdi2_megaft/     
vmap       altsdi2_megaft      altsdi2_megaft/     


  vlog     "$C5_ALTSDI2_QSYS_SIMDIR/altera_reset_controller/altera_reset_controller.v"                    -work tx_rst_coreclk_sync
  vlog     "$C5_ALTSDI2_QSYS_SIMDIR/altera_reset_controller/altera_reset_synchronizer.v"                  -work tx_rst_coreclk_sync
  vlog     "$C5_ALTSDI2_QSYS_SIMDIR/sdi_ii_tx_phy_mgmt/mentor/src_hdl/sdi_ii_tx_phy_mgmt.v"               -work u_tx_phy_mgmt      
  vlog     "$C5_ALTSDI2_QSYS_SIMDIR/sdi_ii_tx_phy_mgmt/mentor/src_hdl/sdi_ii_tx_sample.v"                 -work u_tx_phy_mgmt      
  vlog     "$C5_ALTSDI2_QSYS_SIMDIR/sdi_ii_tx_phy_mgmt/mentor/src_hdl/sdi_ii_tx_xcvr_interface.v"         -work u_tx_phy_mgmt      
  vlog     "$C5_ALTSDI2_QSYS_SIMDIR/sdi_ii_tx_phy_mgmt/mentor/src_hdl/sdi_ii_tx_ce_gen.v"                 -work u_tx_phy_mgmt      
  vlog     "$C5_ALTSDI2_QSYS_SIMDIR/sdi_ii_tx_protocol/mentor/src_hdl/sdi_ii_tx_protocol.v"               -work u_tx_protocol      
  vlog     "$C5_ALTSDI2_QSYS_SIMDIR/sdi_ii_tx_protocol/mentor/src_hdl/sdi_ii_hd_crc.v"                    -work u_tx_protocol      
  vlog     "$C5_ALTSDI2_QSYS_SIMDIR/sdi_ii_tx_protocol/mentor/src_hdl/sdi_ii_hd_insert_ln.v"              -work u_tx_protocol      
  vlog     "$C5_ALTSDI2_QSYS_SIMDIR/sdi_ii_tx_protocol/mentor/src_hdl/sdi_ii_scrambler.v"                 -work u_tx_protocol      
  vlog     "$C5_ALTSDI2_QSYS_SIMDIR/sdi_ii_tx_protocol/mentor/src_hdl/sdi_ii_transmit.v"                  -work u_tx_protocol      
  vlog     "$C5_ALTSDI2_QSYS_SIMDIR/sdi_ii_tx_protocol/mentor/src_hdl/sdi_ii_vpid_insert.v"               -work u_tx_protocol      
  vlog     "$C5_ALTSDI2_QSYS_SIMDIR/sdi_ii_tx_protocol/mentor/src_hdl/sdi_ii_trsmatch.v"                  -work u_tx_protocol      
  vlog     "$C5_ALTSDI2_QSYS_SIMDIR/sdi_ii_tx_protocol/mentor/src_hdl/sdi_ii_sd_bits_conv.v"              -work u_tx_protocol      
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_reset_control/altera_xcvr_functions.sv"                   -work u_tx_phy_rst_ctrl  
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_reset_control/mentor/altera_xcvr_functions.sv"            -work u_tx_phy_rst_ctrl  
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_reset_control/alt_xcvr_resync.sv"                         -work u_tx_phy_rst_ctrl  
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_reset_control/mentor/alt_xcvr_resync.sv"                  -work u_tx_phy_rst_ctrl  
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_reset_control/altera_xcvr_reset_control.sv"               -work u_tx_phy_rst_ctrl  
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_reset_control/alt_xcvr_reset_counter.sv"                  -work u_tx_phy_rst_ctrl  
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_reset_control/mentor/altera_xcvr_reset_control.sv"        -work u_tx_phy_rst_ctrl  
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_reset_control/mentor/alt_xcvr_reset_counter.sv"           -work u_tx_phy_rst_ctrl  
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/altera_xcvr_functions.sv"                       -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/altera_xcvr_functions.sv"                -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/sv_reconfig_bundle_to_xcvr.sv"                  -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/sv_reconfig_bundle_to_ip.sv"                    -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/sv_reconfig_bundle_merger.sv"                   -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/sv_reconfig_bundle_to_xcvr.sv"           -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/sv_reconfig_bundle_to_ip.sv"             -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/sv_reconfig_bundle_merger.sv"            -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/av_xcvr_h.sv"                                   -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/av_xcvr_avmm_csr.sv"                            -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/av_tx_pma_ch.sv"                                -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/av_tx_pma.sv"                                   -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/av_rx_pma.sv"                                   -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/av_pma.sv"                                      -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/av_pcs_ch.sv"                                   -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/av_pcs.sv"                                      -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/av_xcvr_avmm.sv"                                -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/av_xcvr_native.sv"                              -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/av_xcvr_plls.sv"                                -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/av_xcvr_data_adapter.sv"                        -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/av_reconfig_bundle_to_basic.sv"                 -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/av_reconfig_bundle_to_xcvr.sv"                  -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/av_xcvr_h.sv"                            -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/av_xcvr_avmm_csr.sv"                     -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/av_tx_pma_ch.sv"                         -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/av_tx_pma.sv"                            -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/av_rx_pma.sv"                            -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/av_pma.sv"                               -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/av_pcs_ch.sv"                            -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/av_pcs.sv"                               -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/av_xcvr_avmm.sv"                         -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/av_xcvr_native.sv"                       -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/av_xcvr_plls.sv"                         -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/av_xcvr_data_adapter.sv"                 -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/av_reconfig_bundle_to_basic.sv"          -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/av_reconfig_bundle_to_xcvr.sv"           -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/av_hssi_8g_rx_pcs_rbc.sv"                       -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/av_hssi_8g_tx_pcs_rbc.sv"                       -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/av_hssi_common_pcs_pma_interface_rbc.sv"        -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/av_hssi_common_pld_pcs_interface_rbc.sv"        -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/av_hssi_pipe_gen1_2_rbc.sv"                     -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/av_hssi_rx_pcs_pma_interface_rbc.sv"            -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/av_hssi_rx_pld_pcs_interface_rbc.sv"            -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/av_hssi_tx_pcs_pma_interface_rbc.sv"            -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/av_hssi_tx_pld_pcs_interface_rbc.sv"            -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/av_hssi_8g_rx_pcs_rbc.sv"                -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/av_hssi_8g_tx_pcs_rbc.sv"                -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/av_hssi_common_pcs_pma_interface_rbc.sv" -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/av_hssi_common_pld_pcs_interface_rbc.sv" -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/av_hssi_pipe_gen1_2_rbc.sv"              -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/av_hssi_rx_pcs_pma_interface_rbc.sv"     -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/av_hssi_rx_pld_pcs_interface_rbc.sv"     -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/av_hssi_tx_pcs_pma_interface_rbc.sv"     -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/av_hssi_tx_pld_pcs_interface_rbc.sv"     -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/alt_reset_ctrl_lego.sv"                         -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/alt_reset_ctrl_tgx_cdrauto.sv"                  -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/alt_xcvr_resync.sv"                             -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/alt_reset_ctrl_lego.sv"                  -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/alt_reset_ctrl_tgx_cdrauto.sv"           -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/alt_xcvr_resync.sv"                      -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/alt_xcvr_csr_common_h.sv"                       -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/alt_xcvr_csr_common.sv"                         -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/alt_xcvr_csr_pcs8g_h.sv"                        -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/alt_xcvr_csr_pcs8g.sv"                          -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/alt_xcvr_csr_selector.sv"                       -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/alt_xcvr_mgmt2dec.sv"                           -work u_phy              
  vlog     "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/altera_wait_generate.v"                         -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/alt_xcvr_csr_common_h.sv"                -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/alt_xcvr_csr_common.sv"                  -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/alt_xcvr_csr_pcs8g_h.sv"                 -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/alt_xcvr_csr_pcs8g.sv"                   -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/alt_xcvr_csr_selector.sv"                -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/alt_xcvr_mgmt2dec.sv"                    -work u_phy              
  vlog     "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/altera_wait_generate.v"                  -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/altera_xcvr_native_av_functions_h.sv"           -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/altera_xcvr_native_av.sv"                       -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/altera_xcvr_data_adapter_av.sv"                 -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/altera_xcvr_native_av_functions_h.sv"    -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/altera_xcvr_native_av.sv"                -work u_phy              
  vlog -sv "$C5_ALTSDI2_QSYS_SIMDIR/altera_xcvr_native_cv/mentor/altera_xcvr_data_adapter_av.sv"          -work u_phy              
  vlog     "$C5_ALTSDI2_QSYS_SIMDIR/sdi_ii_phy_adapter/mentor/src_hdl/sdi_ii_phy_adapter.v"               -work u_phy_adapter      
  vlog     "$C5_ALTSDI2_QSYS_SIMDIR/sdi_ii/sdi_ii_0001.v"                                                 -work altsdi2_megaft     
  vlog     "$C5_ALTSDI2_QSYS_SIMDIR/altsdi2_megaft.v"         

#
# end of SDI2 core test
# -----------------------------------------------

#






cd ..
cd ..
pwd

file attribute modelsim.ini -readonly 0
set input [open modelsim.ini r]
set test1 [read $input]
regsub {(\[Library\])\n([A-Z,a-z,;,0-9,\n])} $test1 {\1

;by TELEVIEW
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
;max = $MODEL_TECH/../altera/vhdl/max
;max_ver = $MODEL_TECH/../altera/verilog/max_ver
;maxii = $MODEL_TECH/../altera/vhdl/maxii
;maxii_ver = $MODEL_TECH/../altera/verilog/maxii_ver
;flex10ke = $MODEL_TECH/../altera/vhdl/flex10ke
;flex10ke_ver = $MODEL_TECH/../altera/verilog/flex10ke_ver
;flex6000 = $MODEL_TECH/../altera/vhdl/flex6000
;flex6000_ver = $MODEL_TECH/../altera/verilog/flex6000_ver
;by TELEVIEW
;mercury = $MODEL_TECH/../altera/vhdl/mercury
;mercury_ver = $MODEL_TECH/../altera/verilog/mercury_ver
;hcstratix = $MODEL_TECH/../altera/vhdl/hcstratix
;hcstratix_ver = $MODEL_TECH/../altera/verilog/hcstratix_ver
;hardcopyii = $MODEL_TECH/../altera/vhdl/hardcopyii
;hardcopyii_ver = $MODEL_TECH/../altera/verilog/hardcopyii_ver
;altgxb = $MODEL_TECH/../altera/vhdl/altgxb
;altgxb_ver = $MODEL_TECH/../altera/verilog/altgxb_ver


;by TELEVIEW
altera_mf = $MODEL_TECH/../altera/vhdl/altera_mf
altera_mf_ver = $MODEL_TECH/../altera/verilog/altera_mf_ver
lpm = $MODEL_TECH/../altera/vhdl/lpm
lpm_ver = $MODEL_TECH/../altera/verilog/lpm_ver
sgate = $MODEL_TECH/../altera/vhdl/sgate
sgate_ver = $MODEL_TECH/../altera/verilog/sgate_ver
altera = $MODEL_TECH/../altera/vhdl/altera
altera_ver = $MODEL_TECH/../altera/verilog/altera_ver
altera_lnsim = $MODEL_TECH/../altera/vhdl/altera_lnsim
altera_lnsim_ver = $MODEL_TECH/../altera/verilog/altera_lnsim_ver
cycloneiv = $MODEL_TECH/../altera/vhdl/cycloneiv
cycloneiv_ver = $MODEL_TECH/../altera/verilog/cycloneiv_ver
cycloneive = $MODEL_TECH/../altera/vhdl/cycloneive
cycloneive_ver = $MODEL_TECH/../altera/verilog/cycloneive_ver
cyclonev = $MODEL_TECH/../altera/vhdl/cyclonev
cyclonev_ver = $MODEL_TECH/../altera/verilog/cyclonev_ver
cyclonev_hssi_ver = $MODEL_TECH/../altera/verilog/cyclonev_hssi_ver
cyclonev_pcie_hip_ver = $MODEL_TECH/../altera/verilog/cyclonev_pcie_hip_ver
sdI_c5_customphy = $MODEL_TECH/../altera/verilog/sdI_c5_customphy
c5_trx_reconfig = $MODEL_TECH/../altera/verilog/c5_trx_reconfig

tx_rst_coreclk_sync = $MODEL_TECH/../altera/verilog/tx_rst_coreclk_sync
u_tx_phy_mgmt = $MODEL_TECH/../altera/verilog/u_tx_phy_mgmt
u_tx_protocol = $MODEL_TECH/../altera/verilog/u_tx_protocol
u_tx_phy_rst_ctrl = $MODEL_TECH/../altera/verilog/u_tx_phy_rst_ctrl
u_phy = $MODEL_TECH/../altera/verilog/u_phy
u_phy_adapter = $MODEL_TECH/../altera/verilog/u_phy_adapter
altsdi2_megaft = $MODEL_TECH/../altera/verilog/altsdi2_megaft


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
