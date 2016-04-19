<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Action</Type>
  <Name>Action_SMTPMailRpt</Name>
  <Desc>建立Threshold報表.(Version 1.2 by FS)</Desc>
  <Version>
    <AppManID>6.0</AppManID>
    <KSVerID>1.2</KSVerID>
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
  <Desc>建立Threshold報表,將報表轉換成Threshold報表,至多可建立三組Threshold,最高"紅"線,次要"紫"線及第三組"藍"線,標準為"綠"線.(Version 1.0 by FS)</Desc>
  <Param name="cDefPage">
    <Desc>是否轉換報表主頁?(y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>ynYN</Range>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_COMBOBOX("y","n")</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="iTH_FDR">
    <Desc>門檻值設定</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="vTH1">
    <Desc>主要Threshold數值?</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>10000</Max>
    <Value>70</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>iTH_FDR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="iTH_subFDR">
    <Desc>次要門檻值設定</Desc>
    <ReqInput>0</ReqInput>
    <Parent>iTH_FDR</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Enable_vTH2">
    <Desc>建立次要Threshold?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>ynYN</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_COMBOBOX("y","n")</I_Type>
    <Parent>iTH_subFDR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="vTH2">
    <Desc>次要Threshold數值?</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>10000</Max>
    <Value>35</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>iTH_subFDR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Enable_vTH3">
    <Desc>建立第三組Threshold?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>ynYN</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_COMBOBOX("y","n")</I_Type>
    <Parent>iTH_subFDR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="vTH3">
    <Desc>第三組Threshold數值?</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>10000</Max>
    <Value>15</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>iTH_subFDR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
</Parameter>

<ActionDef></ActionDef>

<AdvanceConfig></AdvanceConfig>

<ScriptDef>
  <Script language="VBScript">
<![CDATA['### Copyright (c) 1995 - 2006 Foreshow Corp. All rights reserved.
'###
'### Filename:  Action_MakeRptTH.qml
'### Branch:    6.0
'### Vision:    1.0
'### Designer:  Neo.Hung
'### Action_MakeRptTH Note - Create Threshold in Report Page.
'###
Const ForWriting = 2
Const ForAppending = 8
Const ForReading = 1
Const TristateFalse = 0
Const HypeLightRed = "><span style='FONT-FAMILY: WebDings;COLOR: #ff0000;'>5</span><font color='#FF0000'>"	'Red Line
Const HypeLightEnd = "</font></td>"
Const HypeLightGre = "x:num><font color='#008000'>"		'Green Line - Base Line
Const HypeLightPur = "x:num><font color='#FF00FF'>"		'Purple Line - Second Line
Const HypeLightBlu = "x:num><font color='#0000FF'>"		'Blue Line - Third Line

Const HypeLightDefGre = "scope=row x:num><font color='#008000'>"		'Green Line - Base Line
Const HypeLightDefPur = "scope=row x:num><font color='#FF00FF'>"		'Purple Line - Second Line
Const HypeLightDefBlu = "scope=row x:num><font color='#0000FF'>"		'Blue Line - Third Line

Const VerifyStr = "<td  class=TableBodyEven  x:num>"	'Sub file verify string
Const VerifyDefStr = "<td  class=TableBodyEven  x:num scope=row >"	'default page verify string

Const MIN_MC_VERSION = "4.5"
Dim newAgentMsg

Function PreProcessForXML (AgtMsg)
Dim newMsg
Dim myversion
Dim retCode
	'Get MC version
	myversion = ""
	NQEXT.MCVersion "netiqmc.exe", myversion
	if (myversion >= MIN_MC_VERSION) Then
	    retCode = NQEXT.EventXMLToPlainText(AgtMsg, newMsg)
	    Select Case retCode
		Case 0
			PreProcessForXML = newMsg

		Case -1 'Malformed XML Doc
 			NQEXT.MSActions 2, "EventXMLToPlainText Failed.", "AKP_COMPLETE", "", "The XML is a malformed XML document"
			PreProcessForXML = AgtMsg

		Case -2 'Not event XML Doc
			PreProcessForXML = AgtMsg

		Case -3 ' Miscellaneous
 			NQEXT.MSActions 2, "EventXMLToPlainText Failed.", "AKP_COMPLETE", "", "XML Translation failed with unknown reason"
			PreProcessForXML = AgtMsg
		Case Else
			PreProcessForXML = AgtMsg

	    End Select
	Else
	    PreProcessForXML = AgtMsg
	End If

End Function

'Process Main Page
Sub mkMainPage (Byval RptFile)
	Dim sEnd 
	Dim sFile,tFile,tmpFile 
    Dim ckF,cpFile,fsw,fsr						
    Dim fw,fr
    Dim Rstring, Rverify, DstringHead, RverifyR, Rvalue 	
    Dim ErrMsg
    Dim ckValue

	sFile = RptFile
    
	Set ckF = CreateObject("Scripting.FileSystemObject")
    If Err.Number <> 0 Then
 	    Exit Sub
    End If
 	     
	If ckF.FileExists(sFile) = True Then
		Set cpFile = CreateObject("Scripting.FileSystemObject")		
		tFile = sFile
		tmpFile = sFile & "tt" '"./tmp" & Getdatetime() & ".htm"
		cpFile.CopyFile sFile,tmpFile
    	Set cpFile = Nothing	 	

		Set fsw=CreateObject("Scripting.FileSystemObject")			
		Set fw = fsw.OpenTextFile(tFile, ForWriting, True)

		Set fsr = CreateObject("Scripting.FileSystemObject")		
		Set fr = fsr.OpenTextFile(tmpFile, ForReading, True)


		Do While fr.AtEndOfStream <> True
			Rstring = fr.ReadLine																																	
			Rverify = Mid(Rstring, 1,InStr(Rstring, ">"))			
		
			If Rverify = VerifyStr Then				'check verify string 1
				DstringHead = Mid(Rstring, 1,InStr(Rstring, "n") + 1)		
				RverifyR = Mid(Rstring, InStr(Rstring, ">") + 1, Len(Rstring) - InStr(Rstring, ">"))
				Rvalue = Mid(RverifyR, 1, InStr(RverifyR, "<")-1)				
				If Rvalue <> "" Then
					ckValue = clng(Rvalue)
    	        	If  ckValue >= vTH1 Then
        	        	Rstring = DstringHead + HypeLightRed + Rvalue + HypeLightEnd
            		Else
            			If (Enable_vTH2 = "y") And (ckValue >= vTH2) Then 
                			Rstring = DstringHead + HypeLightPur + Rvalue + HypeLightEnd
                		Elseif (Enable_vTH3 = "y") And (ckValue >= vTH3) Then 
               				Rstring = DstringHead + HypeLightBlu + Rvalue + HypeLightEnd
	               		Else
                			Rstring = DstringHead + HypeLightGre + Rvalue + HypeLightEnd
                		End If
                	End If	
	            End If
	        Elseif Rverify = VerifyDefStr Then			'check verify string 2
				DstringHead = Mid(Rstring, 1,InStr(Rstring, "n") + 1)		'<TD class=TableBodyEven
				RverifyR = Mid(Rstring, InStr(Rstring, ">") + 1, Len(Rstring) - InStr(Rstring, ">"))	'34.71</TD>
				Rvalue = Mid(RverifyR, 1, InStr(RverifyR, "<")-1)	'34.71				
				If Rvalue <> "" Then
					ckValue = clng(Rvalue)
    	        	If  ckValue >= vTH1 Then
        	        	Rstring = DstringHead + HypeLightRed + Rvalue + HypeLightEnd
            		Else
            			If (Enable_vTH2 = "y") And (ckValue >= vTH2) Then 
                			Rstring = DstringHead + HypeLightDefPur + Rvalue + HypeLightEnd
                		Elseif (Enable_vTH3 = "y") And (ckValue >= vTH3) Then 
               				Rstring = DstringHead + HypeLightDefBlu + Rvalue + HypeLightEnd
	               		Else
                			Rstring = DstringHead + HypeLightDefGre + Rvalue + HypeLightEnd
                		End If
                	End If	
	            End If	        		        
			End If
			fw.WriteLine Rstring								
		Loop
		fw.close
		Set fsw = Nothing
		
		fr.close
		On Error Resume Next 	
		fsr.DeleteFile(tmpFile)
		
		End If
		
		Set ckF = Nothing

End Sub

'Process Sub Page
Sub mkSubPage (Byval RptFile)		'RptFile Ex: C:\Program Files\NetIQ\AppManager\Web\Report\THreport1\default.htm 
	Dim sEnd 
	Dim itemNum 
	Dim sFile,tFile,tmpFile 
    Dim ckF,cpFile,fsw,fsr							'File Object
    Dim fw,fr
    Dim Rstring, Rverify, DstringHead, RverifyR, Rvalue 	
    Dim ErrMsg
    Dim ckValue
	sEnd = ".htm"
	itemNum = 1
	
	'Process Report File
	sFile = RptFile + cstr(itemNum) + sEnd
    
	Set ckF = CreateObject("Scripting.FileSystemObject")
    If Err.Number <> 0 Then
 	    Exit Sub
    End If
 	     
	Do While ckF.FileExists(sFile) = True
		Set cpFile = CreateObject("Scripting.FileSystemObject")		'create tmp file
		tFile = sFile
		tmpFile = sFile & "tt" '"./tmp" & Getdatetime() & ".htm"
		cpFile.CopyFile sFile,tmpFile
    	Set cpFile = Nothing	
  	
 		'Write file ready
		Set fsw=CreateObject("Scripting.FileSystemObject")			'Write File Ready
		Set fw = fsw.OpenTextFile(tFile, ForWriting, True)
		'Read file ready
		Set fsr = CreateObject("Scripting.FileSystemObject")		'Source File Ready
		Set fr = fsr.OpenTextFile(tmpFile, ForReading, True)

		'NQEXT.MSActions 7, "Rstring - ", "AKP_NULL", "",Rstring   		    
    	'Check file content
		Do While fr.AtEndOfStream <> True
			Rstring = fr.ReadLine									'example : <td  class=TableBodyEven  x:num>43.55</td>																								
			Rverify = Mid(Rstring, 1,InStr(Rstring, ">"))			'verify string : <td  class=TableBodyEven  x:num>
		
			If Rverify = VerifyStr Then
				DstringHead = Mid(Rstring, 1,InStr(Rstring, "n") + 1)		'string head : <td  class=TableBodyEven
				RverifyR = Mid(Rstring, InStr(Rstring, ">") + 1, Len(Rstring) - InStr(Rstring, ">"))	'convert value : 43.55</td>
				Rvalue = Mid(RverifyR, 1, InStr(RverifyR, "<")-1)				'convert value : 43.55
				If Rvalue <> "" Then
					ckValue = clng(Rvalue)
    	        	If  ckValue >= vTH1 Then
        	        	Rstring = DstringHead + HypeLightRed + Rvalue + HypeLightEnd
            		Else
            			If (Enable_vTH2 = "y") And (ckValue >= vTH2) Then 
                			Rstring = DstringHead + HypeLightPur + Rvalue + HypeLightEnd
                		Elseif (Enable_vTH3 = "y") And (ckValue >= vTH3) Then 
               				Rstring = DstringHead + HypeLightBlu + Rvalue + HypeLightEnd
	               		Else
                			Rstring = DstringHead + HypeLightGre + Rvalue + HypeLightEnd
                		End If
                	End If	
	            End If
			End If
			fw.WriteLine Rstring								
		Loop
		fw.close
		Set fsw = Nothing
		
		'delete tmp file
		fr.close	
		On Error Resume Next 
		fsr.DeleteFile(tmpFile)
		itemNum = Cint(itemNum) + 1
		sFile = RptFile + Cstr(itemNum) + sEnd	
		Loop	
		
		Set ckF = Nothing

End Sub

Function Getdatetime()
	Dim slash, nospace, cspace, am, pm, dual 
	Dim gdate, gtime 
	slash = "/"
	nospace = ""
	cspace = " "
	am = "上午"
	pm = "下午"
	dual = ":"
	
	gdate = trim(Replace(CStr(Date),slash,nospace))	'Format Date 
	gtime = Left(CStr(Time),Len(CStr(Time))-2)		'Format Time step 1
	gtime = Replace(gtime,am,"")			'Format Time step 2
	gtime = Replace(gtime,pm,"")			'Format Time step 3
	gtime = Replace(gtime,dual,nospace)			'Format Time step 4
	gtime = Replace(gtime,cspace,nospace)		'Format Time step 5
	Getdatetime = gdate + gtime
End Function

Sub ParseAgentMsg(ByRef RptFile, ByRef httpPath)
    Dim AgtMsg
    If (InStr(newAgentMsg, "<") <> 0) Then
        RptFile  = Mid(newAgentMsg, InStr(newAgentMsg, "<") + 1, InStr(newAgentMsg, ">") - InStr(newAgentMsg, "<") - 1)
    'Ex: C:\Program Files\NetIQ\AppManager\Web\Report\THreport1\default.htm
    End If
    	AgtMsg = Mid(newAgentMsg, InStr(newAgentMsg, ">") + 1)
    'Ex: <http://fsnq-ne1/AMReports/Report/THreport1/default.htm>    
    If (InStr(newAgentMsg, "<") <> 0 ) Then
        httpPath  = Mid(AgtMsg , InStr(AgtMsg , "<") + 1, InStr(AgtMsg , ">") - InStr(AgtMsg , "<") - 1)
    'Ex: http://fsnq-ne1/AMReports/Report/THreport1/default.htm        
    End If
End Sub

Sub Main()
    Dim RptFile
    Dim httpPath
    Dim ErrMsg
	
	'Only run on agent site check 
    If (NQEXT.IsMCAction() = False) Then
       ErrMsg = "Create Report Threshold Action Only Supports Agent Side(MC) Execution."
       NQEXT.MSActions 7, "Run Create Threshold Action Failed.", "AKP_NULL", "", ErrMsg
       Exit Sub
    End If
    
    'Check Threshold value follow the rule
    If Enable_vTH2 = "y" Then		'check second threshold was enabled
    	If vTH1 <= vTH2 Then		'check TH value follow the rule
       		ErrMsg = "Your second threshold value must more than master threshold value."
       		NQEXT.MSActions 7, "Run Create Threshold Action Failed - Threshold configuration error.", "AKP_NULL", "", ErrMsg
       		Exit Sub
       	End If
    End If
    If (Enable_vTH2 = "y") And (Enable_vTH3 = "y") Then	'check second and third threshold was enabled
    	If (vTH1 <= vTH2) Or (vTH2 <= vTH3) Or (vTH1 <= vTH3) Then		'check TH value follow the rule
       		ErrMsg = "You must configure threshold value follow the rule - threshold1 > threshold2 > threshold3."
       		NQEXT.MSActions 7, "Run Create Threshold Action Failed - Threshold configuration error.", "AKP_NULL", "", ErrMsg
       		Exit Sub
       	End If
    End If
    If (Enable_vTH2 = "n") And (Enable_vTH3 = "y") Then	'check enable threshold configure was currect
    	ErrMsg = "You must configure second threshold value then config third."
    	NQEXT.MSActions 7, "Run Create Threshold Action Failed - Threshold configuration error.", "AKP_NULL", "", ErrMsg
    	Exit Sub
    End If       	  	  	
  
    newAgentMsg = PreProcessForXML (AgentMsg)	
    
    'Parse the output file name and the http path base path
    If ((InStr(newAgentMsg, "<") <> 0) And (InStr(newAgentMsg, ">") <> 0)) Then
       ParseAgentMsg RptFile, httpPath		'Neo Note : Process File Path
    Else
       If (InStr(UCase(newAgentMsg), UCase("no data.")) <> 0) Then
          ErrMsg = "The report has no data for Create Threshold action."
       Else
          ErrMsg = "Create threshold action only supports reports from version 4.3 or 5.0. Please upgrade your reports to the report pack or 5.0."
       End If
       NQEXT.MSActions 7, ErrMsg, "AKP_NULL", "", ErrMsg
       Exit Sub
    End If

    'If the URLMapping is not set, the http path cannot be found, then exit the action.
    If (InStr(UCase(newAgentMsg), UCase(HTTP)) = 0) And (InStr(UCase(newAgentMsg), UCase(HTTPS)) = 0) Then
       ErrMsg = "Please use SetReportPaths template to set the URLMapping."
       NQEXT.MSActions 7, "URLMapping not set.", "AKP_NULL", "", ErrMsg
       Exit Sub
    End If

    'Neo Note Process Report Threshold
    
	If cDefPage = "y" Then
		mkMainPage RptFile		'Process main page threshold
 	End If
		
		mkSubPage RptFile			'Process all sub page threshold
 		
    If Err.Number <> 0 Then		
	    ErrMsg = "Some error to run make threshold report action."
	    NQEXT.MSActions 7, "Error to run action KS.", "AKP_NULL", "", ErrMsg    
 	   Exit Sub
    End If
    
'    ErrMsg = "Create Report Threshold Action : " & RptFile
'    NQEXT.MSActions 7, "Output Result.", "AKP_NULL", "", ErrMsg
    
    NQEXT.MSActions 2, "", "AKP_COMPLETE", "", ""
End Sub
]]>
</Script>
</ScriptDef>

