
Const Delim = ","


'###############################################
'# NAME: DevicesFromFile
'#
'# DESCRIPTION:
'#
'# RETURN VALUE:
'###############################################
Sub DevicesFromFile(ByRef sList, ByRef sDiscType)
  NQExt.QTrace "DevicesFromFile"

  On Error Resume Next

  Dim oFS, oText, sLine

  bContinue = True

  Set oFS = CreateObject("Scripting.FileSystemObject")

  If (Err.Number <> 0) Then
      bContinue = False
      gRetVal = RET_ERROR
      gErrorMsg = "Error: CreateObject Scripting.FileSystemObject. ErrNo="& Err.Number & vbCrLf & Err.Description
  End If

  If (bContinue = True) Then
      
      bContinue = ofs.FileExists(DEVICE_LIST_FILE)
      
      If (Err.Number <> 0 Or bContinue = False) Then
          bContinue = False
          gRetVal = RET_ERROR
          gErrorMsg = "The file that you specified ( " & DEVICE_LIST_FILE & " ) does not exist or does not have proper access permissions."
      End If

  End If

  If (bContinue = True) Then

      Set oText = ofs.OpenTextFile(DEVICE_LIST_FILE, ForReading)
      If ((Err.Number <> 0) Or (oText Is Nothing)) Then
          bContinue = False
          gRetVal = RET_ERROR
          gErrorMsg = "Error: Could not open file (" & DEVICE_LIST_FILE & "). ErrNo=" & Err.Number & vbCrLf & Err.Description
      End If

  End If

  If (bContinue = True) Then

      While oText.AtEndOfStream = False
          sLine = oText.ReadLine
          If sLine <> "" Then
          
          AddDeviceToList sList, sDiscType, sLine, "file"
          End If
      Wend
      oText.Close
      Set oText = Nothing

  End If

  Set oFS = Nothing

End Sub 'DevicesFromFile

'##############################################
'# NAME: AddDeviceToList
'#
'# DESCRIPTION: 
'#
'# RETURN VALUE: none
'##############################################
Sub AddDeviceToList(ByRef sList, _
                  ByRef sDiscType, _
                  currentDevice, _
                  discType)
'    NQExt.QTrace "AddDeviceToList" & currentDevice    

  currentDevice = Trim(currentDevice)
  If currentDevice <> "" Then
      '# Add to the list                         
      If sList = "" Then
          sList = currentDevice
          sDiscType = discType
      Else
          sList = sList & Delim & currentDevice
          sDiscType = sDiscType & Delim & discType
      End If   
  End If   
End Sub


If (PRM_MsgPhoneFile <> "") Then
					If (FileExist(PRM_MsgPhoneFile)) Then
						'Read file 
						Dim fsr, fr, cbuf, Rstring
						Set fsr = CreateObject("Scripting.FileSystemObject")	'Source File
						Set fr = fsr.OpenTextFile(PRM_MsgPhoneFile, 1, True)	'ForReading = 1
						
						cbuf = ""
						Do While fr.AtEndOfStream <> True
								Rstring = fr.ReadLine
								If cbuf <> "" Then
									cbuf = cbuf + "," + Rstring
								Else
									cbuf = Rstring
								End If
						Loop
						fr.Close
						Set fsr = Nothing
						
						' remove the tailing commas if any
						While (right(cbuf,1) = ",")
							cbuf = Mid(cbuf, 1, Len(cbuf)-1)
						Wend
						
						If CPRM_MsgPhone = "" Then
							CPRM_MsgPhone = cbuf
						Else
							CPRM_MsgPhone = CPRM_MsgPhone + "," + cbuf
						End If					
					Else
						DoEvent "y", "Ignore invalid phone list filename " & PRM_MsgPhoneFile, "", PRM_SeverityFail, "AKP_COMPLETE", ""
						Exit Sub				
					End If
				End If
				
				'Neo: get number of phone.
				tmSrvs = Split(CPRM_MsgPhone,",")
				
				