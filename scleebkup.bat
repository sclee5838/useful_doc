@echo off

REM
REM My source back up to the Google Drive
REM

echo.
echo This is sclee source backup batch program
echo step1. copy FPGA source files
echo. 

REM ---------------------
REM copy document 
echo copy document
robocopy "D:\gdrive\teleview\FPGA document" D:\gdrive\sclee1.teleview\teleview\doc\fpga_doc /MIR /LOG:D:\backuplog.txt


REM ---------------------
REM copy c source 

echo copy c source : dvbs2 modulator simulator
robocopy D:\work3\c\ D:\gdrive\sclee1.teleview\teleview\c^
 *.c *.cpp *.h *.dsp *.dsw *.sln *.bat *.txt^
 /MIR^
 /XD Debug ipch release^
 /LOG+:D:\backuplog.txt

REM -----------------------
REM copy NET3380 windows driver soure code

echo copy NET3380 driver source code
robocopy C:\NetChip D:\gdrive\sclee1.teleview\teleview\NetChip /MIR /LOG+:D:\backuplog.txt


REM -----------------------
REM copy Matlab source code
echo copy Matlab source code
robocopy D:\work3\Matlab\ D:\gdrive\sclee1.teleview\teleview\matlab *.m /MIR /LOG+:D:\backuplog.txt

REM -----------------------
REM copy Modelsim source code
echo copy Modelsim source code

robocopy D:\work3\Modelsim D:\gdrive\sclee1.teleview\teleview\modelsim^
 *.vhd *.v *.tdf *.do *.mif *.hex *.c *.h *.cpp^
 /MIR^
 /XD work db greybox_tmp hc_output incremental_db output_files^
 /XF *.wlf^
 /LOG+:D:\backuplog.txt

REM !!! uncomment this only that is needed !!! 
REM -----------------------
REM copy old FPGA source code
REM echo copy old FPGA source code
REM robocopy "D:\work2\FPGA\old prjojects"  D:\gdrive\sclee1.teleview\teleview\fpga_old_projects^
REM *.vhd *.v *.tdf *.hex *.mif *.qpf *.qsf *.sdc *.qip *.tcl *.txt *.c *.h *.cpp *.pdf *.doc *.docx *.m^
REM  /MIR^
REM  /XD work db greybox_tmp hc_output incremental_db output_files^
REM  /XF *.wlf *.zip *.bak *.log^
REM  /LOG+:D:\backuplog.txt
 
 
REM -----------------------
REM copy FPGA source code
echo copy FPGA source code

robocopy D:\work3\FPGA\ D:\gdrive\sclee1.teleview\teleview\fpga^
 *.vhd *.v *.tdf *.hex *.mif *.qpf *.qsf *.sdc *.qip *.tcl *.txt *.c *.h *.cpp^
 /MIR^
 /XD db greybox_tmp hc_output incremental_db output_files^
 /XF *.wlf *.zip *.bak *.log *.rpt^
 /LOG+:D:\backuplog.txt
 

echo completed 

