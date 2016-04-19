<PROLOGUE>
<![CDATA[
'### Copyright (c) 1995-2000 NetIQ Corp. All rights reserved.
'### 
'### DevGuide_HelloAgain.ks
'### This is a sample Knowledge Script that illustrates sending events 
'### and collecting data. This script is used as an example in 
'### the Developer's Guide.


]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>DevGuide_ShowEventsAndData</Name>
  <Desc>My sample Knowledge Script for raising events and collecting data.</Desc>
  <Version>
    <AppManID>4.0.15.1</AppManID>
    <KSVerID>1.0</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
</KSID>

<ObjType v3style="1" fullpath="0" dropfolderlist="0">
  <Type name="NT_MachineFolder"></Type>
</ObjType>

<Schedule>
  <Default type="interval" runmode="sched">
    <Interval>
      <Hour>0</Hour>
      <Minute>0</Minute>
      <Second>120</Second>
    </Interval>
  </Default>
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
  <Desc>Not-to-be-exceeded threshold for CPU in %</Desc>
  <Param name="CPU_THRESHOLD">
    <Desc>CPU usage not-to-exceed (%)</Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value>50</Value>
    <ReqInput>1</ReqInput>
    <I_Type></I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
</Parameter>

<ActionDef>
  <Desc>Specify the action to take when events are raised. The default is to take no action. </Desc>
</ActionDef>

<ScriptDef>
  <Script language="VBScript">
<![CDATA[
Sub Main()
	Dim strShortMsg
	Dim dblValue
   	Dim i

	If DO_EVENT = "y" Then            'Event detection requested
		For i = 1 To NUM_EVENTS
			strShortMsg = "Hello Again! " & i 'Event message displayed in the List pane		
			NQEXT.CreateEvent 2, strShortMsg, _
				"AKP_NULL", "", 0, "", "", 0, 0
				'The parameters for MSActions indicate:
				'2 for severity
				'strShortMsg for the event msg in the List pane
				'AKPID as defined above (AKP_NULL or "no action")
				'Default resource for blinking object ("")
				'Value 
				'No detail message ("") 
				'Event source
				'Event id
				'Message type
		Next 		'Next iteration
	End If
	
	If DO_DATA = "y" Then					    'Data collection requested
		For i = 1 To NUM_DATA
			dblValue = NQEXT.IterationCount() * 100 + i
			strShortMsg = "Data point " & NQEXT.IterationCount()
			'Create a data point msg in the form "Data point 1" 
			NQEXT.CreateData 0, "Test data stream", "", "", _
				dblValue, strShortMsg, 0
				'The parameters for CreateData indicate:
				'0 is the data stream ID that uniquely defines this data stream
				'Test data stream is the legend text
				'Dynamic legend
				'Object List
				'dblValue represents the data collected 
				'strShortMsg is the data point msg as defined above
		Next	   'Next iteration
	End If
End Sub




]]>
</Script>
</ScriptDef>

