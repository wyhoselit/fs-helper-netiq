

SELECT j.KSName
		,Parms = [dbo].[FsGetParametersString](t.TextField,'PRM_')
		--,[dbo].Split( [dbo].[FsGetParametersString](t.TextField),';')
		, j.JobID
		, ModifiedAt = DATEADD(second,j.ModificationTime, CAST('1970-01-01 08:00:00' AS datetime)) 
		, LastRunAt = DATEADD(second,j.LastRunTime, CAST('1970-01-01 08:00:00' AS datetime))
		,J.BuildID 
		,j.* 
	FROM dbo.Job j
inner join dbo.Props p on p.PropID = j.PropID
left join dbo.TextPt t on t.TextPointerID = p.ParameterXMLPt

/*


declare @xml nvarchar(max)
set @xml = '
<Parameter>
  <Desc>Check website Status, content and </Desc>
  <Param name="FDR_MTN">
    <Desc>Maintanance Setting</Desc>
    <ReqInput>0</ReqInput>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="MTN_enable">
    <Desc>Enable Maintenance mode check? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_MTN</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="MTN_DBSRV">
    <Desc>NetiQ Repository Server Name? (ex: NetiQSrv)</Desc>
    <Type>String</Type>
    <Size>1000</Size>
    <Value>VMD011</Value>
    <ReqInput>0</ReqInput>
    <Parent>FDR_MTN</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="MTN_username">
    <Desc>Logon User Name(SQL auth only)? (ex:sa)</Desc>
    <Type>String</Type>
    <Size>200</Size>
    <Value>netiq</Value>
    <ReqInput>0</ReqInput>
    <Parent>FDR_MTN</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="MTN_password">
    <Desc>User Password? (ex:password)</Desc>
    <Type>String</Type>
    <Size>1024</Size>
    <Value>Mond@y88</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_EDIT(1)</I_Type>
    <Parent>FDR_MTN</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="MTN_DB">
    <Desc>QDB Name? (ex:qdb)</Desc>
    <Type>String</Type>
    <Size>1000</Size>
    <Value>QDB</Value>
    <ReqInput>0</ReqInput>
    <Parent>FDR_MTN</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="MTN_EVENT">
    <Desc>Enable Maintenance Mode Event and Data Collect? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_MTN</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="MTN_SEV">
    <Desc>Maintenace Mode severity level? (1-40)</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>25</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_MTN</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_Monitoring">
    <Desc>Monitoring</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_WebSrv">
    <Desc>Web Server Name</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>256</Size>
    <Value>picweb</Value>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Monitoring</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_Urllist">
    <Desc>Url Lists (comma separated, without spaces)</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>1000</Size>
    <Value>https://m.ibon.com.tw/Home/MobiCheckDBActive,https://m.ibon.com.tw/ipcheck.html,http://www.uni-ustyle.com.tw,http://www.starbucks.com.tw/home/index.jspx,http://www.starbucks.com.tw/APMS/APMS.jsp,https://myotgcard.starbucks.com.tw/StarbucksMemberWebsite/SignIn.html</Value>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_Execution">
    <Desc>Performance Monitoring</Desc>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Monitoring</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_ExecutionTime">
    <Desc>Execution Time </Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>99999</Max>
    <Value>30</Value>
    <Unit>sec</Unit>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Execution</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_Resolve">
    <Desc>resolveTimeout for mapping host names (such as "www.foreshow.com.tw") to IP addresses.</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>10000</Max>
    <Value>60</Value>
    <Unit>sec</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_Connect">
    <Desc>connectTimeout for establishing a communication socket with the target server.</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>10000</Max>
    <Value>60</Value>
    <Unit>sec</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_Send">
    <Desc>sendTimeout for sending an individual packet of request data (if any) on the communication socket to the target server. A large request sent to a server will normally be broken up into multiple packets; the send timeout applies to sending each packet individually.</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>10000</Max>
    <Value>60</Value>
    <Unit>sec</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_Receive">
    <Desc>receiveTimeout for receiving a packet of response data from the target server. Large responses will be broken up into multiple packets; the receive timeout applies to fetching each packet of data off the socket.</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>60</Value>
    <Unit>sec</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_ReturnCode">
    <Desc>ReturnCode Monitoring</Desc>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Monitoring</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_Content">
    <Desc>Content Monitor</Desc>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Monitoring</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_MatchString">
    <Desc>Contain String</Desc>
    <Delim>^^</Delim>
    <Value>html</Value>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Content</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_MatchSeverity">
    <Desc>[Found] Severity for Contain String match, 0 for dont create event</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>40</Max>
    <Value>0</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_Content</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_NotMatchSeverity">
    <Desc>[Not Found]String not found Severity 0 for not create event</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_Content</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_Event">
    <Desc>Event Setting</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_EVENT">
    <Desc>Raise event? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_Event</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Severity_404">
    <Desc>Event severity level for status code 404</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>8</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent>FDR_Event</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Severity_Other">
    <Desc>Event severity level for other status code(not 200, 404)</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>8</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent>FDR_Event</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="KsEvtSev">
    <Desc>KS error severity?</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>36</Value>
    <Unit>Severity</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_Event</Parent>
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
  <Param name="PRM_ReturnCode">
    <Desc>Monitoring Return Code, seperate by '',''</Desc>
    <Value>200,201,202,206</Value>
    <ReqInput>0</ReqInput>
    <Parent>FDR_ReturnCode</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_MatchCodeSeverity">
    <Desc>[FOUND] Return code Severity, 0 for not create event</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>40</Max>
    <Value>0</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_ReturnCode</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_NotMatchCodeSeverity">
    <Desc>[NOT FOUND] Return Code Severity, 0 for not create event</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_ReturnCode</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_Data">
    <Desc>Data Setting</Desc>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Monitor</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_Data">
    <Desc>Collect data? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_Data</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_MatchDataValue">
    <Desc>If Match Set Data Value</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>100</Value>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Data</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_NotMatchDataValue">
    <Desc>If Not Match Return Code, set data value </Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>0</Max>
    <Value>0</Value>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Data</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_ExecutionSeverity">
    <Desc>Severity For Execution time limit, 0 for not Create Event</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>40</Max>
    <Value>20</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_Execution</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
</Parameter>'


SELECT [dbo].[FsGetParametersString] (@xml)
GO



--https://stackoverflow.com/questions/3989395/convert-xml-to-table-sql-server
select Name= Tab.Col.value('(Desc)[1]','nvarchar(1000)'),Value=  Tab.Col.value('(Value)[1]','nvarchar(1000)')
from
    @xml.nodes('/Parameter/Param') Tab(Col)
	where  Tab.Col.value('(Value)[1]','nvarchar(1000)') is not null

DECLARE @result nvarchar(max)
SET @result = ''
select @result = @result + Tab.Col.value('(Desc)[1]','nvarchar(1000)') +N'='+ Tab.Col.value('(Value)[1]','nvarchar(1000)') +N';\n<BR>'
from
    @xml.nodes('/Parameter/Param') Tab(Col)
	where  Tab.Col.value('(Value)[1]','nvarchar(1000)') is not null
select @result;



Select 
Name = p.Params.value('(/Parameter//Param[@name="MTN_password"]/Desc)[1]','nvarchar(max)') ,
Value = p.Params.value('(/Parameter//Param[@name="MTN_password"]/Value)[1]','nvarchar(max)') 
,*
--,P.Params
From(
	select 
	Convert(xml , TextField ) as Params,
	TextPointerID, CreateTime, ModificationTime
  FROM [dbo].[TextPt]
  where TextField like '%Parameter%'
  ) as P

  
  /*
  
	SELECT t.name [TableName], 
(
    SELECT name + ','
    FROM sys.columns c
    WHERE c.object_id = t.object_id
    FOR XML PATH('')
) [String]
FROM sys.tables t


  <Parameter>
  <Desc>Check website Status, content and </Desc>
  <Param name="FDR_MTN">
    <Desc>Maintanance Setting</Desc>
    <ReqInput>0</ReqInput>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>

  https://stackoverflow.com/questions/3989395/convert-xml-to-table-sql-server
  <Root>
  <Property Guid="6DB7099C-CCF1-6298-FB11-64C93327FB36">3|||ConfigurationObject||</Property>
  <Property Guid="AFB4F9E6-BF48-1737-76AD-C9B3EC325B97">NamedCalculationsType</Property>
  <Property Guid="87DAAC89-61A0-7C7F-89B4-12E1C7A7606F">3|||NamedCalculationsType||</Property>
  <Property Guid="915E6F22-FD94-0AB1-50D7-7034E3347CAD">Xml.ParticleType|Sequence;</Property>
  <Property Guid="4332F158-4B10-9A92-B348-0F855791E33D">3|||NamedCalculationsType||</Property>
</Root>


    ,[Server] = p.PropertyXml.value('(/Root//Property[@Guid="5C324096-D928-76DB-E9E7-E629DCC261B1"])[1]','nvarchar(max)') 
	
  */
  --select * from Job

  */