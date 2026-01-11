@echo off

mkdir H:\__backup__\dabin
mkdir H:\__backup__\dabin\work
mkdir H:\__backup__\dabin\work2

REM
REM  Source back up to F Drive
REM

echo.
echo This is dabin work backup batch program to H:\__backup__ folder
echo. 

REM ---------------------
REM copy document 
echo copy document
robocopy E:\work\doc H:\__backup__\dabin\work\doc /MIR /LOG:H:\__backup__\dabin\dabin_backuplog.txt

REM ---------------------
REM copy c, python example source 

echo copy c source 
robocopy E:\work\c H:\__backup__\dabin\work\c^
 *.c *.cpp *.cs *.h *.dsp *.dsw *.sln *.bat *.txt *.m *.py^
 /MIR^
 /XD Debug ipch release^
 /LOG:H:\__backup__\dabin\dabin_backuplog.txt
 
REM ---------------------
REM copy c, python example source 
echo copy py source 
robocopy E:\work\py H:\__backup__\dabin\work\py^
 *.c *.cpp *.cs *.h *.dsp *.dsw *.sln *.bat *.txt *.m *.py^
 /MIR^
 /XD Debug ipch release^
 /LOG:H:\__backup__\dabin\dabin_backuplog.txt
 
REM -----------------------
REM copy Matlab source code
echo copy Matlab source code
robocopy Y:\matlab H:\__backup__\dabin\work\matlab *.m /MIR /LOG+:H:\__backup__\dabin\dabin_backuplog.txt

REM -----------------------
REM copy Modelsim source code
echo copy Modelsim source code

robocopy E:\work\sim H:\__backup__\dabin\work\sim^
 *.vhd *.v *.sv *.tdf *.do *.mif *.hex *.c *.h *.cpp *.tcl^
 /MIR^
 /XD work db greybox_tmp hc_output incremental_db output_files modelsim_lib Xilinx_sim_lib*^
 /XF *.wlf^
 /LOG+:H:\__backup__\dabin\dabin_backuplog.txt

REM -----------------------
REM copy FPGA source code
echo copy FPGA source code

robocopy E:\work\fpga H:\__backup__\dabin\work\fpga^
 *.vhd *.v *.sv *.vh *.tdf *.hex *.mif *.qpf *.qsf *.sdc *.qip *.tcl *.txt *.c *.h *.cpp^
 *.xpr *.xdc *.xci *.coe *.bd *.veo *.vho *.vhdl^
 /MIR^
 /XD __backup__ __TestVersion__ __temp_backup* *.cache *.hw *.runs *.sim Packages *.ip_user_files *.sdk doc misc sim simulation synth ipshared ui mref .Xil .git^
 /XF *.html *.pb *.dcp *.rst *.rpx *.rpt *.edn *.dmp *.jou *.wlf *.zip *.bak *.log *.rpt *netlist.* *_drp.*^
 /LOG+:H:\__backup__\dabin\dabin_backuplog.txt
 

REM -----------------------
REM copy FPGA2 source code
echo copy FPGA2 source code

robocopy E:\work\fpga2 H:\__backup__\dabin\work\fpga2^
 *.vhd *.v *.sv *.vh *.tdf *.hex *.mif *.qpf *.qsf *.sdc *.qip *.tcl *.txt *.c *.h *.cpp^
 *.xpr *.xdc *.xci *.coe *.bd *.veo *.vho *.vhdl^
 /MIR^
 /XD __backup__ __TestVersion__ __temp_backup* *.cache *.hw *.runs *.sim Packages *.ip_user_files *.sdk doc misc sim simulation synth ipshared ui mref .Xil .git^
 /XF *.html *.pb *.dcp *.rst *.rpx *.rpt *.edn *.dmp *.jou *.wlf *.zip *.bak *.log *.rpt *netlist.* *_drp.*^
 /LOG+:H:\__backup__\dabin\dabin_backuplog.txt


REM -----------------------
echo.
echo Backup H-Drive work2 to H:\__backup__ folder
echo. 

REM ---------------------
REM copy document 
echo copy work2 document
robocopy H:\work2\doc H:\__backup__\dabin\work2\doc /MIR /LOG:H:\__backup__\dabin\dabin_backuplog.txt

REM ---------------------
REM copy c, python example source 

echo copy work2 c source 
robocopy H:\work2\c H:\__backup__\dabin\work2\c^
 *.c *.cpp *.cs *.h *.dsp *.dsw *.sln *.bat *.txt *.m *.py^
 /MIR^
 /XD Debug ipch release^
 /LOG:H:\__backup__\dabin\dabin_backuplog.txt

REM ---------------------
REM copy python example source 

echo copy work2 python source 
robocopy H:\work2\py H:\__backup__\dabin\work2\py^
 *.txt *.py *.ipynb *.zip^
 /MIR^
 /XD bit __pycache__ .ipynb_checkpoints^
 /LOG:H:\__backup__\dabin\dabin_backuplog.txt

REM -----------------------
REM copy Modelsim source code
echo copy work2 Modelsim source code

robocopy H:\work2\sim H:\__backup__\dabin\work2\sim^
 *.vhd *.v *.sv *.tdf *.do *.mif *.hex *.c *.h *.cpp *.tcl *.xci *.coe^
 /MIR^
 /XD work db greybox_tmp hc_output incremental_db output_files modelsim_lib Xilinx_sim_lib*^
 /XF *.wlf^
 /LOG+:H:\__backup__\dabin\dabin_backuplog.txt


REM -----------------------
REM copy FPGA source code
echo copy work2 FPGA source code

robocopy H:\work2\fpga H:\__backup__\dabin\work2\fpga^
 *.vhd *.v *.sv *.vh *.tdf *.hex *.mif *.qpf *.qsf *.sdc *.qip *.tcl *.txt *.c *.h *.cpp^
 *.xpr *.xdc *.xci *.coe *.bd *.veo *.vho *.vhdl^
 /MIR^
 /XD __backup__ __TestVersion__ __temp_backup* *.cache *.hw *.runs *.sim Packages *.ip_user_files *.sdk doc misc sim simulation synth ipshared ui mref .Xil .git^
 /XF *.html *.pb *.dcp *.rst *.rpx *.rpt *.edn *.dmp *.jou *.wlf *.zip *.bak *.log *.rpt *netlist.* *_drp.*^
 /LOG+:H:\__backup__\dabin\dabin_backuplog.txt


echo completed !

