<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Discovery</Type>
  <Name>Discovery_XMLDiscovery</Name>
  <Desc>Discover module from XML file.</Desc>
  <Version>
    <AppManID>6.0</AppManID>
    <KSVerID>1.2</KSVerID>
  </Version>
  <NeedPWD>1</NeedPWD>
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
  <Desc>Discover module from XML file.</Desc>
  <Param name="FDR_XML">
    <Desc>XML設定</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="XMLpath">
    <Desc>Discovery之定義檔路徑(Ex:C:\Output.xml)</Desc>
    <Type>String</Type>
    <Size>1024</Size>
    <Value>C:\output.xml</Value>
    <ReqInput>0</ReqInput>
    <Parent>FDR_XML</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="ModName">
    <Desc>AppManager模組名稱?(Ex:NT)</Desc>
    <Type>String</Type>
    <Size>256</Size>
    <Value>NT</Value>
    <ReqInput>0</ReqInput>
    <Parent>FDR_XML</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_EventDetial">
    <Desc>事件警示</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_EVENT">
    <Desc>偵測成功後要產生事件? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <Parent>FDR_EventDetial</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="InfoLevel">
    <Desc>成功時之事件等級(1-40)</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>25</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <Parent>FDR_EventDetial</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="ErrorLevel">
    <Desc>偵測失敗時之事件等級(1-40)</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <Parent>FDR_EventDetial</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="NoAppLevel">
    <Desc>偵測作業不適用時之事件等級(1-40)</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>15</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <Parent>FDR_EventDetial</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="AKPID">
    <Desc>Action Taken</Desc>
    <Value>AKP_NULL</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
</Parameter>

<ActionDef></ActionDef>

<AdvanceConfig>
  <EventOp>
    <SupprTime uselast="1">1200</SupprTime>
    <OccurCnt nCount="1" nInterval="1">0</OccurCnt>
  </EventOp>
  <DataOp>
    <CollectIter>1</CollectIter>
    <CollectUponEvt pauseonevtstop="0">0</CollectUponEvt>
    <CollectDetail>1</CollectDetail>
    <NoArchiveDetail>0</NoArchiveDetail>
    <ReportArchive>0</ReportArchive>
  </DataOp>
</AdvanceConfig>

<ScriptDef>
  <Script language="BasicScript">
<![CDATA['****************************
'* FS XML Discovery KS V2.0 *
'****************************


Sub Main
	Const Rversion = "3"
	Dim varDiscovery

	MSLongActions InfoLevel, Rversion , "AKP_DISCOVERY", ModName, XMLpath
	MSActions InfoLevel, ModName & " - Module Discovery Complete", AKPID, "", ""
End Sub

]]>
</Script>
</ScriptDef>

