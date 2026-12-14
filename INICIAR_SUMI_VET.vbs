Option Explicit
Dim fso, shell, root, runtime, fileId, installId, webOk, portBusy, i, req, serverCmd, content
Set fso = CreateObject("Scripting.FileSystemObject")
Set shell = CreateObject("WScript.Shell")
root = fso.GetParentFolderName(WScript.ScriptFullName)
runtime = root & "\runtime\node.exe"
fileId = root & "\instalacion.id"
If Not fso.FileExists(runtime) Or Not fso.FileExists(fileId) Then
  MsgBox "Faltan archivos de Sumi Vet. Extrae todo el ZIP en una carpeta.", 16, "Sumi Vet"
  WScript.Quit 1
End If
installId = Trim(fso.OpenTextFile(fileId, 1).ReadAll)
If Len(installId) < 12 Then
  MsgBox "Identificador de instalacion invalido.", 16, "Sumi Vet"
  WScript.Quit 1
End If

Function RevisarPuerto()
  On Error Resume Next
  Dim r
  Set r = CreateObject("MSXML2.ServerXMLHTTP.6.0")
  r.setTimeouts 1000, 1000, 1000, 1000
  r.Open "GET", "http://127.0.0.1:3100/api/health", False
  r.Send
  If Err.Number <> 0 Then
    Err.Clear
    RevisarPuerto = 0
  ElseIf r.Status = 200 And InStr(1, r.responseText, installId, vbTextCompare) > 0 Then
    RevisarPuerto = 1
  Else
    RevisarPuerto = -1
  End If
  Set r = Nothing
  On Error GoTo 0
End Function

webOk = RevisarPuerto()
If webOk = -1 Then
  MsgBox "El puerto 3100 esta ocupado por otro sistema. Cierra primero esa otra instalacion de Sumi Vet.", 48, "Sumi Vet"
  WScript.Quit 1
End If
If webOk = 0 Then
  If Not fso.FolderExists(root & "\logs") Then fso.CreateFolder(root & "\logs")
  serverCmd = Chr(34) & root & "\SERVIDOR_OCULTO.cmd" & Chr(34)
  shell.Run serverCmd, 0, False
  For i = 1 To 40
    WScript.Sleep 350
    webOk = RevisarPuerto()
    If webOk = 1 Or webOk = -1 Then Exit For
  Next
End If
If webOk = 1 Then
  CreateObject("Shell.Application").ShellExecute "http://127.0.0.1:3100/", "", "", "open", 1
Else
  MsgBox "No se pudo iniciar el servidor local. Revisa logs\servidor.log. No se borro ningun registro.", 16, "Sumi Vet"
End If
