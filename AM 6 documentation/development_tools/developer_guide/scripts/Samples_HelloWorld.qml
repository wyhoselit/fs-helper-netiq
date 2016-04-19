<PROLOGUE>
<![CDATA[
'### Copyright (c) 1995-2002 NetIQ Corp. All rights reserved.
'### 
'### Samples_HelloWorld.qml
'### This script, that illustrates sending events, 
'### is used as an example in the Developer Guide.


]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>Samples_HelloWorld</Name>
  <Desc>Sample Knowledge Script for raising events.</Desc>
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
  <Desc>Set the Event property to y to generate events.</Desc>
  <Param name="DO_EVENT">
    <Desc>Raise events? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>ynYN</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="AKPID">
    <Desc>Take Action</Desc>
    <Value>AKP_NULL</Value>
    <ReqInput>0</ReqInput>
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
	
If DO_EVENT = "y" Then           
   strShortMsg = "Hello World! " 'Event message displayed in the List pane		
   ' raise an event
   NQEXT.CreateEvent 2, strShortMsg, _  
       AKPID, "", 0, "", "", 0, 0
End If
End Sub






]]>
</Script>
</ScriptDef>

