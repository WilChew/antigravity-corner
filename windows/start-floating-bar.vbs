Set fso = CreateObject("Scripting.FileSystemObject")
dir = fso.GetParentFolderName(WScript.ScriptFullName)
Set sh = CreateObject("WScript.Shell")
psExe = sh.ExpandEnvironmentStrings("%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe")
sh.Run """" & psExe & """ -NoProfile -ExecutionPolicy Bypass -STA -File """ & dir & "\floating-bar.ps1""", 0, False
