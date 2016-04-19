<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Action</Type>
  <Name>Action_PlayWavFile</Name>
  <Desc>Play a media Wav file as an action</Desc>
  <Version>
    <AppManID>6.0</AppManID>
    <KSVerID>1.1</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
  <OptionExplicit>0</OptionExplicit>
</KSID>

<ObjType fullpath="0" dropfolderlist="0" styleversion="3">
  <Type name="NT_MachineFolder"></Type>
</ObjType>

<Schedule>
  <Default type="runonce" runmode="sched"></Default>
  <Allowed>
    <RunOnce>1</RunOnce>
    <IntervalIter>1</IntervalIter>
    <Daily>1</Daily>
    <Weekly>1</Weekly>
    <Monthly>1</Monthly>
  </Allowed>
</Schedule>

<DataSrc></DataSrc>

<Parameter>
  <Desc>Enter the name of the wav file to play for each severity level. Either specify the full path to the file (no quotes), or if the file is in the Windows Media directory, just enter the name (without the .wav suffix).</Desc>
  <Param name="WavFileToPlay1">
    <Desc>WAV Sound, sev 1-10</Desc>
    <Delim>~</Delim>
    <Type>String</Type>
    <Size>1024</Size>
    <Value>Sev1</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="WavFileToPlay2">
    <Desc>WAV Sound, sev 11-20</Desc>
    <Delim>~</Delim>
    <Type>String</Type>
    <Size>1024</Size>
    <Value>Sev2</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="WavFileToPlay3">
    <Desc>WAV Sound, sev 21-30</Desc>
    <Delim>~</Delim>
    <Type>String</Type>
    <Size>1024</Size>
    <Value>Sev3</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="WavFileToPLay4">
    <Desc>WAV Sound, sev 31-40</Desc>
    <Delim>~</Delim>
    <Type>String</Type>
    <Size>1024</Size>
    <Value>Sev4</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
</Parameter>

<ActionDef></ActionDef>

<AdvanceConfig></AdvanceConfig>

<ScriptDef>
  <Script language="BasicScript">
<![CDATA[Declare Function sndPlaySound           _
        Lib "winmm.dll"                 _
        Alias "sndPlaySoundA"           _
       (Byval lpszSoundName As String,  _
        Byval uFlags As Long)           _
        As Long

Declare Function GetWindowsDirectory    _
        Lib "Kernel32"                  _
        Alias "GetWindowsDirectoryA"    _
       (Byval lpBuffer As String,       _
        Byval nSize As Long)            _
        As Long

Sub Main()
	Dim Buffer As String
	Dim SizeOfBuffer As Long
	Dim ReturnCode As Long
	Dim WindowsInstallDirectory As String
	Dim WavFileToPLay As string
	
	Select Case Severity
	Case 1 To 10
		WavFileToPLay = WavFileToPlay1
	Case 11 To 20
		WavFileToPLay = WavFileToPlay2
	Case 21 To 30
		WavFileToPLay = WavFileToPlay3
	Case 31 To 40
		WavFileToPLay = WavFileToPlay4
	End Select
	
	Buffer = String(255, 0)
	SizeOfBuffer = Len(Buffer)
	
	ReturnCode = GetWindowsDirectory(Buffer, SizeOfBuffer)
	WindowsInstallDirectory = Left(Buffer, ReturnCode)
	
	If FileExists(WavFileToPlay) Then
		ReturnCode = sndPlaySound(WavFileToPlay, 0)
		MSActions 40, "", "AKP_COMPLETE", "", "" 
	Else
	
		If FileExists(WindowsInstallDirectory & "\Media\" & WavFileToPlay) Then
			ReturnCode = sndPlaySound(WindowsInstallDirectory & "\Media\" & WavFileToPlay, 0)
			MSActions 40, "", "AKP_COMPLETE", "", "" 
		Else
		
			If FileExists(WindowsInstallDirectory & "\Media\" & WavFileToPlay & ".wav") then
				ReturnCode = sndPlaySound(WindowsInstallDirectory & "\Media\" & WavFileToPlay & ".wav", 0)
				MSActions 40, "", "AKP_COMPLETE", "", "" 
			Else
				MSActions 40, "Wav File " & WavFileToPlay & " Not found", "AKP_COMPLETE", "", "" 
			End If
			
		End if

	End If

End Sub





]]>
</Script>
</ScriptDef>

