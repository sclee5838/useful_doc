@echo off

REM
REM My source back up to F Drive
REM

echo.
echo This is sclee source backup batch program for F Drive
echo. 

REM ---------------------
REM copy document 
echo copy document
robocopy "D:\work3\doc\teleview\FPGA_document" F:\d_work3_back_up\doc\fpga_doc /MIR /LOG:D:\work3_fdrive_backuplog.txt


REM ---------------------
REM copy c source 

echo copy c source 
robocopy D:\work3\c\ F:\d_work3_back_up\c^
 *.c *.cpp *.h *.dsp *.dsw *.sln *.bat *.txt^
 /MIR^
 /XD Debug ipch release^
 /LOG+:D:\work3_fdrive_backuplog.txt


REM -----------------------
REM copy Matlab source code
echo copy Matlab source code
robocopy D:\work3\Matlab\ F:\d_work3_back_up\matlab *.m /MIR /LOG+:D:\work3_fdrive_backuplog.txt

REM -----------------------
REM copy Modelsim source code
echo copy Modelsim source code

robocopy D:\work3\Modelsim F:\d_work3_back_up\modelsim^
 *.vhd *.v *.sv *.tdf *.do *.mif *.hex *.c *.h *.cpp^
 /MIR^
 /XD work db greybox_tmp hc_output incremental_db output_files^
 /XF *.wlf^
 /LOG+:D:\work3_fdrive_backuplog.txt

REM !!! uncomment this only that is needed !!! 
REM -----------------------
REM copy old FPGA source code
echo copy old FPGA source code
robocopy "D:\work2\FPGA\old_projects"  F:\d_work3_back_up\fpga_old_projects^
 *.vhd *.v *.sv *.tdf *.hex *.mif *.qpf *.qsf *.sdc *.qip *.tcl *.txt *.c *.h *.cpp *.pdf *.doc *.docx *.m^
 *.xpr *.xdc *.xci *.veo *.vho *.vhdl^
 /MIR^
 /XD work db greybox_tmp hc_output incremental_db output_files^
 /XF *.wlf *.zip *.bak *.log^
 /LOG+:D:\work3_fdrive_backuplog.txt
 
 
REM -----------------------
REM copy FPGA source code
echo copy FPGA source code

robocopy D:\work3\FPGA\ F:\d_work3_back_up\fpga^
 *.vhd *.v *.sv *.tdf *.hex *.mif *.qpf *.qsf *.sdc *.qip *.tcl *.txt *.c *.h *.cpp^
 *.xpr *.xdc *.xci *.veo *.vho *.vhdl^
 /MIR^
 /XD db greybox_tmp hc_output incremental_db output_files^
 /XF *.wlf *.zip *.bak *.log *.rpt^
 /LOG+:D:\work3_fdrive_backuplog.txt


echo completed !

