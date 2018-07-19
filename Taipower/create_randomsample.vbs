Dim LogFolder: LogFolder = "C:\Projects\netiq-taipower\Taipower\TPW_KS"

  Dim objFSO, objTextFile
   Set objFSO = CreateObject("Scripting.FileSystemObject")

   Dim exists: exists = objFSO.FolderExists(LogFolder)


Dim strSafeDate : strSafeDate = DatePart("yyyy",Date) & Right("0" & DatePart("m",Date), 2) & Right("0" & DatePart("d",Date), 2)
Dim strSafeTime : strSafeTime = Right("0" & Hour(Now), 2) & Right("0" & Minute(Now), 2) ''& Right("0" & Second(Now), 2)
Dim trafficlog : trafficlog = "traffic-log." & strSafeDate & strSafeTime & ".txt"
Dim strLogFileName : strLogFileName = LogFolder & "\" & trafficlog

'wscript.echo "Date",strSafeDate, "Time", strSafeTime
'wscript.echo "Folder", LogFolder,exists, "trafficlog", trafficlog

'wscript.echo "strLogFileName", strLogFileName
CreateLog(strLogFileName)

Sub CreateLog(strLogFileName)
  On Error Resume Next
  Dim objFSO, objTextFile
   Set objFSO = CreateObject("Scripting.FileSystemObject")
   Dim strFolder:  strFolder = objFSO.GetParentFolderName(strLogFileName)
   If Not (objFSO.FolderExists(strFolder))   then
      wscript.echo "Create Folder: ", strFolder
      objFSO.CreateFolder(strFolder)
   End if
   Set objTextFile = objFSO.CreateTextFile(strLogFileName, True)
   Dim max,min,bandwidth,total
   max=500
   min=1

   Randomize
   bandwidth = (max-min+1)*Rnd+min
   total = (max-bandwidth+1)*Rnd+bandwidth
   Dim traffic: traffic = bandwidth & " " & total
   objTextFile.WriteLine(traffic)
   objTextFile.Close
   If Err Then
  ''   WScript.Echo "Error createlog:" & strLogFileName & " - " & Err.Description
   Else
  ''   WScript.Echo "createlog write :" & traffic
   End If

   On Error GoTo 0

End Sub
