dir /B /S *.c *.cpp *.h *.m > cscope.files

cscope -b -R
