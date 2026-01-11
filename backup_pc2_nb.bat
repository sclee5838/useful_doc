@echo off

mkdir X:\sangcheol.lee\backup\pc2_nb

REM
REM 5GPLUS-SG pc / Notebook back up to Dabin NAS drive
REM

echo.
echo This is PC2, Notebook backup batch program to Dabin NAS drive
echo. 

REM ---------------------
REM copy c, python example source 

echo copy adq/app/c folder source 
robocopy Y:\adq X:\sangcheol.lee\backup\pc2_nb\adq^
 *.c *.cpp *.cs *.h *.dsp *.dsw *.sln *.bat *.txt *.m *.py^
 /MIR^
 /XD Debug ipch release^
 /LOG:X:\sangcheol.lee\backup\pc2_nb_backuplog.txt
  
 robocopy Y:\app X:\sangcheol.lee\backup\pc2_nb\app^
 *.c *.cpp *.cs *.h *.dsp *.dsw *.sln *.bat *.txt *.m *.py^
 /MIR^
 /XD Debug ipch release^
 /LOG:X:\sangcheol.lee\backup\pc2_nb_backuplog.txt
 
 robocopy Y:\c X:\sangcheol.lee\backup\pc2_nb\c^
 *.c *.cpp *.cs *.h *.dsp *.dsw *.sln *.bat *.txt *.m *.py^
 /MIR^
 /XD Debug ipch release^
 /LOG:X:\sangcheol.lee\backup\pc2_nb_backuplog.txt
  
 robocopy Y:\py X:\sangcheol.lee\backup\pc2_nb\py^
 *.c *.cpp *.cs *.h *.dsp *.dsw *.sln *.bat *.txt *.m *.py^
 /MIR^
 /XD Debug ipch release^
 /LOG:X:\sangcheol.lee\backup\pc2_nb_backuplog.txt

REM -----------------------
REM copy 5GPLUS-SG FPGA source code
echo copy 5GPLUS-SG FPGA

robocopy Y:\fpga X:\sangcheol.lee\backup\pc2_nb\fpga^
 *.vhd *.v *.sv *.vh *.tdf *.hex *.mif *.tcl *.txt *.c *.h *.cpp^
 *.xpr *.xdc *.xci *.veo *.vho *.vhdl^
 /MIR^
 /XD edif elf implementation^
 /XF *.wlf *.zip *.bak *.log *.rpt^
 /LOG+:X:\sangcheol.lee\backup\pc2_nb_backuplog.txt


REM -----------------------
REM copy SDR14TX FPGA source code
echo copy Win7 NoteBook SDR14TX FPGA

robocopy Z:\5Gplus\SDR14TX_DevKit X:\sangcheol.lee\backup\pc2_nb\SDR14TX_DevKit^
 *.vhd *.v *.sv *.vh *.tdf *.hex *.mif *.tcl *.txt *.c *.h *.cpp^
 *.xpr *.xdc *.xci *.veo *.vho *.vhdl^
 /MIR^
 /XD db greybox_tmp hc_output incremental_db output_files^
 /XF *.wlf *.zip *.bak *.log *.rpt^
 /LOG+:X:\sangcheol.lee\backup\pc2_nb_backuplog.txt


echo completed !

