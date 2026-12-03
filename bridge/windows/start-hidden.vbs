Option Explicit
Dim shell, fso, appDir, command
Set shell = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
appDir = fso.GetParentFolderName(WScript.ScriptFullName)
command = Chr(34) & appDir & "\node.exe" & Chr(34) & " " & Chr(34) & appDir & "\bridge.mjs" & Chr(34)
shell.Run command, 0, False
