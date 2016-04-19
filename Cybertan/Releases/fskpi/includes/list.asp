<style type="text/css">@import url(js/jscalendar/calendar-win2k-1.css);</style>
<script type="text/javascript" src="js/jscalendar/calendar.js"></script>
<script type="text/javascript" src="js/jscalendar/lang/calendar-en.js"></script>
<script type="text/javascript" src="js/jscalendar/calendar-setup.js"></script>


<%
var n = 20;
kpiID= ""+Request.QueryString("k");

year = ""+Request.QueryString("year");
y = ""+Request.QueryString("y");
m = ""+Request.QueryString("m");
wno = ""+Request.QueryString("wno");
wd = ""+Request.QueryString("wd");

year = (year == "undefined") ? "": year;
y = (y == "undefined") ? "" : y;
m = (m == "undefined") ? "" : m;
wno = (wno == "undefined") ? "" : wno;
wd = (wd == "undefined") ? "" : wd;
var filter = getKPIFilter(kpiID)
filterSQL = getFilters(filter)
var kpidfrom, kpidto, wnoview,wdview

if(wno.length> 0 ) wnoview = " week - "+wno
if(wd.length>0 ) wdview = " " + gsWeekNames[wd]

var p = 0;
var np = 0 ;
var dfrom = "";
var dto = "";
var timelimit = "";

var rdfrom = (""+Request.QueryString("dfrom") != "undefined") ? Request.QueryString("dfrom") : "" ;
var rdto = (""+Request.QueryString("dto")!= "undefined") ? Request.QueryString("dto"): "" ;
var fdfrom = (""+Request.Form("dfrom") != "undefined")?Request.Form("dfrom") :"";
var fdto = (""+Request.Form("dto") != "undefined")?Request.Form("dto") :"";

dfrom = ""+((fdfrom.length > 0) ?fdfrom : rdfrom);
dto = ""+((fdto.length > 0 )? fdto : rdto);


%>
<script language=Javascript>

function datefilter()
{
	dfrom = df.dfrom.value
	dto = df.dto.value
	if(dfrom.length > 0 || dto.length > 0 )
	{
		window.location = "l.asp?k=<%=kpiID%>&d=<%=d%>&dfrom="+dfrom+"&dto="+dto
	}
	
}
</script>

<div align="Center">
<p align=right>
</p>
<table width="90%">
<%if(y.length > 0){%>
<tr>
<td class=catHead colspan=10> for <%=y%>-<%=gsMonthNames[m-1]%><%=wnoview%><%=wdview%>
</td>
</tr>

<%}%>
<tr>

<td colspan=10><form name=df><span class=gensmall>

			Filter: From
			<label for="dfrom_b"><input type="text" id=id_dfrom name="dfrom"  value="<%=dfrom%>" size="15" readonly style='font-size:12px' ondblclick="this.value =''"></label>
			<input type="button" id="dfrom_b" value="...">
<script type="text/javascript">
  Calendar.setup(
    {
      inputField  : "id_dfrom",         // ID of the input field
      ifFormat    : "%Y/%m/%d",    // the date format
      button      : "dfrom_b"       // ID of the button
    }
  );
</script> - To 
			<label for="dto_b">
			<input type="text" id=id_dto name="dto"  value="<%=dto%>" size="15" readonly style='font-size:12px' ondblclick="this.value =''"></label>
			<input type="button" id="dto_b" value="...">
<script type="text/javascript">
  Calendar.setup(
    {
      inputField  : "id_dto",         // ID of the input field
      ifFormat    : "%Y/%m/%d",    // the date format
      button      : "dto_b"       // ID of the button
    }
  );
</script>
<input type="button" value="Go" onClick=datefilter()>
</span>
</form>
</td>
</tr>
</table>
<table width=90% class="sortable resizable">
<thead>
<%


if(dfrom.length > 0)
	timelimit = " d.time >= '" + dfrom+ "'" //(Date.parse(dfrom))/1000;

//Response.write(timelimit);

if(dto.length > 0 )
{
	if(timelimit.length > 0 )
	timelimit = timelimit +" AND " + " d.time <= '" + dto + "'" //(Date.parse(dto))/1000 ;
	else
	timelimit = " d.time <= '" + dto+ "'" // (Date.parse(dto))/1000;
}
if(timelimit.length > 0 ) 
{
	timelimit = "AND  ("+ timelimit +")";
	
}
var kpitimelimit = ""
if(kpidfrom.length > 0)
	kpitimelimit = " d.time >= '" + kpidfrom + "'" //(Date.parse(dfrom))/1000;

//Response.write(timelimit);

if(kpidto.length > 0 )
{
	if(kpitimelimit.length > 0 )
	kpitimelimit = kpitimelimit +" AND " + " d.time <= '" + kpidto +"'"//(Date.parse(dto))/1000 ;
	else
	kpitimelimit = " d.time <= '" + kpidto +"'"// (Date.parse(dto))/1000;
}
if(kpitimelimit.length > 0 ) 
{
	kpitimelimit = "AND  ("+ kpitimelimit +")";
	
}

//Response.write(kpitimelimit);

rp = (""+Request.QueryString("p")!= "undefined") ? Request.QueryString("p") : 0 ;
fp = (""+Request.Form("p") != "undefined")?Request.Form("p") :0;
p = (fp == 0) ? parseInt(rp) : parseInt(fp) ;
	yearlimit = "";
	if(y.length > 0)
	yearlimit = "		datepart(yy, [time])  ='"+y+"'\n";
	if(m.length > 0)
	{
		if(yearlimit.length > 0 )
		yearlimit += "		and datepart(mm, [time])  ='"+m+"'\n";
		else
		yearlimit += " datepart(mm, [time])  ='"+m+"'\n";
	}
	if(wno.length > 0)
	{
		if(yearlimit.length > 0 )
		yearlimit += "		and datepart(week,[time])  ='"+wno+"'\n";
		else
		yearlimit += " datepart(week, [time])  ='"+m+"'\n";
	}
	if(wd.length > 0)
	{
		if(yearlimit.length > 0 )
		yearlimit += "		and datepart(dw, [time])  ='"+wd+"'\n";
		else
		yearlimit += " datepart(dw, [time])  ='"+wd+"'\n";
	}	
	if(yearlimit.length > 0 )
	{
		yearlimit = " AND ("+ yearlimit +")";
	}

		//Response.write(timelimit);	

var nav = "";
np =  n+ parseInt(p);
baseSQL = " SELECT  TOP " + np+
" (d.value)/(d.total) as value, " +
" d.total as Sample, " +
" h.Legend," +
" h.KPName," +
" h.MachineName,h.dataid," + 
" d.Time " +
" FROM  Data d" 
+ " left join DataHeader h "
+ " on h.dataid = d.dataid " 
+" where  d.dataid IN ( select dh.dataid from DataHeader dh where "+ filterSQL 
+ " AND dh.Legend IN ( select Legend from DataHeader where Dataid = '"+ d +"') )" 
+ timelimit	//" and (d.value)/(d.total) <> 100 "
+ kpitimelimit
+ yearlimit
	
baseSQL += "ORDER BY time DESC" ;

totalSQL = " SELECT  count(*) as total "+
" FROM  Data d" 
+ " left join DataHeader h "
+ " on h.dataid = d.dataid " 
+" where  d.dataid IN ( select dh.dataid from DataHeader dh where "+ filterSQL 
+ " AND dh.Legend IN ( select Legend from DataHeader where Dataid = '"+ d +"') )" 
+ timelimit  	//" and (d.value)/(d.total)<>100 "
+ kpitimelimit
+ yearlimit

strSQL = " SELECT *, ("+totalSQL+") as total  FROM ( " +
" SELECT TOP " + n + " * FROM (" +
baseSQL +
" ) as table_inner ORDER BY time ASC " +
" ) as table_outer "+
" order by time DESC " 
debug_print(strSQL)
//Response.write(strSQL);
//Set the cursor type property of the record set to dynamic so we can naviagate through the record set
//rsCommon.CursorType = 3
//Query the database
rsCommon.Open(strSQL, adoCon);

if (rsCommon.EOF){
%>

<tr>
	<td class="catBottom" colspan="8" align="center">		No Record for dataid <%=d %> . Try again Later....

</td>
</tr>
<%
}else
{

//paging_drop_menu(url, all_topics, start, topics_per_page,hidden)
var h = "<input type=hidden name=d value='"+d+"'>\n";
h += "<input type=hidden name=dfrom value='"+dfrom+"'>\n";
h += "<input type=hidden name=dto value='"+dto+"'>\n";
h += "<input type=hidden name=k value='"+kpiID+"'>\n";
h += "<input type=hidden name=wno value='"+wno+"'>\n";
h += "<input type=hidden name=wd value='"+wd+"'>\n";
h += "<input type=hidden name=y value='"+y+"'>\n";
h += "<input type=hidden name=m value='"+m+"'>\n";

var navlist = paging_drop_menu("l.asp?d="+d+"&dfrom="+dfrom+"&dto="+dto+"&y="+y+"&m="+m+"&k="+kpiID+"&wd="+wd+"&wno="+wno, rsCommon("total"),p,n,h);
nav = "	<tr> "+
				"		<td class=\"catBottom\" colspan = 15 align=\"right\">"+navlist+"</td>"+
				"</tr>";
%>
<tr>
	<th colspan="9">Legend [<b><%=utf8(""+rsCommon("Legend"))%> </b>] List </th>
</tr>
<tr>
	<th > #</th>
	<th>From Machine</th>
	<th>KS Name</th>
	<th>Legend</th>
	<th>Avg.</th>
	<th>Sample</th>
	<th>Time</th>		
</tr>

</thead>
<tbody>
<%
	var count ;
	
	if(rsCommon("total") < np && rsCommon("total") > n)
		count =  rsCommon("total") - n ;
	else
		count = p
	while(!rsCommon.EOF )
	{
		count++;
		//Response.write(count +" , "+p+","+n+"<BR>");
		if(count > p )
		{
			Machinename = rsCommon("MachineName")
			value = numberformat(rsCommon("value"),2)
			sample = 0+rsCommon("sample")
			Legend = ""+rsCommon("Legend")
			ksname = ""+rsCommon("KPNAME")

			time = rsCommon("Time") //new Date(parseInt(rsCommon("Time")) *1000);

%>

<%
	
			if(intRecordLoopCounter % 2) 
				thisclass="row1"
			else
				thisclass="row3"

%>
		<tr>
				<td class="<%=thisclass%>" > <span  class=gensmall>
				<%=count%></span>
				</td>
				<td class="<%=thisclass%>"><span  class=gensmall>
				<%=Machinename%></span>
				</td>
				<td class="<%=thisclass%>"><span  class=gensmall>
				<%=utf8(ksname)%></span>
				</td>
				<td class="<%=thisclass%>"><span  class=gensmall>
				<%=utf8(Legend)%></span>
				</td>
				<td class="<%=thisclass%>" align=right><span  class=gensmall>
				<%=value%></span>
				</td>
				<td class="<%=thisclass%>" align=right><span  class=gensmall>
				<%=sample%></span>
				</td>
				<td class="<%=thisclass%>"><span  class=gensmall>
				<%=time%></span>
				</a>
				</td>

	</tr>
<%
		}
	      //Move to the next record in the database
		   	rsCommon.MoveNext
		
		//Loop back round   	
		}
}
rsCommon.Close


%>
</tbody>
<tfoot>
<%=nav%>
</tfoot>
</Table>
<p align=right>
</p>

		<script type="text/javascript" src="js/tablekit/scriptaculous/lib/prototype.js"></script>
		<script type="text/javascript" src="js/tablekit/fabtabulous.js"></script>
		<script type="text/javascript" src="js/tablekit/fastinit.js"></script>
		<script type="text/javascript" src="js/tablekit/tablekit.js"></script>

</div>

	
