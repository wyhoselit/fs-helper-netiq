<PROLOGUE><![CDATA[

]]></PROLOGUE>
<KSID>
  <Type>Report</Type>
  <Name>ReportAM_SystemUpTime</Name>
  <Desc>Up and down time of selected computers.</Desc>
  <Version>
    <AppManID>7.0.0.0</AppManID>
    <KSVerID>1.0</KSVerID>
    <AppVersion>7.0.130.0</AppVersion>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>0</Platform>
</KSID>

<ObjType v3style="1" fullpath="0" dropfolderlist="0">
  <Type name="REPORT_MQDB">
  </Type>
</ObjType>

<Schedule>
  <Default type="runonce" runmode="sched">
  </Default>
  <Allowed>
    <RunOnce>1</RunOnce>
    <IntervalIter>1</IntervalIter>
    <Daily>1</Daily>
    <Weekly>1</Weekly>
    <Monthly>1</Monthly>
  </Allowed>
</Schedule>

<DataSrc>
</DataSrc>

<Parameter>
  <Desc>Up and down time of selected computers.</Desc>
  <Param name="EVENTOK">
    <Desc>When click OK, this script will be called</Desc>
    <Delim>^</Delim>
    <ReqInput>0</ReqInput>
    <I_Type>I_KPPSCRIPTEXTENSION("QDBBrowserExtRptPk.vbs", "DoQDBConnectionInfo()", EVENTOK)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_DATASOURCE">
    <Desc>QDB Server Name</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>256</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_INITIALCATALOG">
    <Desc>QDB Database Name</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>256</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DataSource">
    <Desc>Data source</Desc>
    <Type>String</Type>
    <Size>128</Size>
    <Range>
    </Range>
    <Value>
    </Value>
    <ReqInput>0</ReqInput>
    <Parent>
    </Parent>
    <Folder>2</Folder>
  </Param>
  <Param name="PRM_SELECTOR">
    <Desc>Select computer(s)</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>2300</Size>
    <ReqInput>1</ReqInput>
    <I_Type>I_KPPSCRIPTEXTENSION("QDBBrowserExtRptPk.vbs", "DoQDBCptrWizard("10","15","15")", READONLY)</I_Type>
    <Parent>DataSource</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_VIEWIDLIST">
    <Desc>View ID List</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1000</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_V">
    <Desc>View selected</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1000</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SERVERGROUPLIST">
    <Desc>Server Group ID List</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1000</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_S1">
    <Desc>Server Group(s) 1 Selected</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>2000</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_S2">
    <Desc>Server Group(s) 2 Selected</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>2000</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SGVIEWIDLIST">
    <Desc>Server Group View ID List</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1000</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_MACHINELIST">
    <Desc>Computer ID List</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1000</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_M">
    <Desc>Computer(s) selected</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>2000</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_FILTER">
    <Desc>Wizard filter</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>50</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_DISPLAYTYPE">
    <Desc>Select the style</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>255</Size>
    <Value>By computer and data stream</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_COMBOBOX("By computer and data stream", "All data streams on one page")</I_Type>
    <Parent>DataSource</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_TIMESELECTOR">
    <Desc>Select time range</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1024</Size>
    <Value>Sliding Time: 1 Day; End Now = Yes</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_KPPSCRIPTEXTENSION("QDBBrowserExtRptPk.vbs", "DoQDBTimeBrowserEx("1")", READONLY)</I_Type>
    <Parent>DataSource</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_STARTDAY">
    <Desc>Start Day</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>40</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_ENDDAY">
    <Desc>End Day</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>40</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_FUZZYTIME">
    <Desc>Use Fuzzy Time? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_FUZZTIMEUNITTIME">
    <Desc>UNITTIME</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>360</Max>
    <Value>1</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_FUZZTIMETYPE">
    <Desc>FUZZYTIME</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>1000</Max>
    <Value>204</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_FUZZTIMECURRENT">
    <Desc>Set End Time Today? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_PEAKHRSTART">
    <Desc>Start peak time</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>10</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_PEAKHREND">
    <Desc>End peak time</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>10</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_PEAKHRSTARTDISP">
    <Desc>Start peak time</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>20</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_PEAKHRENDDISP">
    <Desc>End peak time</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>20</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SELECTPEAKTIME">
    <Desc>Select peak</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Value>0</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_WEEKDAYS">
    <Desc>Select peak weekday(s)</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>255</Size>
    <Value>Sunday,Monday,Tuesday,Wednesday,Thursday,Friday,Saturday</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_KPPSCRIPTEXTENSION("QDBBrowserExtRptPk.vbs", "DoQDBWeekdayBrowser()", READONLY)</I_Type>
    <Parent>DataSource</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_WD">
    <Desc>weekday numbers</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>255</Size>
    <Value>1,2,3,4,5,6,7</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_TIMEPERIOD">
    <Desc>Aggregation interval</Desc>
    <Type>String</Type>
    <Size>10</Size>
    <Value>Hourly</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_COMBOBOX("Hourly","Daily","Weekly")</I_Type>
    <Parent>DataSource</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="ReportSetting">
    <Desc>Report settings</Desc>
    <Type>String</Type>
    <Size>128</Size>
    <Range>
    </Range>
    <Value>
    </Value>
    <ReqInput>0</ReqInput>
    <Parent>
    </Parent>
    <Folder>2</Folder>
  </Param>
  <Param name="PRM_PARAMINCLUDE">
    <Desc>Include parameter help card? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_COMBOBOX("y", "n")</I_Type>
    <Parent>ReportSetting</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_TABLECHARTINCLUDE">
    <Desc>Include Table/Chart/Both?</Desc>
    <Type>String</Type>
    <Size>5</Size>
    <Range>TableChartBoth</Range>
    <Value>Both</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_COMBOBOX("Table", "Chart", "Both")</I_Type>
    <Parent>ReportSetting</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_CHARTSTYLE">
    <Desc>Select chart style</Desc>
    <Type>String</Type>
    <Size>255</Size>
    <Value>Line</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_KPPSCRIPTEXTENSION("QDBBrowserExtRptPk.vbs", "ShowChartSettings()", READONLY)</I_Type>
    <Parent>ReportSetting</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_CHARTTITLE">
    <Desc>Chart title</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>255</Size>
    <Value>System Up Time</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_CHARTXROT">
    <Desc>x-axis Rotation</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>360</Max>
    <Value>10</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_CHARTYROT">
    <Desc>y-axis Rotation</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>360</Max>
    <Value>-10</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_CHARTSIZE">
    <Desc>Chart size</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>3</Max>
    <Value>1</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_CHARTXSIZE">
    <Desc>Chart width</Desc>
    <Type>Integer</Type>
    <Min>100</Min>
    <Max>1000</Max>
    <Value>600</Value>
    <Unit> Pixels</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_CHARTYSIZE">
    <Desc>Chart height</Desc>
    <Type>Integer</Type>
    <Min>100</Min>
    <Max>1000</Max>
    <Value>400</Value>
    <Unit> Pixels</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_CHARTVIEWMODE">
    <Desc>View Mode</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>1</Max>
    <Value>1</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_CHARTCOLORSCHEME">
    <Desc>Chart Color Scheme</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>40</Size>
    <Value>default</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_CHARTTRANSPARENCY">
    <Desc>Transparent</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>1</Max>
    <Value>0</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_CHARTTHRESHOLD">
    <Desc>Threshold enabled</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>1</Max>
    <Value>0</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_CHARTTHRESVALUE">
    <Desc>Threshold value</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100000</Max>
    <Value>100</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_CHARTTHRESRED">
    <Desc>Threshold red</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>255</Max>
    <Value>255</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_CHARTTHRESBLUE">
    <Desc>Threshold blue</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>255</Max>
    <Value>0</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_CHARTTHRESGREEN">
    <Desc>Threshold green</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>255</Max>
    <Value>0</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_CHARTHORIZONTAL">
    <Desc>Horizontal chart</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>1</Max>
    <Value>0</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_FOLDERDISPLAY">
    <Desc>Select output folder</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>255</Size>
    <Value>SystemUpTime and unique folder name</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_KPPSCRIPTEXTENSION("QDBBrowserExtRptPk.vbs", "DoQDBFolderBrowser()", READONLY)</I_Type>
    <Parent>ReportSetting</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_LAYOUTFOLDER">
    <Desc>Output Folder</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>255</Size>
    <Value>SystemUpTime</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_DOCNAME">
    <Desc>Document File Name</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>255</Size>
    <Value>default.htm</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_FOLDERPREFIX">
    <Desc>Output Folder Prefix</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>255</Size>
    <Value>SystemUpTime</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_FOLDERTYPE">
    <Desc>Output Folder Type</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>2</Max>
    <Value>1</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_JOBIDYN">
    <Desc>Add job ID to output folder name? (y/n)</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>10</Size>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_COMBOBOX("y","n")</I_Type>
    <Parent>ReportSetting</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_INDEXREPORTTITLE">
    <Desc>Select properties</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>255</Size>
    <Value>System Up Time</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_KPPSCRIPTEXTENSION("QDBBrowserExtRptPk.vbs", "DoQDBPropertyBrowser()", READONLY)</I_Type>
    <Parent>ReportSetting</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_INDEXTIMESTAMP">
    <Desc>Add time stamp to title? (y/n)</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>10</Size>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_COMBOBOX("y","n")</I_Type>
    <Parent>ReportSetting</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_INDEXCOMPANY">
    <Desc>Index-Company</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1024</Size>
    <Value>NetIQ</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_INDEXAUTHOR">
    <Desc>Index-Author</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1024</Size>
    <Value>AppManager</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_INDEXDESCRIPTION">
    <Desc>Index-Description</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1024</Size>
    <Value>Up and down time of selected computers.</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_INDEXCUSTOMPROP1">
    <Desc>Index-Custom1</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1024</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_INDEXCUSTOMPROP2">
    <Desc>Index-Custom2</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1024</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_INDEXCOMPONENT">
    <Desc>Index-Component</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1024</Size>
    <Value>System</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_INDEXEXPIRES">
    <Desc>Index-Expires</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>1000</Max>
    <Value>60</Value>
    <Unit> Days</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="EventNotice">
    <Desc>Event notification</Desc>
    <Type>String</Type>
    <Size>128</Size>
    <Range>
    </Range>
    <Value>
    </Value>
    <ReqInput>0</ReqInput>
    <Parent>
    </Parent>
    <Folder>1</Folder>
  </Param>
  <Param name="DO_EVENT">
    <Desc>Event for report success? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_COMBOBOX("y", "n")</I_Type>
    <Parent>EventNotice</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SEVERITYSUCC">
    <Desc>Severity level for report success</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>35</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <Parent>EventNotice</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SEVERITYNODATA">
    <Desc>Severity level for report with no data</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>25</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <Parent>EventNotice</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SEVERITYFAIL">
    <Desc>Severity level for report failure</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <Parent>EventNotice</Parent>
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

<ActionDef>
</ActionDef>

<ScriptDef>
  <Script language="VBScript"><![CDATA[
'### Please do not remove the following comments.
'### Version string added by setQMLVersion.exe during build process.
'### Copyright (c) 2006 NetIQ Corporation. All rights reserved.
'### VERSION: 7.0.130.0
'### Copyright (c) 1995 - 2004 NetIQ Corp. All rights reserved.
'###
'### Filename:  ReportAM_SystemUpTime.qml
'### Branch:    main
'### $Revision: #4 $
'###
'### ReportAM_SystemUpTime.qml
'### Up and down time of selected computers.
'###


Dim bHasData
Dim resmsg 
Const cstrStoredProc	= "NetIQrpSystemUptime1x"

Const PRM_CREATESUCCESS     = "Report created successfully."
Const PRM_CREATEFAILED      = "Report creation failed."
Const PRM_CREATENODATA      = "No data for report."

Sub Main()

  resmsg = "REPORT_MQDB = " & REPORT_MQDB 
  bHasData = False
  Dim Detailmsg
  Dim Aggregate

  Dim arrNameParts
  
  If (Len(PRM_DATASOURCE) = 0) Then
      arrNameParts = Split(REPORT_MQDB, ":")
      PRM_DATASOURCE = arrNameParts(0)
      PRM_INITIALCATALOG = arrNameParts(1)
  End If

  Dim ReportObj
  Set ReportObj = CreateObject("NETIQREPORT.ReportObject")

  ' map standard parameters into report object 
  with ReportObj
	'Data source db
	.DATASOURCE		= PRM_DATASOURCE
	.INITIALCATALOG		= PRM_INITIALCATALOG
	'Output file/folder
	.LAYOUTFOLDER		= PRM_LAYOUTFOLDER
	.DOCNAME		= PRM_DOCNAME
	.FOLDERPREFIX		= PRM_FOLDERPREFIX
	.FOLDERTYPE		= PRM_FOLDERTYPE
	If PRM_JOBIDYN = "y" Then .JOBID = CStr(NQEXT.GetJobID())
 	'Report Properties
	If (PRM_INDEXTIMESTAMP = "n") Then 
	  .INDEXREPORTTITLE	= PRM_INDEXREPORTTITLE
	Else
	  .INDEXREPORTTITLE	= PRM_INDEXREPORTTITLE & " " & CStr(Now())
      End If
	.INDEXCOMPANY		= PRM_INDEXCOMPANY
	.INDEXAUTHOR		= PRM_INDEXAUTHOR
	.INDEXDESCRIPTION 	= PRM_INDEXDESCRIPTION
	.INDEXCUSTOMPROP1 	= PRM_INDEXCUSTOMPROP1
	.INDEXCUSTOMPROP2 	= PRM_INDEXCUSTOMPROP2
	.INDEXCOMPONENT 	= PRM_INDEXCOMPONENT
	.INDEXEXPIRES		= PRM_INDEXEXPIRES
	'Time properties
	If (PRM_FUZZYTIME <> "y")  Then
	  .STARTDAY		= CDate(PRM_STARTDAY)
	  .ENDDAY		= CDate(PRM_ENDDAY)
	End If
	.FUZZYTIME 		= PRM_FUZZYTIME
	.FUZZTIMEUNITTIME 	= PRM_FUZZTIMEUNITTIME
	.FUZZTIMETYPE 	  	= PRM_FUZZTIMETYPE
	.FUZZTIMECURRENT 	= PRM_FUZZTIMECURRENT
	'Chart properties
	.CHARTSTYLE		= PRM_CHARTSTYLE
	.CHARTTITLE		= PRM_CHARTTITLE
	.CHARTXROT 		= PRM_CHARTXROT
	.CHARTYROT		= PRM_CHARTYROT
	.CHARTXSIZE		= PRM_CHARTXSIZE
	.CHARTYSIZE		= PRM_CHARTYSIZE
	.CHARTVIEWMODE		= PRM_CHARTVIEWMODE
	.CHARTCOLORSCHEME	= PRM_CHARTCOLORSCHEME
	.CHARTTRANSPARENCY	= PRM_CHARTTRANSPARENCY
	If (PRM_CHARTTHRESHOLD = 1) Then .CHARTTHRESVALUE = PRM_CHARTTHRESVALUE
	.CHARTTHRESRED		= PRM_CHARTTHRESRED
	.CHARTTHRESGREEN 	= PRM_CHARTTHRESGREEN
	.CHARTTHRESBLUE		= PRM_CHARTTHRESBLUE
	.HORIZONTALCHART	= PRM_CHARTHORIZONTAL
	.ChartYAxisMin		= 0
	.ChartYAxisMax		= 100
	Aggregate = -1
	Select Case PRM_TIMEPERIOD
	    Case "Hourly"
		.SeriesSeconds	= 3600
		Aggregate = 0
	    Case "Daily"
		.SeriesSeconds	= 3600*24
		Aggregate = 1
	    Case "Weekly"
		.SeriesSeconds	= 3600*24*7
		Aggregate = 2
	End Select
'	.CHARTDURATION		= "MONTHLY"

	.Initialize		' initialize the report object 
	Detailmsg = "The report is located in <" & .PathAndFileName & "> <" & .Hyperlink & "> "

	IF PRM_DISPLAYTYPE = "By computer and data stream" THEN
	    .CHILDSUBTITLE2 = "Time Range: " & FormatDateTime(.StartDateTime, vbShortdate) & " " & FormatDateTime(.StartDateTime, vbLongtime) & _
		" To " & FormatDateTime(.EndDateTime, vbShortdate) & " " & FormatDateTime(.EndDateTime, vbLongtime)
	END IF
  End With 

  'access to the ADO Data Source 
  Dim DS	  
  Set DS = CreateObject("NETIQReport.ADODataSource")
  With DS
	.Initialize ReportObj
	'Call stored procedure to get the data 
	If .Prepare(cstrStoredProc) = False Then
          pError_Handler ReportObj.Layout, Err, "Main", "Problem with database connection"
          Exit Sub
	End If
	If PRM_SGVIEWIDLIST = vbNullString Then
	    .AddParameter("@ViewIDList")	 = PRM_VIEWIDLIST
	Else
	    .AddParameter("@ViewIDList")	 = PRM_SGVIEWIDLIST
	End If
	.AddParameter("@ServerGroupList")	 = PRM_SERVERGROUPLIST
	.AddParameter("@MachineList")		 = PRM_MACHINELIST
	.AddParameter("@startdaytime")        	 = ReportObj.StartDateTime
	.AddParameter("@enddaytime")		 = ReportObj.EndDateTime
	.AddParameter("@strStartPeakTime")	= PRM_PEAKHRSTART
	.AddParameter("@strEndPeakTime")	= PRM_PEAKHREND
	.AddParameter("@strPeakDWList")		= PRM_WD
	SELECT CASE PRM_DISPLAYTYPE
		CASE "By computer and data stream"
		    .AddParameter("@intAllServer") = 0
		CASE "All data streams on one page"
		    .AddParameter("@intAllServer") = 1
	End Select
	.AddParameter("@Aggregate")	= Aggregate
	If .Execute = False Then
          pError_Handler ReportObj.Layout, Err, "Main", "Problem stored procedure execution"
          Exit Sub
	End If
  End With

  Dim Filter
  Set Filter  = CreateObject("NETIQFILTERS.TIMEFILTER")

  Select Case PRM_TIMEPERIOD
	Case "Hourly"
	    Filter.TimePeriodPerPoint  = 3600
	Case "Daily"
	    Filter.TimePeriodPerPoint  = 3600*24
	Case "Weekly"
	    Filter.TimePeriodPerPoint  = 3600*24*7
  End Select

  Dim StatFilter
  set StatFilter = CreateObject("NETIQFILTERS.STATISTICS")

  Dim PercentFilter
  set percentFilter = CreateObject("NETIQFILTERS.PERCENT")

  Dim CrossTableObj
  Set CrossTableObj = CreateObject("NETIQFILTERS.CROSSTAB")

  Dim ADORecObj
  Set ADORecObj = CreateObject("ADODB.Recordset")

  SELECT CASE PRM_DISPLAYTYPE
	CASE "All data streams on one page"
	    With ReportObj
		.ColumnFormat(3,5) = "sec2hour"
		.ColumnFormat(6,7) ="%5.3f %"
		IF PRM_TABLECHARTINCLUDE = "Table" Or PRM_TABLECHARTINCLUDE = "Both" THEN .MakeDataTable (DS.Recordset)
	    End With
	    Set ADORecObj = DS.Recordset
	    Set ADORecObj = ADORecObj.NextRecordset
	    Filter.Recordset = ADORecObj
	    With StatFilter
		.Output("SUM")=true
		.Recordset = Filter.Recordset
	    End With
	    With PercentFilter
		.ColumnName = "Up Time"
		.Recordset = StatFilter.Recordset
	    End With
	    With CrossTableObj
		.Recordset = PercentFilter.Recordset
	    End With
	    With ReportObj
		.ColumnFormat = Nothing 'remove prior formatting
		.ColumnFormat(1,300) ="%5.3f %"
		IF PRM_TABLECHARTINCLUDE = "Chart" Or PRM_TABLECHARTINCLUDE = "Both" Then
		    bHasData = .MakeChart (CrossTableObj.Recordset)
		End If
		IF PRM_TABLECHARTINCLUDE = "Table" Or PRM_TABLECHARTINCLUDE = "Both" Then
		    bHasData = .MakeDataTable (CrossTableObj.Recordset)
		End If
	    End With
	CASE "By computer and data stream"
	    With StatFilter
		.Output("SUM")=true
		.PreFilter= Filter
	    End With
	    With ReportObj
		.ColumnFormat(3,5) = "sec2hour"
		.ColumnFormat(6,7) ="%5.3f %"
	    End With
	    With PercentFilter
		.ColumnName("UpTime","IntervalTime") = "Up Time"
		.ColumnName("DownTime","IntervalTime") = "Down Time"
		.PreFilter = StatFilter
	    End With
	    With ReportObj
		.Filter = PercentFilter
		.ChildColumnFormat(1,2) ="%5.3f %"
		IF PRM_TABLECHARTINCLUDE = "Both" Then
		    bHasData = .MakeDrillDownReportV2 (DS.RecordSet, "Both")
		End If
		IF PRM_TABLECHARTINCLUDE = "Chart" Then
		    bHasData = .MakeDrillDownReportV2 (DS.RecordSet, "Chart")
		End If
		IF PRM_TABLECHARTINCLUDE = "Table" Then
		    bHasData = .MakeDrillDownReportV2 (DS.RecordSet, "Table")
		End If
	    End With
  END SELECT

  'Generate parameter table
  If (PRM_PARAMINCLUDE = "y") Then
 	With ReportObj
	    .Layout.LogMessage "Parameter Table begin"
	    .Layout.AddVerticalSpace ReportObj.VerticalSpace
	    .CreateTable(2)
	    .TableHeader
	    .TableText  "Parameter"
	    .TableText  "Value"
	    .TableRow "View", PRM_V
	    .TableRow "Server Group", PRM_S1 & PRM_S2
	    .TableRow "Computer", PRM_M
	    .TableRow "Start Date Time", FormatDateTime(ReportObj.StartDateTime, vbShortdate) & " " & FormatDateTime(ReportObj.StartDateTime, vbLongtime)
	    .TableRow "End Date Time", FormatDateTime(ReportObj.EndDateTime, vbShortdate) & " " & FormatDateTime(ReportObj.EndDateTime, vbLongtime)
	    .TableRow "Aggregation Interval", PRM_TIMEPERIOD
	    If (PRM_PEAKHRSTART <> "") And (PRM_PEAKHREND <> "") Then 
		.TableRow "Peak Hours", PRM_PEAKHRSTARTDISP & " to " & PRM_PEAKHRENDDISP
	    End If
	    .TableRow "Peak Weekdays", PRM_WEEKDAYS
	    .TableRow "Report Style", PRM_DISPLAYTYPE
	    .TableRow "Report Description", PRM_INDEXDESCRIPTION
	    .TableRow "Report Creation Date Time", CStr(Now()) 				   
	    .Table.EndTable
	End With 
  End if

  With ReportObj
	.Layout.LogMessage "Report Script finished"
	.Layout.AddFooter vbNullString
	.Layout.EndReport
  End With

  If (DO_EVENT = "y") Then
	If ReportObj.Layout.HasData = 1 And bHasData <> False Then
	    NQEXT.CreateEvent PRM_SEVERITYSUCC, PRM_CREATESUCCESS, AKPID, resmsg, 0, Detailmsg, "AppManager Report", 1001, 0, False
	Else
	    Detailmsg = "The report has no data."
	    NQEXT.CreateEvent PRM_SEVERITYNODATA, PRM_CREATENODATA, AKPID, resmsg, 0, Detailmsg, "AppManager Report", 1001, 0, False
	End If	
  End If

  Set ADORecObj = Nothing
  Set CrossTableObj = Nothing
  Set StatFilter = Nothing
  Set PercentFilter = Nothing
  Set DS = Nothing
  Set Filter = Nothing
  Set ReportObj = Nothing

End Sub

Private Sub pError_Handler(ByRef objrLayout, ByRef Err, ByVal strProcName, ByVal strAddComment)
'General error logging routine
'Parameters
'   objrLayout		Layout object
'   Err			VB Error Object
'   strProcName		Sub/Function Name where error occurred
'   strAddComment	Additional helpful comment in debugging/error tracking
  
  Dim strErrStatement

  With Err
	'Assemble Error statement
       strErrStatement = "Number: " & CStr(.Number) & "; Description: " & Trim(.Description) & "; Comment: " & Trim(strAddComment) & "; Source: " & .Source
      With objrLayout
		.LogMessage strErrStatement
		.HasData  = FALSE
		.AddFooter vbNullString
		.EndReport
	End With
      'Log Error Statement into Error Log File
	NQEXT.CreateEvent PRM_SEVERITYFAIL, PRM_CREATEFAILED, AKPID, resmsg, 0, strErrStatement, "AppManager Report", 1001, 0, False
      'Clear Error Object Properties
      .Clear
  End With

End Sub

]]></Script>
</ScriptDef>


