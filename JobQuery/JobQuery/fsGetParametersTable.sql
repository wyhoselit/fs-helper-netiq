-- ================================================
-- Template generated from Template Explorer using:
-- Create Scalar Function (New Menu).SQL
--
-- Use the Specify Values for Template Parameters 
-- command (Ctrl-Shift-M) to fill in the parameter 
-- values below.
--
-- This block of comments will not be included in
-- the definition of the function.
-- ================================================
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Slowhand,,Name>
-- Create date: <Create Date, ,>
-- Description:	<Description, ,>
-- =============================================
IF OBJECT_ID('dbo.FsGetParametersTable') IS NOT NULL
  DROP FUNCTION FsGetParametersTable
GO

CREATE FUNCTION FsGetParametersTable 
(
	-- Add the parameters for the function here
	@xmlstring nvarchar(max) 
)
RETURNS @Params TABLE (name varchar(40), description varchar(max), Value varchar(max))
AS
BEGIN


declare @xml xml

set @xml = @xmlstring
----https://stackoverflow.com/questions/3989395/convert-xml-to-table-sql-server
--select Name= Tab.Col.value('(Desc)[1]','nvarchar(1000)'),Value=  Tab.Col.value('(Value)[1]','nvarchar(1000)')
--from
--    @xml.nodes('/Parameter/Param') Tab(Col)
--	where  Tab.Col.value('(Value)[1]','nvarchar(1000)') is not null


INSERT INTO @Params
    (
        name,
        description,
        Value
    )
	
	SELECT

	x.param.value('Name[1]', 'varchar(100)') as name,

	x.param.value('Value[1]', 'varchar(100)') as value

	from

	@xml.nodes('//Parameter/ParameterValue') x(param)

	RETURN

    --  Configure access rights
    --GRANT EXECUTE on dbo.xxx TO StoredProcedureUser


END
GO




/*
declare @x xml
set @x = '
<Parameter>
<Desc>Check website Status, content and </Desc>
<Param name="FDR_MTN"><Desc>Maintanance Setting</Desc><ReqInput>0</ReqInput><Folder>1</Folder><NoQuote>0</NoQuote></Param>
<Param name="MTN_enable"><Desc>Enable Maintenance mode check? (y/n)</Desc><Type>String</Type><Size>1</Size><Range>yn</Range><Value>n</Value><ReqInput>0</ReqInput><I_Type>I_CHECKBOX("Yes","y","n")</I_Type><Parent>FDR_MTN</Parent><Folder>0</Folder><NoQuote>0</NoQuote></Param>
<Param name="MTN_DBSRV"><Desc>NetiQ Repository Server Name? (ex: NetiQSrv)</Desc><Type>String</Type><Size>1000</Size><Value>VMD011</Value><ReqInput>0</ReqInput><Parent>FDR_MTN</Parent><Folder>0</Folder><NoQuote>0</NoQuote></Param>
<Param name="MTN_username"><Desc>Logon User Name(SQL auth only)? (ex:sa)</Desc><Type>String</Type><Size>200</Size><Value>netiq</Value><ReqInput>0</ReqInput><Parent>FDR_MTN</Parent><Folder>0</Folder><NoQuote>0</NoQuote></Param>
<Param name="MTN_password"><Desc>User Password? (ex:password)</Desc><Type>String</Type><Size>1024</Size><Value>Mond@y88</Value><ReqInput>0</ReqInput><I_Type>I_EDIT(1)</I_Type><Parent>FDR_MTN</Parent><Folder>0</Folder><NoQuote>0</NoQuote></Param>
<Param name="MTN_DB"><Desc>QDB Name? (ex:qdb)</Desc><Type>String</Type><Size>1000</Size><Value>QDB</Value><ReqInput>0</ReqInput><Parent>FDR_MTN</Parent><Folder>0</Folder><NoQuote>0</NoQuote></Param>
<Param name="MTN_EVENT"><Desc>Enable Maintenance Mode Event and Data Collect? (y/n)</Desc><Type>String</Type><Size>1</Size><Range>yn</Range><Value>n</Value><ReqInput>0</ReqInput><I_Type>I_CHECKBOX("Yes","y","n")</I_Type><Parent>FDR_MTN</Parent><Folder>0</Folder><NoQuote>0</NoQuote></Param>
<Param name="MTN_SEV"><Desc>Maintenace Mode severity level? (1-40)</Desc><Type>Integer</Type><Min>1</Min><Max>40</Max><Value>25</Value><Unit>Severity</Unit><ReqInput>0</ReqInput><I_Type>I_SPIN</I_Type><Parent>FDR_MTN</Parent><Folder>0</Folder><NoQuote>0</NoQuote></Param>
<Param name="FDR_Monitoring"><Desc>Monitoring</Desc><ReqInput>0</ReqInput><Folder>2</Folder><NoQuote>0</NoQuote></Param>
<Param name="PRM_WebSrv"><Desc>Web Server Name</Desc><Delim>,</Delim><Type>String</Type><Size>256</Size><Value>webtest</Value><ReqInput>0</ReqInput><Parent>FDR_Monitoring</Parent><Folder>2</Folder><NoQuote>0</NoQuote></Param>
<Param name="PRM_Urllist"><Desc>Url Lists (comma separated, without spaces)</Desc><Delim>,</Delim><Type>String</Type><Size>1000</Size><Value>http://localhost:8888/random.asp</Value><ReqInput>0</ReqInput><Parent>FDR_Monitoring</Parent><Folder>0</Folder><NoQuote>0</NoQuote></Param>
<Param name="FDR_Execution"><Desc>Performance Monitoring</Desc><ReqInput>0</ReqInput><Parent>FDR_Monitoring</Parent><Folder>2</Folder><NoQuote>0</NoQuote></Param>
<Param name="PRM_ExecutionTime"><Desc>Threshold - Maximum execution Time</Desc><Type>Integer</Type><Min>0</Min><Max>99999</Max><Value>1</Value><Unit>sec</Unit><ReqInput>0</ReqInput><Parent>FDR_Execution</Parent><Folder>0</Folder><NoQuote>0</NoQuote></Param>
<Param name="PRM_Resolve"><Desc>resolveTimeout for mapping host names (such as "www.foreshow.com.tw") to IP addresses.</Desc><Type>Integer</Type><Min>0</Min><Max>10000</Max><Value>60</Value><Unit>sec</Unit><ReqInput>0</ReqInput><I_Type>I_HIDDEN()</I_Type><Parent>FDR_Monitoring</Parent><Folder>0</Folder><NoQuote>0</NoQuote></Param>
<Param name="PRM_Connect"><Desc>connectTimeout for establishing a communication socket with the target server.</Desc><Type>Integer</Type><Min>0</Min><Max>10000</Max><Value>60</Value><Unit>sec</Unit><ReqInput>0</ReqInput><I_Type>I_HIDDEN()</I_Type><Parent>FDR_Monitoring</Parent><Folder>0</Folder><NoQuote>0</NoQuote></Param>
<Param name="PRM_Send"><Desc>sendTimeout for sending an individual packet of request data (if any) on the communication socket to the target server. A large request sent to a server will normally be broken up into multiple packets; the send timeout applies to sending each packet individually.</Desc><Type>Integer</Type><Min>0</Min><Max>10000</Max><Value>60</Value><Unit>sec</Unit><ReqInput>0</ReqInput><I_Type>I_HIDDEN()</I_Type><Parent>FDR_Monitoring</Parent><Folder>0</Folder><NoQuote>0</NoQuote></Param>
<Param name="PRM_Receive"><Desc>receiveTimeout for receiving a packet of response data from the target server. Large responses will be broken up into multiple packets; the receive timeout applies to fetching each packet of data off the socket.</Desc><Type>Integer</Type><Min>1</Min><Max>40</Max><Value>60</Value><Unit>sec</Unit><ReqInput>0</ReqInput><I_Type>I_HIDDEN()</I_Type><Parent>FDR_Monitoring</Parent><Folder>0</Folder><NoQuote>0</NoQuote></Param>
<Param name="FDR_ReturnCode"><Desc>ReturnCode Monitoring</Desc><ReqInput>0</ReqInput><Parent>FDR_Monitoring</Parent><Folder>2</Folder><NoQuote>0</NoQuote></Param><Param name="FDR_Content"><Desc>Content Monitor</Desc><ReqInput>0</ReqInput><Parent>FDR_Monitoring</Parent><Folder>2</Folder><NoQuote>0</NoQuote></Param><Param name="PRM_MatchString"><Desc>Contain String</Desc><Delim>^^</Delim><Value>¶≥√ˆ¡‰¶r</Value><ReqInput>0</ReqInput><Parent>FDR_Content</Parent><Folder>0</Folder><NoQuote>0</NoQuote></Param>
<Param name="PRM_MatchSeverity"><Desc>[Found] Severity for Contain String match, 0 for dont create event</Desc><Type>Integer</Type><Min>0</Min><Max>40</Max><Value>0</Value><Unit>Severity</Unit><ReqInput>0</ReqInput><I_Type>I_SPIN</I_Type><Parent>FDR_Content</Parent><Folder>0</Folder><NoQuote>0</NoQuote></Param><Param name="PRM_NotMatchSeverity"><Desc>[Not Found]String not found Severity 0 for not create event</Desc><Type>Integer</Type><Min>0</Min><Max>40</Max><Value>5</Value><Unit>Severity</Unit><ReqInput>0</ReqInput><I_Type>I_SPIN</I_Type><Parent>FDR_Content</Parent><Folder>0</Folder><NoQuote>0</NoQuote></Param>
<Param name="FDR_Event"><Desc>Event Setting</Desc><ReqInput>0</ReqInput><Folder>2</Folder><NoQuote>0</NoQuote></Param><Param name="DO_EVENT"><Desc>Raise event? (y/n)</Desc><Type>String</Type><Size>1</Size><Range>yn</Range><Value>y</Value><ReqInput>0</ReqInput><I_Type>I_CHECKBOX("Yes","y","n")</I_Type><Parent>FDR_Event</Parent><Folder>0</Folder><NoQuote>0</NoQuote></Param><Param name="Severity_404"><Desc>Event severity level for status code 404</Desc><Type>Integer</Type><Min>1</Min><Max>40</Max><Value>8</Value><Unit>Severity</Unit><ReqInput>0</ReqInput><I_Type>I_HIDDEN()</I_Type><Parent>FDR_Event</Parent><Folder>0</Folder><NoQuote>0</NoQuote></Param><Param name="Severity_Other"><Desc>Event severity level for other status code(not 200, 404)</Desc><Type>Integer</Type><Min>1</Min><Max>40</Max><Value>8</Value><Unit>Severity</Unit><ReqInput>0</ReqInput><I_Type>I_HIDDEN()</I_Type><Parent>FDR_Event</Parent><Folder>0</Folder><NoQuote>0</NoQuote></Param><Param name="KsEvtSev"><Desc>KS error severity?</Desc><Type>Integer</Type><Min>1</Min><Max>40</Max><Value>36</Value><Unit>Severity</Unit><ReqInput>1</ReqInput><I_Type>I_SPIN</I_Type><Parent>FDR_Event</Parent><Folder>0</Folder><NoQuote>0</NoQuote></Param><Param name="AKPID"><Desc>Action Taken</Desc><Value>AKP_NULL</Value><ReqInput>0</ReqInput><Folder>0</Folder><NoQuote>0</NoQuote></Param><Param name="PRM_ReturnCode"><Desc>Monitoring Return Code, seperate by ','</Desc><Value>200,201,202,206</Value><ReqInput>0</ReqInput><Parent>FDR_ReturnCode</Parent><Folder>0</Folder><NoQuote>0</NoQuote></Param><Param name="PRM_MatchCodeSeverity"><Desc>[FOUND] Return code Severity, 0 for not create event</Desc><Type>Integer</Type><Min>0</Min><Max>40</Max><Value>0</Value><Unit>Severity</Unit><ReqInput>0</ReqInput><I_Type>I_SPIN</I_Type><Parent>FDR_ReturnCode</Parent><Folder>0</Folder><NoQuote>0</NoQuote></Param><Param name="PRM_NotMatchCodeSeverity"><Desc>[NOT FOUND] Return Code Severity, 0 for not create event</Desc><Type>Integer</Type><Min>0</Min><Max>40</Max><Value>5</Value><Unit>Severity</Unit><ReqInput>0</ReqInput><I_Type>I_SPIN</I_Type><Parent>FDR_ReturnCode</Parent><Folder>0</Folder><NoQuote>0</NoQuote></Param><Param name="FDR_Data"><Desc>Data Setting</Desc><ReqInput>0</ReqInput><Parent>FDR_Monitor</Parent><Folder>2</Folder><NoQuote>0</NoQuote></Param><Param name="DO_Data"><Desc>Collect data? (y/n)</Desc><Type>String</Type><Size>1</Size><Range>yn</Range><Value>y</Value><ReqInput>0</ReqInput><I_Type>I_CHECKBOX("Yes","y","n")</I_Type><Parent>FDR_Data</Parent><Folder>0</Folder><NoQuote>0</NoQuote></Param><Param name="PRM_MatchDataValue"><Desc>If Match Set Data Value</Desc><Type>Integer</Type><Min>0</Min><Max>100</Max><Value>100</Value><ReqInput>0</ReqInput><Parent>FDR_Data</Parent><Folder>0</Folder><NoQuote>0</NoQuote></Param><Param name="PRM_NotMatchDataValue"><Desc>If Not Match Return Code, set data value </Desc><Type>Integer</Type><Min>0</Min><Max>0</Max><Value>0</Value><ReqInput>0</ReqInput><Parent>FDR_Data</Parent><Folder>0</Folder><NoQuote>0</NoQuote></Param><Param name="PRM_ExecutionSeverity"><Desc>Severity For Execution time limit, 0 for not Create Event</Desc><Type>Integer</Type><Min>0</Min><Max>40</Max><Value>20</Value><Unit>Severity</Unit><ReqInput>0</ReqInput><I_Type>I_SPIN</I_Type><Parent>FDR_Execution</Parent><Folder>0</Folder><NoQuote>0</NoQuote></Param>
</Parameter>'


SELECT

x.param.value('Desc[1]', 'varchar(100)') as Desc,

x.param.value('Value[1]', 'varchar(100)') as value

from

@x.nodes('//Parameter/Param') x(param)



https://www.sqlservercentral.com/Forums/367556/XML-column-to-table

declare @x xml

set @x = '<ParameterValues>

<ParameterValue>

<Name>PATH</Name>

<Value>\\srvr01\reports</Value>

</ParameterValue>

<ParameterValue>

<Name>FILENAME</Name>

<Value>Client SLA report</Value>

</ParameterValue>

<ParameterValue>

<Name>FILEEXTN</Name>

<Value>True</Value>

</ParameterValue>

<ParameterValue>

<Name>USERNAME</Name>

<Value>xyz</Value>

</ParameterValue>

<ParameterValue>

<Name>PASSWORD</Name>

<Value>123</Value>

</ParameterValue>

<ParameterValue>

<Name>RENDER_FORMAT</Name>

<Value>PDF</Value>

</ParameterValue>

<ParameterValue>

<Name>WRITEMODE</Name>

<Value>Overwrite</Value>

</ParameterValue>

</ParameterValues>'

SELECT

x.param.value('Name[1]', 'varchar(100)') as name,

x.param.value('Value[1]', 'varchar(100)') as value

from

@x.nodes('//ParameterValues/ParameterValue') x(param)

*/