<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Action</Type>
  <Name>PIC-Action_EventTest</Name>
  <Desc>Writes AppManager event information to a specified file.</Desc>
  <Version>
    <AppManID>8.1.139.0</AppManID>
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
  <Type name="NT_WindowsOS"></Type>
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
  <Desc>Writes AppManager event information to a file in a specified location. You can create a file from a set of standard information, or you can create your own custom file. By default, the file includes the agent computer name and the event severity level.</Desc>
  <Param name="FDR_EventNotification">
    <Desc>Event Notification</Desc>
    <ReqInput>0</ReqInput>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SeverityWarning">
    <Desc>Event severity -- Action warning</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>35</Value>
    <Unit>Severity</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_EventNotification</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SeverityFail">
    <Desc>Event severity -- Action failure</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_EventNotification</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_SeverityConfiguration">
    <Desc>Severity Configuration</Desc>
    <ReqInput>0</ReqInput>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SeverityMinimum">
    <Desc>Minimum event severity for Action</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>1</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_SeverityConfiguration</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SeverityMaximum">
    <Desc>Maximum event severity for Action</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>40</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_SeverityConfiguration</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_Action">
    <Desc>Action</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_DumpFileName">
    <Desc>Full path to file</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1000</Size>
    <Value>c:\temp\NetiQACT_Dump.txt</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_FILE_SELECT()</I_Type>
    <Parent>FDR_Action</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>DumpFileName</OldParameter>
  </Param>
  <Param name="PRM_AppendFile">
    <Desc>Append event information?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_Action</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>DO_APPEND</OldParameter>
  </Param>
  <Param name="PRM_LineReturnsAppended">
    <Desc>Number of carriage returns between messages</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>20</Max>
    <Value>2</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>PRM_AppendFile</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_CreateFolder">
    <Desc>Create folder if it does not exist?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_Action</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_MessageFormat">
    <Desc>Message format</Desc>
    <Type>String</Type>
    <Size>20</Size>
    <Value>Standard</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_COMBOBOX("Standard","Custom")</I_Type>
    <Parent>FDR_Action</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_StandardMessageOptions">
    <Desc>Standard Message Options</Desc>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Action</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_IncludeDateStamp">
    <Desc>Include date/timestamp?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>ynYN</Range>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_StandardMessageOptions</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>?DumpFileName="":$default$:"y"</OldParameter>
  </Param>
  <Param name="PRM_IncludeJobID">
    <Desc>Include JobID?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>ynYN</Range>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_StandardMessageOptions</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>?DumpFileName="":$default$:"y"</OldParameter>
  </Param>
  <Param name="PRM_IncludeAgentName">
    <Desc>Include agent computer name?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>ynYN</Range>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_StandardMessageOptions</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>?DumpFileName="":$default$:"y"</OldParameter>
  </Param>
  <Param name="PRM_IncludeSeverity">
    <Desc>Include event severity?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>ynYN</Range>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_StandardMessageOptions</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>?DumpFileName="":$default$:"y"</OldParameter>
  </Param>
  <Param name="PRM_IncludeKSName">
    <Desc>Include Knowledge Script name?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>ynYN</Range>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_StandardMessageOptions</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>?DumpFileName="":$default$:"y"</OldParameter>
  </Param>
  <Param name="PRM_IncludeObjectName">
    <Desc>Include AppManager object name?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>ynYN</Range>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_StandardMessageOptions</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>?DumpFileName="":$default$:"y"</OldParameter>
  </Param>
  <Param name="PRM_IncludeEventID">
    <Desc>Include AppManager Event ID?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>ynYN</Range>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_StandardMessageOptions</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>?DumpFileName="":$default$:"y"</OldParameter>
  </Param>
  <Param name="PRM_IncludeEventDetail">
    <Desc>Include event detail message?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>ynYN</Range>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_StandardMessageOptions</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>?DumpFileName="":$default$:"y"</OldParameter>
  </Param>
  <Param name="FDR_CustomMessageOptions">
    <Desc>Custom Message Options</Desc>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Action</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_CustomMessage">
    <Desc>Custom text (can include substitutions)</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>1024</Size>
    <ReqInput>0</ReqInput>
    <Parent>FDR_CustomMessageOptions</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
</Parameter>

<ActionDef></ActionDef>

<AdvanceConfig></AdvanceConfig>

<ScriptDef>
  <Script language="VBScript">
<![CDATA[
'### Please do not remove the following comments.
'### Version string added by setQMLVersion.exe during build process.
'### Copyright (c) 2017 NetIQ Corporation. All rights reserved.
'### VERSION: 8.1.139.0

Sub DoEvent(Byref strDoEvent, strShortMessage, strDetailMessage, intSev, strAction, Byval strResourceName)
      NQExt.CreateEvent intSev, strShortMessage, strAction, strResourceName, 0.0, strDetailMessage, "", 0, 0, 1
End Sub

Sub Main()

	DoEvent "y", "Action completed with errors 0", "", 40, "AKP_COMPLETE", ""
	DoEvent "y", "AKP_COMPLETE 1 " , "", 40, "AKP_COMPLETE", ""
	DoEvent "y", "AKP_COMPLETE 2 " , "", 40, "AKP_COMPLETE", ""
	DoEvent "y", "AKP_COMPLETE 3 " , "", 40, "AKP_COMPLETE", ""


	DoEvent "y", "Action completed with errors 1", "", 40, "AKP_COMPLETE", ""

	DoEvent "y", "Action completed with errors 2", "", 40, "AKP_COMPLETE", ""
	DoEvent "y", "AKP_COMPLETE 4 " , "aa", 40, "AKP_COMPLETE", ""
	
End Sub

]]>
</Script>
</ScriptDef>

