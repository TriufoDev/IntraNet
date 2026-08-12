@echo off
cd /d %~dp0
if exist buildcmd.txt del /f /q buildcmd.txt
"C:\Program Files (x86)\Borland\Delphi7\Bin\DCC32.EXE" -B -U"C:\Program Files (x86)\Borland\Delphi7\Lib\zeosdbo-7.2.10-stable\src;C:\Program Files (x86)\Borland\Delphi7\Lib\zeosdbo-7.2.10-stable\src\component;C:\Program Files (x86)\Borland\Delphi7\Lib\zeosdbo-7.2.10-stable\src\core;C:\Program Files (x86)\Borland\Delphi7\Lib\zeosdbo-7.2.10-stable\src\dbc;C:\Program Files (x86)\Borland\Delphi7\Lib\zeosdbo-7.2.10-stable\src\parsesql;C:\Program Files (x86)\Borland\Delphi7\Lib\zeosdbo-7.2.10-stable\src\plain" -R"C:\Program Files (x86)\Borland\Delphi7\Lib\zeosdbo-7.2.10-stable\packages\delphi7\build" "SemLimiteDistribuidora.dpr" > buildcmd.txt 2>&1
echo EXIT=%ERRORLEVEL%>>buildcmd.txt
type buildcmd.txt
