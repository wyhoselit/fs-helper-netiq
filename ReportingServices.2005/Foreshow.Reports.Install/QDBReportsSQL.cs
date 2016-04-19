using System;
using System.Collections.Generic;
using System.Text;
using System.Data.SqlClient;
using System.Drawing;
using System.Windows.Forms;

namespace Foreshow.Reports.QDB.Install
{
    partial class Form1
    {
        #region [InstallQDB_SP]
        private void Install_QDB()
        {


            if (_serverName.Length == 0 && _qdb.Length == 0) return;

            if (_auth == "Windows")
            {
                this._connectString = "Data Source=" + this._serverName + "," + _dbport + "; Initial Catalog=" + _qdb + ";Integrated Security=SSPI;Trusted_Connection=true;";
            }
            else
            {
                this._connectString = "Data Source=" + this._serverName + "," + _dbport + "; Initial Catalog=" + _qdb + ";User ID=" + _uid + ";Password=" + _pwd + ";Trusted_Connection=false;";
            }
            myLogger.Add("Connecting to " + _serverName);

            statusmsg.Text = "Connecting to " + _serverName;

            sqlserverconnect();

            if (!_error)
            {
                myLogger.Add("----------------------------------------");
                myLogger.Add("Created Procedure and Function.");
 
                myLogger.Add("\tcreate fn_ParseText2Table");
                create_fn_ParseText2Table();

                myLogger.Add("\tcreate_FSPerformanceSummary");
                create_FSPerformanceSummary();

                myLogger.Add("\tcreate_FSPerformanceGroupHourly");
                create_FSPerformanceGroupHourly();

            }
            if (!_error)
            {
                myLogger.Add("Check Created Procedure.");

                SqlCommand cmd = new SqlCommand(@"SELECT name,Type FROM sysobjects 
                                                     WHERE (type = 'P' AND name like 'FS_Domain%') or 
                                                        ( (Type='TF' or Type='FN' or Type = 'IF') and (name in( 'fn_ParseText2Table' , 'FSPerformanceSummary', 'FSPerformanceGroupHourly') )
                                            ", _sqlconn);


                SqlDataReader rdr = cmd.ExecuteReader();
                int num = 0;
                string msg = string.Empty;
                while (rdr.Read())
                {

                    msg += "\t" + rdr[0] + "\n";
                    num++;
                    myLogger.Add("\t "+ rdr[0]);

                }
                if (num == 3)
                {
                    statusmsg.Text = "預存程序建立完成 @ " + _serverName;
                    statusmsg.ForeColor = Color.CadetBlue;
                    // MessageBox.Show("預存程序建立完成\n\n" + _serverName +"\n\n" + msg);
                    myLogger.Add("預存程序建立完成 @ " + _serverName);
                }
                else
                {
                    myLogger.Add("預存程序建立不完整 @ " + _serverName);

                    statusmsg.Text = "預存程序建立不完整 @ " + _serverName;
                    statusmsg.ForeColor = Color.DarkRed;
                    //MessageBox.Show("預存程序建立不完整\n" + _serverName + "\n\n" + msg);

                }
                rdr.Close();

                myLogger.Add("----------------------------------------");
            }
            //statusmsg.Text = "Disconnect: " + _serverName;
            if (_sqlconn != null)
                _sqlconn.Close();
            myLogger.Add("Disconnected:  " + _serverName);
            //statusmsg.Text = "Connection State: " + _sqlconn.State.ToString();


        }
        #endregion [InstallQDB_SP]


        #region UninstallQDB_SP


        private void deleteStoredProcedure()
        {


            if (_serverName.Length == 0 && _qdb.Length == 0) return;

            if (autentication.SelectedValue.ToString() == "Windows")
            {
                this._connectString = "Data Source=" + this._serverName + "," + _dbport + "; Initial Catalog=" + _qdb + ";Integrated Security=SSPI;Trusted_Connection=true;";
            }
            else
            {
                this._connectString = "Data Source=" + this._serverName + "," + _dbport + "; Initial Catalog=" + _qdb + ";User ID=" + _uid + ";Password=" + _pwd + ";Trusted_Connection=false;";
            }
            statusmsg.Text = "Connecting to " + _serverName;
            myLogger.Add("Connecting to " + _serverName);

            sqlserverconnect();
            myLogger.Add("Connected to " + _serverName);
            if (!_error)
            {
                myLogger.Add("Delete FSPerformanceGroupHourly");
                sqlCmd(@"
                IF OBJECT_ID ( 'dbo.FSPerformanceGroupHourly', 'P' ) IS NOT NULL 
                    DROP PROCEDURE dbo.FSPerformanceGroupHourly;
                ");

                myLogger.Add("Delete FSPerformanceSummary");
                sqlCmd(@"
                IF OBJECT_ID ( 'dbo.FSPerformanceSummary', 'P' ) IS NOT NULL 
                    DROP PROCEDURE dbo.FSPerformanceSummary;
                ");

                myLogger.Add("Delete fn_ParseText2Table");
                sqlCmd(@"
                 IF OBJECT_ID('dbo.fn_ParseText2Table') IS NOT NULL 
	                DROP FUNCTION dbo.fn_ParseText2Table
                ");



            }
            //statusmsg.Text = "Disconnect: " + _serverName;
            if (_sqlconn != null)
                this._sqlconn.Close();

            myLogger.Add("Disconnect: " + _serverName);
        }

        #endregion UninstallACS_SP



        #region [SP Code]

        private void create_fn_ParseText2Table()
        {
            statusmsg.Text = "Creating fn_ParseText2Table";

            sqlCmd(@"

--IF OBJECT_ID ( N'dbo.fn_ParseText2Table', N'TF' ) IS NOT NULL 
--    DROP Function dbo.fn_ParseText2Table;
--GO
IF OBJECT_ID ( N'dbo.fn_ParseText2Table', N'TF' ) IS NOT NULL 
    DROP Function dbo.fn_ParseText2Table;
GO


create   function dbo.fn_ParseText2Table 
 (
 @p_SourceText  varchar(8000)
 ,@p_Delimeter varchar(100) = ',' --default to comma delimited.

 )
RETURNS @retTable TABLE 
 (
  Position  int identity(1,1)
 ,Int_Value int 
 ,Num_value Numeric(18,3)
 ,txt_value varchar(2000)
 )
AS
/*
********************************************************************************
Purpose: Parse values from a delimited string
  & return the result as an indexed table
Copyright 1996, 1997, 2000, 2003 Clayton Groom (Clayton_Groom@hotmail.com)
Posted to the public domain Aug, 2004
06-17-03 Rewritten as SQL 2000 function.
 Reworked to allow for delimiters > 1 character in length 
 and to convert Text values to numbers
********************************************************************************
*/
BEGIN
 DECLARE @w_Continue  int
  ,@w_StartPos  int
  ,@w_Length  int
  ,@w_Delimeter_pos int
  ,@w_tmp_int  int
  ,@w_tmp_num  numeric(18,3)
  ,@w_tmp_txt   varchar(2000)
  ,@w_Delimeter_Len tinyint
 if len(@p_SourceText) = 0
 begin
  SET  @w_Continue = 0 -- force early exit

 end 
 else
 begin
 -- parse the original @p_SourceText array into a temp table

  SET  @w_Continue = 1
  SET @w_StartPos = 1
  SET @p_SourceText = RTRIM( LTRIM( @p_SourceText))
  SET @w_Length   = DATALENGTH( RTRIM( LTRIM( @p_SourceText)))
  SET @w_Delimeter_Len = len(@p_Delimeter)
 end
 WHILE @w_Continue = 1
 BEGIN
  SET @w_Delimeter_pos = CHARINDEX( @p_Delimeter
      ,(SUBSTRING( @p_SourceText, @w_StartPos
      ,((@w_Length - @w_StartPos) + @w_Delimeter_Len)))
      )
 
  IF @w_Delimeter_pos > 0  -- delimeter(s) found, get the value

  BEGIN
   SET @w_tmp_txt = LTRIM(RTRIM( SUBSTRING( @p_SourceText, @w_StartPos 
        ,(@w_Delimeter_pos - 1)) ))
   if isnumeric(@w_tmp_txt) = 1
   begin
    set @w_tmp_int = cast( cast(@w_tmp_txt as numeric) as int)
    set @w_tmp_num = cast( @w_tmp_txt as numeric(18,3))
   end
   else
   begin
    set @w_tmp_int =  null
    set @w_tmp_num =  null
   end
   SET @w_StartPos = @w_Delimeter_pos + @w_StartPos + (@w_Delimeter_Len- 1)
  END
  ELSE -- No more delimeters, get last value

  BEGIN
   SET @w_tmp_txt = LTRIM(RTRIM( SUBSTRING( @p_SourceText, @w_StartPos 
      ,((@w_Length - @w_StartPos) + @w_Delimeter_Len)) ))
   if isnumeric(@w_tmp_txt) = 1
   begin
    set @w_tmp_int = cast( cast(@w_tmp_txt as numeric) as int)
    set @w_tmp_num = cast( @w_tmp_txt as numeric(18,3))
   end
   else
   begin
    set @w_tmp_int =  null
    set @w_tmp_num =  null
   end
   SELECT @w_Continue = 0
  END
  INSERT INTO @retTable VALUES( @w_tmp_int, @w_tmp_num, @w_tmp_txt )
 END
RETURN
END
GO
SET QUOTED_IDENTIFIER OFF 
GO
SET ANSI_NULLS ON 
GO


GRANT SELECT ON dbo.[fn_DelimitedSplit8K] TO AdtServer
GO


");

        }

        private void create_FSPerformanceSummary()
        {
            statusmsg.Text = "Creating FSPerformanceSummary";

            sqlCmd(@"

IF NOT EXISTS (SELECT * FROM  sys.sysobjects WHERE name = 'FSPerformanceSummary' AND type in (N'P', N'PC'))
	BEGIN
		EXECUTE ('CREATE PROCEDURE dbo.FSPerformanceSummary AS RETURN 1')
	END
GO


ALTER PROCEDURE [dbo].[FSPerformanceSummary]
   @startdaytime     datetime         =''           
     ,@enddaytime      datetime      =''      
    , @machinelist 	nvarchar(1000) = ''		
    
AS


SET NOCOUNT ON

   
   --Query
  Declare @StartTime Datetime
  Declare @EndTime Datetime

-- Default Date time for Last Quarter  
if (@startdaytime = '' or @startdaytime is null)
BeGIN
	--FirstDayOfLastQuarter 
	SELECT @StartTime = DATEADD(qq,DATEDIFF(qq,0,GETDATE())-1,0) 

END
else
BEGIN
	select @StartTime =  @startdaytime  -- CONVERT(datetime, @startdaytime,120)
END


if (@enddaytime = '' or @enddaytime is null)
BEGIN
	--LastDayOfLastQuarter
	SELECT @EndTime = DATEADD(qq,DATEDIFF(qq,0,GETDATE()),-1) 
END
else
BEGIN
	SELECT @EndTime   =@enddaytime --  CONVERT(datetime,@enddaytime,120)
END

--select @machinelist = '''' + @machinelist + ''''

print @StartTime
print @EndTime
print 'machinelist '  + @machinelist 

Declare @TimeZoneOffset int
SELECT @TimeZoneOffset = DATEDIFF(second,GetDate(),GetUTCDate());
--print @TimeZoneOffset


Declare @localZoneOffset int
SELECT @localZoneOffset = DATEDIFF(second,GetUTCDate(),GetDate());
--print @localZoneOffset


select m.MachineName, 
[CPU MAX] = cpu.[max] , [CPU AVG] = cpu.[avg], [CPU MIN] = cpu.[min],
[MEM MAX] = mem.[max] , [MEM AVG] = mem.[avg], [MEM MIN] = mem.[min]
,[DISK IO MAX] = diskio.[max] , [DISK IO AVG] = diskio.[avg], [DISK IO MIN] = diskio.[min]
,[KBytes Sent MAX] = BytesSent.[max]/1024 , [KBytes Sent AVG] = BytesSent.[avg]/1024, [KBytes Sent MIN] = BytesSent.[min]/1024
,[KBytes Received MAX] = BytesReceived.[max]/1024 , [KBytes Received AVG] = BytesReceived.[avg]/1024, [KBytes Received MIN] = BytesReceived.[min]/1024
FROM 
(select 
MachineName
from  dbo.ArchiveDataHeader (NOLOCK)
WHERE (@machinelist is null or @machinelist = '' or @machinelist = '[ALL]'
or MachineName in (select txt_value from dbo.fn_ParseText2Table(@machinelist,',') ))
 group by MachineName
)
m
cross apply 
(
select max(value) [max], avg(value) [avg], min(value) [min] from ArchiveData ad  (NOLOCK)
where value >= 0 and ad.dataid in
	( select dataid  from dbo.ArchiveDataHeader tdh  (NOLOCK)
			where tdh.machinename = m.machinename 
			and tdh.legend =  'PROCESSOR Utilization - Overall CPU^^%'  ) 
			--and Time between 
			AND dateadd(second, Time - @TimeZoneOffset, '19700101') BETWEEN @StartTime AND @EndTime
) CPU
cross apply 
(
select max(value) [max], avg(value) [avg], min(value) [min] from ArchiveData ad  (NOLOCK)
where value >= 0 and  ad.dataid in
	( select dataid  from dbo.ArchiveDataHeader tdh  (NOLOCK)
			where tdh.machinename = m.machinename 
			and tdh.legend like 'MemPhysUsage%'  ) 
			--and Time between 
			AND dateadd(second, Time - @TimeZoneOffset, '19700101') BETWEEN @StartTime AND @EndTime
) MEM
cross apply 
(
--Monitors physical disk reads and writes in kilobytes per second.
select max(value) [max], avg(value) [avg], min(value) [min] from ArchiveData ad  (NOLOCK)
where value >= 0 and ad.dataid in
	( select dataid  from dbo.ArchiveDataHeader tdh  (NOLOCK)
			where tdh.machinename = m.machinename 
			and tdh.legend like 'Disk Throughput on%'  ) 
			--and Time between 
			AND dateadd(second, Time - @TimeZoneOffset, '19700101') BETWEEN @StartTime AND @EndTime
) DISKIO
cross apply 
(
select max(value) [max], avg(value) [avg], min(value) [min] from ArchiveData ad  (NOLOCK)
where value between 0 and 134217728  and ad.dataid in
	( select dataid  from dbo.ArchiveDataHeader tdh  (NOLOCK)
			where tdh.machinename = m.machinename 
			and tdh.legend like '% : bytes sent/sec'  ) 
			--and Time between 
			AND dateadd(second, Time - @TimeZoneOffset, '19700101') BETWEEN @StartTime AND @EndTime
) BytesSent
cross apply 
(
select max(value) [max], avg(value) [avg], min(value) [min] from ArchiveData ad (NOLOCK)
where  value between 0 and 134217728  and  ad.dataid in
	( select dataid  from dbo.ArchiveDataHeader tdh  (NOLOCK)
			where tdh.machinename = m.machinename 
			and tdh.legend like '% : bytes received/sec'  ) 
			--and Time between 
			AND dateadd(second, Time - @TimeZoneOffset, '19700101') BETWEEN @StartTime AND @EndTime
) BytesReceived

--where not( cpu.avg is null and mem.avg is null and diskio.avg is null and BytesSent.avg is null and BytesReceived.avg is null)
order by MachineName


SET NOCOUNT OFF
GO

");

        }

        private void create_FSPerformanceGroupHourly()
        {
            statusmsg.Text = "Creating FSPerformanceGroupHourly";

            sqlCmd(@"

IF NOT EXISTS (SELECT * FROM  sys.sysobjects WHERE name = 'FSPerformanceGroupHourly' AND type in (N'P', N'PC'))
	BEGIN
		EXECUTE ('CREATE PROCEDURE dbo.FSPerformanceGroupHourly AS RETURN 1')
	END
GO

ALTER PROCEDURE [dbo].[FSPerformanceGroupHourly]
      @viewidlist	varchar(1000) = ''		
     ,@servergrouplist	varchar(1000) = ''		
     ,@machinelist 	varchar(1000) = ''		
     ,@startdaytime     datetime       =''           
     ,@enddaytime     datetime     =''       
AS


SET NOCOUNT ON

   
   --Query
  Declare @StartTime Datetime
  Declare @EndTime Datetime

-- Default Date time for -Last Quarter-  Firstday before 3month  
if (@startdaytime = ''  or @startdaytime is null)
BeGIN
	--FirstDayOfLastQuarter 
	--SELECT @StartTime = DATEADD(qq,DATEDIFF(qq,0,GETDATE())-1,0)
	-- FirstDay of Last 3month 
	SELECT @StartTime = DATEADD(s,0,DATEADD(mm, DATEDIFF(m,0,getdate())-3,0)) 


END
else
BEGIN
	select @StartTime = CONVERT(datetime, @startdaytime,120)
END


if (@enddaytime = '' or @enddaytime is null)
BEGIN
	--LastDayOfLastQuarter
	--SELECT @EndTime = DATEADD(qq,DATEDIFF(qq,0,GETDATE()),-1) 
	--First day of this month
	select @EndTime = dateadd(dd,  DATEDIFF(dd,day(getdate()),getdate()),1)
	
END
else
BEGIN
	SELECT @EndTime   = CONVERT(datetime,@enddaytime,120)
END

print @StartTime
print @EndTime


Declare @TimeZoneOffset int
SELECT @TimeZoneOffset = DATEDIFF(second,GetDate(),GetUTCDate());
--print @TimeZoneOffset


Declare @localZoneOffset int
SELECT @localZoneOffset = DATEDIFF(second,GetUTCDate(),GetDate());
--print @localZoneOffset


select Machinename,  Legend
,[MAX]=
	case when Legend like 'LAN%'  then max(value)/1024
	else max(value)
end

, [AVG] = 
	case   
	when Legend like 'LAN%' then avg(value)/1024
	else avg(value)
end

,[MIN]=
	case when Legend like 'LAN%'  then min(value)/1024
	else min(value)
end
,  datepart(hour,dateadd(second,Time-@TimeZoneOffset,'19700101')) as Hour
From 
(
	select MachineName, DataID,
	Legend = 
	case 
		when Legend =  'PROCESSOR Utilization - Overall CPU^^%'  then ' CPU'
		when legend like 'MemPhysUsage%' then ' MEM' 
		when legend like '% : bytes sent/sec' then 'LAN KBytes Send'
		when legend like '% : bytes received/sec'  then 'LAN KBytes Received'
		when legend like 'Disk Throughput on%'  then 'Disk IO'
	end

	 From ArchiveDataHeader ADH  (NOLOCK)
	where  (@machinelist is null or @machinelist = '' or @machinelist = '[ALL]'
	or MachineName in (select txt_value from dbo.fn_ParseText2Table(@machinelist,',') ))
	and  (ADH.Legend =  'PROCESSOR Utilization - Overall CPU^^%' 
	or ADH.legend like 'MemPhysUsage%'
	or ADH.legend like '% : bytes sent/sec'
	or ADH.legend like '% : bytes received/sec' 
	or ADH.legend like 'Disk Throughput on%'  
	)
)
DH
left join ArchiveData AD (NOLOCK)  on AD.Dataid = DH.Dataid
where  dateadd(second, AD.Time - @TimeZoneOffset, '19700101') BETWEEN @StartTime AND @EndTime
and value between 0 and 134217728 
and value is not NULL
GROUP BY  Machinename, Legend, datepart(hour,dateadd(second,Time-@TimeZoneOffset,'19700101'))

order by  Machinename, Legend, Hour



SET NOCOUNT OFF
GO

");

        }



        #endregion [SP Code]



    }
}
