' 桌面上班搭子（烟花筒）静默启动器
' 从本 vbs 所在目录找 desktop_work_buddy.py；优先读 PYTHONW_EXE 环境变量，否则用 PATH 中的 pythonw.exe
' 启动失败会写入同目录 pet-start.log，避免开机自启静默退出无迹可查
Option Explicit
Dim fso, sh, dir, py, scriptPath, logFile, lf
Set fso = CreateObject("Scripting.FileSystemObject")
Set sh  = CreateObject("WScript.Shell")
dir = fso.GetParentFolderName(WScript.ScriptFullName)
scriptPath = fso.BuildPath(dir, "desktop_work_buddy.py")
logFile = fso.BuildPath(dir, "pet-start.log")

py = Trim(sh.ExpandEnvironmentStrings("%PYTHONW_EXE%"))
If py = "" Or py = "%PYTHONW_EXE%" Then py = "pythonw.exe"

On Error Resume Next
If Not fso.FileExists(scriptPath) Then
  Err.Raise 1, , "未找到 desktop_work_buddy.py"
Else
  sh.Run """" & py & """ """ & scriptPath & """", 0, False
End If
If Err.Number <> 0 Then
  Set lf = fso.OpenTextFile(logFile, 8, True)
  lf.WriteLine Now & " 启动失败(" & py & "): " & Err.Description
  lf.Close
End If
On Error GoTo 0
