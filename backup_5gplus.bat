@echo off

REM
REM 5G plus Source back up to D Drive
REM

echo.
echo This is 5G plus project source backup batch program to D drive
echo. 

REM ---------------------
REM copy c, python example source 

echo copy c source 
robocopy Y:\adq\C_examples\ADQAPI_simple_example E:\work\Backup_5Gplus\adq\C_examples\ADQAPI_simple_example^
 *.c *.cpp *.cs *.h *.dsp *.dsw *.sln *.bat *.txt *.m *.py^
 /MIR^
 /XD Debug ipch release^
 /LOG:E:\work\Backup_5Gplus\Backup_5Gplus_backuplog.txt
 
echo copy c source 
robocopy Y:\adq\Python_examples\ADQAPI_python E:\work\Backup_5Gplus\adq\Python_examples\ADQAPI_python^
 *.py *.m *.txt^
 /MIR^
 /XD Debug ipch release^
 /LOG+:E:\work\Backup_5Gplus\Backup_5Gplus_backuplog.txt
 
 echo copy c source 
robocopy Y:\adq\C_examples\gen3_streaming E:\work\Backup_5Gplus\adq\C_examples\gen3_streaming^
 *.py *.c *.bat *.txt *.h *.cs^
 /MIR^
 /XD bin^
 /LOG+:E:\work\Backup_5Gplus\Backup_5Gplus_backuplog.txt


REM -----------------------
REM copy 5GPLUS-SG FPGA source code
echo copy 5GPLUS-SG FPGA source code

robocopy Y:\fpga\5Gplus E:\work\Backup_5Gplus\fpga\5Gplus^
 *.vhd *.v *.sv *.tdf *.hex *.mif *.tcl *.txt *.c *.h *.cpp^
 *.xpr *.xdc *.xci *.veo *.vho *.vhdl^
 /MIR^
 /XD edif elf implementation^
 /XF *.wlf *.zip *.bak *.log *.rpt^
 /LOG+:E:\work\Backup_5Gplus\Backup_5Gplus_backuplog.txt


REM -----------------------
REM copy SDR14TX FPGA source code
echo copy Win7 NoteBook SDR14TX FPGA source code

robocopy Z:\5Gplus\SDR14TX_DevKit\FPGA\source E:\work\Backup_5Gplus\SDR14TX_DevKit\FPGA\source^
 *.vhd *.v *.sv *.tdf *.hex *.mif *.tcl *.txt *.c *.h *.cpp^
 *.xpr *.xdc *.xci *.veo *.vho *.vhdl^
 /MIR^
 /XD db greybox_tmp hc_output incremental_db output_files^
 /XF *.wlf *.zip *.bak *.log *.rpt^
 /LOG+:E:\work\Backup_5Gplus\Backup_5Gplus_backuplog.txt


echo completed !

