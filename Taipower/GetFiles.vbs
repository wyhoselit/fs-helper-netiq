'Dim oLstPng : Set oLstPng = Nothing
Dim Folder : Folder = "TPW_KS"

Dim oFile
Dim lstFile : Set lstFile = Nothing

Dim goFS    : Set goFS    = CreateObject("Scripting.FileSystemObject")
For Each oFile In goFS.GetFolder(Folder).Files
    On Error Resume Next
      'WScript.echo "FileName" & oFile.Name
      WScript.Echo "found: ", oFile.Name, oFile.DateLastModified

    If Instr(oFile.Name , "traffic-log.") > 0 Then

      If lstFile Is Nothing Then
        Set lstFile = oFile ' the first could be the last
      Else

        If lstFile.DateLastModified < oFile.DateLastModified Then

          name = lstFile.name
          ' Delete old File
            'goFS.DeleteFile(lstFile.Path)
          lstFile.Delete True
          If Err Then
            WScript.Echo "Error deleting:" & Name & " - " & Err.Description
          Else
            WScript.Echo "Deleted:" & Name
          End If 'If Err Then'


          Set lstFile = oFile

        End If 'If lstFile.DateLastModified < oFile.DateLastModified Then'
      End If 'If lstFile Is Nothing Then'
    End If 'If Instr(oFile.Name , "traffic-log.") > 0 Then'

    On Error GoTo 0


    'If "png" = LCase(goFS.GetExtensionName(oFile.Name)) Then
    ''   If oLstPng Is Nothing Then
    ''      Set oLstPng = oFile ' the first could be the last
    ''   Else
    ''      If oLstPng.DateLastModified < oFile.DateLastModified Then
    ''         Set oLstPng = oFile
    ''      End If
    ''   End If
  ''  End If
Next

Dim updateAt : updateAt = DateDiff("n",lstFile.DateLastModified,Now)
WScript.Echo "Last File ", lstFile.Name, lstFile.DateLastModified, Now, updateAt
Wscript.Echo lstFile.Path

Dim isCollected: isCollected = inStr(lstFile.Path, ".collected")
WScript.echo "isCollected", isCollected
If isCollected > 1 then
  wscript.echo "Data Collected "
Else
  'wscript.quit
  Dim objFileToRead : Set objFileToRead = goFS.OpenTextFile(lstFile.Path,1)

  Dim strLine, total, bandwidth

  do while not objFileToRead.AtEndOfStream
       strLine = objFileToRead.ReadLine()
       wscript.echo "strLine: ", strLine
       Dim thisVal : thisVal =  Split(strLine, " ")

       wscript.echo "thisVal: ", Ubound(thisVal)
       If(Ubound(thisVal) = 1) then
        bandwith = CDbl(thisVal(0))
        total = CDbl(thisVal(1))
       End If
       'Do something with the line
  loop
  objFileToRead.Close
  Set objFileToRead = Nothing


  wscript.echo "bandwith: ", bandwith
  wscript.echo "total: ", total
  wscript.echo "usage: ", bandwith /  total *100
  goFS.MoveFile lstFile.Path , lstFile.Path&".collected"

End if


set goFs = Nothing

'If oLstPng Is Nothing Then
''   WScript.Echo "no .png found"
'Else
''   WScript.Echo "found", oLstPng.Name, oLstPng.DateLastModified
'End If
