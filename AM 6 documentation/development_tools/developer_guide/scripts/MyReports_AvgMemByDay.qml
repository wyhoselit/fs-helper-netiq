<StringDef></StringDef>

<KSID>
  <Type>Regular</Type>
  <Name>MyReports_AvgMemByDay</Name>
  <Desc>Average MemoryBy Day Report</Desc>
  <Version>
    <AppManID>4.5.78.0.10</AppManID>
    <KSVerID>1.2</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
</KSID>

<ObjType v3style="1" fullpath="0" dropfolderlist="0">
  <Type name="REPORT_MQDB"></Type>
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

<Parameter>
  <Desc>Displays the average values by day of the data stream(s) collected by a Knowledge Script within a time range.</Desc>
  <Param name="DataSource">
    <Desc>Data source</Desc>
    <Type>String</Type>
    <Size>128</Size>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_DATASOURCE">
    <Desc>QDB Server Name</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>256</Size>
    <Value>SJCRISSERT01</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Parent>DataSource</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_INITIALCATALOG">
    <Desc>QDB Database Name</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>256</Size>
    <Value>QDB</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Parent>DataSource</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SELECTOR">
    <Desc>Select data wizard</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>2300</Size>
    <Value>Server group(s), data stream(s) selected</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_KPPSCRIPTEXTENSION("QDBBrowserExtRptPk.vbs", "DoQDBDataWizard("10","15","15","15","15")", READONLY)</I_Type>
    <Parent>DataSource</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_VIEWIDLIST">
    <Desc>View ID List</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1000</Size>
    <Value>0</Value>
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
    <Value>Master</Value>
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
    <Value>190</Value>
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
    <Value>Master\Master\SQLServers</Value>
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
    <Value>0</Value>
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
  <Param name="PRM_KSLIST">
    <Desc>Knowledge Scripts selected</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1000</Size>
    <Value>NT_MemUtil</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_LEGENDLIST">
    <Desc>Data streams selected</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>2000</Size>
    <Value>MemPhysUsage^^%</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_KSLEGENDDISP">
    <Desc>KS Data stream selections</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>3000</Size>
    <Value>NT_MemUtil-MemPhysUsage^^%</Value>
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
    <Value>ComputerGroup</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_WIZDATASOURCE">
    <Desc>Wizard data source</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>50</Size>
    <Value>DataStream</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_DISPLAYTYPE">
    <Desc>Select the style</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>50</Size>
    <Value>All data streams on one page</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_COMBOBOX("By computer","By data stream","By computer and data stream","By Knowledge Script","All data streams on one page")</I_Type>
    <Parent>DataSource</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_TIMESELECTOR">
    <Desc>Select time range</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1024</Size>
    <Value>Sliding Time: 7 Day; End Now = No</Value>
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
    <Value>7</Value>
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
    <Value>n</Value>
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
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>12</Max>
    <Value>1</Value>
    <Unit>Day(s)</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_COMBOBOX(1,2,3,4,5,6,7,8,9,10,11,12)</I_Type>
    <Parent>DataSource</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="ReportSetting">
    <Desc>Report settings</Desc>
    <Type>String</Type>
    <Size>128</Size>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_PARAMINCLUDE">
    <Desc>Include parameter help card? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_COMBOBOX("y","n")</I_Type>
    <Parent>ReportSetting</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_TABLEINCLUDE">
    <Desc>Include table? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_COMBOBOX("y","n")</I_Type>
    <Parent>ReportSetting</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_CHARTINCLUDE">
    <Desc>Include chart? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_COMBOBOX("y","n")</I_Type>
    <Parent>ReportSetting</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_CHARTSTYLE">
    <Desc>Select chart style</Desc>
    <Type>String</Type>
    <Size>255</Size>
    <Value>Bar</Value>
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
    <Value>Average By Day</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Parent>ReportSetting</Parent>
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
    <Parent>ReportSetting</Parent>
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
    <Parent>ReportSetting</Parent>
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
    <Parent>ReportSetting</Parent>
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
    <Parent>ReportSetting</Parent>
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
    <Parent>ReportSetting</Parent>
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
    <Parent>ReportSetting</Parent>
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
    <Parent>ReportSetting</Parent>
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
    <Parent>ReportSetting</Parent>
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
    <Parent>ReportSetting</Parent>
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
    <Parent>ReportSetting</Parent>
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
    <Parent>ReportSetting</Parent>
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
    <Parent>ReportSetting</Parent>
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
    <Parent>ReportSetting</Parent>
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
    <Value>AvgValueByDay And unique folder name</Value>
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
    <Value>AvgValueByDay</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Parent>ReportSetting</Parent>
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
    <Parent>ReportSetting</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_FOLDERPREFIX">
    <Desc>Output Folder Prefix</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>255</Size>
    <Value>AvgValueByDay</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Parent>ReportSetting</Parent>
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
    <Parent>ReportSetting</Parent>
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
    <Value>Average By Day</Value>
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
    <Value>AppManager</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Parent>ReportSetting</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_INDEXAUTHOR">
    <Desc>Index-Author</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1024</Size>
    <Value>NetIQ</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Parent>ReportSetting</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_INDEXDESCRIPTION">
    <Desc>Index-Description</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1024</Size>
    <Value>Displays the average values by day of the data stream(s) collected by Knowledge Scripts within a time range.</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Parent>ReportSetting</Parent>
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
    <Parent>ReportSetting</Parent>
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
    <Parent>ReportSetting</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_INDEXCOMPONENT">
    <Desc>Index-Component</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1024</Size>
    <Value>Data Stream</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Parent>ReportSetting</Parent>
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
    <Parent>ReportSetting</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="EventNotice">
    <Desc>Event notification</Desc>
    <Type>String</Type>
    <Size>128</Size>
    <ReqInput>0</ReqInput>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_EVENT">
    <Desc>Event for report success? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_COMBOBOX("y","n")</I_Type>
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
    <Unit> SevLevel</Unit>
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
    <Unit> SevLevel</Unit>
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
    <Unit> SevLevel</Unit>
    <ReqInput>0</ReqInput>
    <Parent>EventNotice</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="EVENTOK">
    <Desc>When click OK, this script will be called</Desc>
    <Delim>^</Delim>
    <ReqInput>0</ReqInput>
    <I_Type>I_KPPSCRIPTEXTENSION("QDBBrowserExtRptPk.vbs", "DoQDBConnectionInfo()", EVENTOK)</I_Type>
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
  <Desc>When an event occurs, the selected action is executed.</Desc>
</ActionDef>

<AdvanceConfig>
  <EventOp>
    <SupprTime uselast="1">1200</SupprTime>
    <OccurCnt nCount="1" nInterval="1">0</OccurCnt>
  </EventOp>
  <DataOp>
    <CollectIter>1</CollectIter>
    <CollectUponEvt pauseonevtstop="0">0</CollectUponEvt>
    <CollectDetail>1</CollectDetail>
    <ReportArchive>0</ReportArchive>
  </DataOp>
</AdvanceConfig>

<ScriptDef>
  <Script language="VBScript">
<![CDATA[

Dim bHasData
Dim resmsg 
Const cstrStoredProc	= "NetIQrpPullData"

Const PRM_CREATESUCCESS     = "Report created successfully."
Const PRM_CREATEFAILED      = "Report creation failed."
Const PRM_CREATENODATA      = "No data for report."

Sub Main()
    Dim  Detailmsg
    Dim  ReportObj
    Dim  IncludeType
    Dim  CrossTableObj
    Dim  StatsFilterObj
    Dim  TimeFilterObj
    Dim  DataSourceObj
    Dim  Displaytype	  
    
    resmsg    = "REPORT_MQDB = " & REPORT_MQDB 
    bHasData  = False
    
    If (PRM_TABLEINCLUDE = "y") And (PRM_CHARTINCLUDE = "y") Then
        IncludeType = "Both"
    Elseif (PRM_TABLEINCLUDE = "y") And (PRM_CHARTINCLUDE = "n") Then
            IncludeType = "Table"
        Elseif (PRM_TABLEINCLUDE = "n") And (PRM_CHARTINCLUDE = "y") Then
                 IncludeType = "Chart"
            Else IncludeType = "None"
    End If
    
    If IncludeType = "None" Then
	Detailmsg = "The report has no data."
	NQEXT.CreateEvent PRM_SEVERITYNODATA, PRM_CREATENODATA, AKPID, resmsg, 0, Detailmsg, "AppManager Report", 1001, 0, False
        Exit Sub 
    End If 

    Select Case PRM_DISPLAYTYPE 
        Case "By computer"
		Displaytype = 1
        Case "By data stream"
		Displaytype = 2
        Case "By computer and data stream"
		Displaytype = 3
        Case "All data streams on one page"
		Displaytype = 4
	Case "By Knowledge Script"
		Displaytype = 5
        Case Else
		Displaytype = 1
    End Select 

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
	.SeriesSeconds		= PRM_TIMEPERIOD * 24 * 3600
'	.CHARTDURATION		= "MONTHLY"
	.Initialize		' initialize the report object 
	Detailmsg = "The report is located in <" & .PathAndFileName & "> <" & .Hyperlink & "> "
    End With 

    'access to the ADO Data Source 
    Set DataSourceObj = CreateObject("NETIQReport.ADODataSource")
    With DataSourceObj
	.Initialize ReportObj
	'Call stored procedure to get the data 
	If .Prepare(cstrStoredProc) = False Then
            pError_Handler ReportObj.Layout, Err, "Main", "Problem with database connection"
            Exit Sub
	End If
	.AddParameter("@kslist")		 = PRM_KSLIST
	.AddParameter("@legendlist")		 = PRM_LEGENDLIST
	If PRM_SGVIEWIDLIST = vbNullString Then
	    .AddParameter("@ViewIDList")	 = PRM_VIEWIDLIST
	Else
	    .AddParameter("@ViewIDList")	 = PRM_SGVIEWIDLIST
	End If
	.AddParameter("@ServerGroupList")	 = PRM_SERVERGROUPLIST
	.AddParameter("@MachineList")		 = PRM_MACHINELIST
	.AddParameter("@startdaytime")        	 = ReportObj.StartDateTime
	.AddParameter("@enddaytime")		 = ReportObj.EndDateTime
	.AddParameter("@displaytype")		 = Displaytype
	If .Execute = False Then
            pError_Handler ReportObj.Layout, Err, "Main", "Problem stored procedure execution"
            Exit Sub
	End If
    End With

    Dim subTitle2	'Used for drill down table header title
    ' subtitle in this cass is the date Range for the reports 
    subTitle2 = "Time Range: " & CStr(FormatDateTime(ReportObj.StartDateTime, vbShortdate) & " " & FormatDateTime(ReportObj.StartDateTime, vbLongtime))
    subTitle2 = subTitle2 & " To " & CStr(FormatDateTime(ReportObj.EndDateTime, vbShortdate) & " " & FormatDateTime(ReportObj.EndDateTime, vbLongtime))

    'Figure out the peak weekdays
    Dim intWDSun
    Dim intWDMon
    Dim intWDTue
    Dim intWDWed
    Dim intWDThu
    Dim intWDFri
    Dim intWDSat
    intWDSun = InStr(PRM_WD, "1")
    intWDMon = InStr(PRM_WD, "2")
    intWDTue = InStr(PRM_WD, "3")
    intWDWed = InStr(PRM_WD, "4")
    intWDThu = InStr(PRM_WD, "5")
    intWDFri = InStr(PRM_WD, "6")
    intWDSat = InStr(PRM_WD, "7")
    If intWDSun > 0 Then intWDSun = 1
    If intWDMon > 0 Then intWDMon = 1
    If intWDTue > 0 Then intWDTue = 1
    If intWDWed > 0 Then intWDWed = 1
    If intWDThu > 0 Then intWDThu = 1
    If intWDFri > 0 Then intWDFri = 1
    If intWDSat > 0 Then intWDSat = 1

    Set CrossTableObj	= CreateObject("NETIQFILTERS.CROSSTAB")
    Set StatsFilterObj	= CreateObject("NETIQFILTERS.STATISTICS")
    Set TimeFilterObj	= CreateObject("NETIQFILTERS.TIMEFILTER")

    With TimeFilterObj
	.TimePeriodPerPoint  = PRM_TIMEPERIOD * 24 * 3600
	If (PRM_PEAKHRSTART <> "") And (PRM_PEAKHREND <> "") Then
	    .AddTimeofDayFilter CDate(PRM_PEAKHRSTART), CDate(PRM_PEAKHREND)
	End If
	.SetDaysOfTheWeekFilter intWDSun, intWDMon, intWDTue, intWDWed, intWDThu, intWDFri, intWDSat
	.PreFilter           = CrossTableObj
    End With

    With StatsFilterObj
	.Output("AVG")      = True
	.Grouping           = True
	.PreFilter          = TimeFilterObj
    End With
    
    With ReportObj
	.CHILDSUBTITLE2 = subTitle2
	Select Case PRM_DISPLAYTYPE 
            Case "By computer"
		.ChildColumnFormat(1,300) ="%.2f"
            Case "By data stream"
		.ColumnFormat(1,3) ="%.2f"
		.ChildColumnFormat(1,300) ="%.2f"
            Case "By computer and data stream"
		.ColumnFormat(1,3) ="%.2f"
		.ChildColumnFormat(1) ="%.2f"
            Case "All data streams on one page"
		.ColumnFormat(1,300) ="%.2f"
	    Case "By Knowledge Script"
		.ColumnFormat(1,3) ="%.2f"
		.ChildColumnFormat(1,300) ="%.2f"
	End Select 
	If (PRM_DISPLAYTYPE <> "All data streams on one page") Then
	    .Filter = StatsFilterObj
	    bHasData = .MakeDrillDownReportV1 (DataSourceObj.RecordSet, IncludeType)
	Else
	    StatsFilterObj.Recordset = DataSourceObj.Recordset
            bHasData = .MakeChartAndTable (StatsFilterObj.Recordset, IncludeType)
	End If
    End With
    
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
	    If PRM_LEGENDLIST = vbNullString Then
		.TableRow "Knowledge Script(s)", PRM_KSLIST
	    Else
		.TableRow "Data Stream(s)",  Replace(PRM_KSLEGENDDISP,"^^"," ")
	    End If
	    .TableRow "Start Date Time", FormatDateTime(ReportObj.StartDateTime, vbShortdate) & " " & FormatDateTime(ReportObj.StartDateTime, vbLongtime)
	    .TableRow "End Date Time", FormatDateTime(ReportObj.EndDateTime, vbShortdate) & " " & FormatDateTime(ReportObj.EndDateTime, vbLongtime)
	    If (PRM_PEAKHRSTART <> "") And (PRM_PEAKHREND <> "") Then 
		.TableRow "Peak Hours", PRM_PEAKHRSTARTDISP & " to " & PRM_PEAKHRENDDISP
	    End If
	    .TableRow "Peak Weekdays", PRM_WEEKDAYS
	    .TableRow "Aggregation Interval (days)", PRM_TIMEPERIOD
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

    Set DataSourceObj = Nothing
    Set CrossTableObj = Nothing
    Set StatsFilterObj = Nothing
    Set TimeFilterObj = Nothing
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



]]>
</Script>
</ScriptDef>

