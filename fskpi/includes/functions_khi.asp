
<%

var strlike = "";
var toplist = 5;
var warn = 99.9;
var grouplist = false;
var search = "";
var replace = "";
var dfrom = "";
var dto = "";
var viewLegend = "y";
var viewAvailability ="y";
var viewTotal="y";
var viewServer="y"
var viewUptimes="y";
//http://msdn2.microsoft.com/en-us/library/cc868fee(VS.80).aspx

var data = new Object();
data["mlist"] = new Array();
data["llist"] = new Array();
if(g != "")
{
gl = GetXMLList(g)
if (gl.length > 0) {

	if(gl[2] !=0 ) strlike += gl[2];
	if(gl[3] != 0 ) strlike += ((strlike.length > 0) ? " AND " : "" )+ gl[3];
	if(gl[4] != 0 ) strlike += ((strlike.length > 0) ? " AND " : "" )+ gl[4];
	if(gl[5] != 0 ) strlike += ((strlike.length > 0) ? " AND " : "" )+ gl[5];
var timelimit = "";
var tlimit2 = ""
if(dfrom.length > 0)
	timelimit = "d.time >= '" + dfrom +"'"
	//timelimit = " d.time >= " + (Date.parse(dfrom))/1000;
if(dto.length > 0 )
{
	if(timelimit.length > 0 )
	timelimit = timelimit +" AND " + " d.time <= '" + dto+"'";
	//timelimit = timelimit +" AND " + " d.time <= " + (Date.parse(dto))/1000 ;
	else
	timelimit = " d.time <= '" + dto +"'"
	//timelimit = " d.time <= " + (Date.parse(dto))/1000;
}
if(timelimit.length > 0 ) 
{
	timelimit = "("+ timelimit +")";
	if(strlike.length > 0 ) timelimit = " AND " + timelimit;
	
	tlimit2 = ""+timelimit
	tlimit2 =  tlimit2.replace(/d\./g,"ad.");
}
	allavg = "SELECT sum(ad.[Value])/sum(ad.[total]) as allavg FROM Data ad inner join dataheader ah on ad.dataid = ah.dataid where \n" +
	 " (ad.DataID IN "+
         "                     (SELECT         dataid "+
         "                       FROM              Data "+
         "                       WHERE           dataid = ad.dataid "+
         "                       GROUP BY   dataid)) "
	if(strlike.length > 0 )
	{
	allavg +=  "		AND("+ strlike.replace(/h\./g,"ah.")+") " + tlimit2;
	}
	//Response.Write(allavg);
	//Response.Write("<HR>");
		strSQL ="SELECT  ("+allavg+") as allavg,    h.Legend,   sum(d.[Value])/sum(d.[total]) AS avgValue,max(h.dataid) as dataid, sum(d.[total]) AS total,  ( select top 1 MachineName from [DataHeader] where [Legend] = h.Legend  ) as machinename " +
						" FROM             Data d INNER JOIN "+
						"                          DataHeader h ON d.DataID = h.DataID "+
						" WHERE        "+ strlike + timelimit+
						
						" GROUP BY  h.Legend "+
						" ORDER BY  avgValue"
//Response.write(timelimit);
//Response.write(strSQL);
		//Set the cursor type property of the record set to dynamic so we can naviagate through the record set
		//rsCommon.CursorType = 3
		//Query the database
		rsCommon.Open(strSQL, adoCon)
		%>
<script type='text/javascript' src='js/common.js'></script>
<script type='text/javascript' src='js/css.js'></script>
<script type='text/javascript' src='js/standardista-table-sorting.js'></script>


		<table width="100%" class='sortable'>
		<%
		if( rsCommon.EOF ){
		%>
		<tr>
			<td class="catBottom" colspan="2" align="center">		No Data Record . Try again Later....
		</td>
		</tr>
		<%
		}
		else
		{
			var allavg = 0+rsCommon("allavg");
			allavg = Math.round(1000*allavg )/1000;
			%>
			<thead>
			<tr>
				<th colspan="5"><%=gl[1]%></th>
			</tr>
			<tr>
				<th >Legend</th>
			<%if(viewAvailability=="y"){ 
				if( sort == "ut"){
			%>
				<th><a href="default.asp?s=av&g=<%=g%>"><font color=#FFA34F>Availability</font></a></th>
			<%
				}else
			%>
				<th>Availability</a></th>
			<%
					
			
			}%>
			<%if(viewTotal=="y"){%>
				<th>Total</th>
			<%}%>
			<%if(viewServer=="y"){%>
				<th>Server(Events)</th>
			<%}%>
			<%if(viewUptimes=="y"){
			
				if( sort == "av" || sort == ""){
			%>
			
				<th><a href="default.asp?s=ut&g=<%=g%>"><font color=#FFA34F>Uptimes(hrs)</font></a></th>
			<%
				}else
				{
			%>
				<th>Uptimes(hrs)</th>
			<%
				}
			}%>
				</tr>
			</thead>
			<%
			var top
			top = 0
			search = eval("/" + search + "/g");
			var machine
			var ut = new Array();
			var md = new Array();
			var mlist = new Array();
			var topdetail = "";
			var la = false;
			if(""+toplist == "NaN") {
			toplist=1000
			la = true
			}
			var im = 0 ;
			var il=0;
			var iml = 0 ;
			var machine = ""
				while (!rsCommon.EOF ) {
				var Legendname =new String(rsCommon("Legend"))
				
				Average = 0+rsCommon("avgValue")
				machine = ""+rsCommon("Legend");
				
				//Response.write(Legendname+"<BR>");
				if(/PingMachine.*/.test(rsCommon("Legend")))
				{
					machine = machine.replace(/PingMachine (.*)@.*$/, "$1");
				}
				if(/Ldsk AVAIL/.test(rsCommon("Legend")))
				{
					machine = machine.replace(/.*\\\\(.*)\\.*/, "$1");
				}
				if(/URL/.test(rsCommon("Legend")))
				{
					machine = machine.replace(/.*\{(.*)\}$/,"$1");
				}
				machine = machine.replace(/^\s+|\s+$/, '');
				
				if(machine != rsCommon("Legend"))
				{

				}else
				{
					machine = machine.replace(/.*@(.*)$/,"$1") //""+rsCommon("MachineName");
				}
				machine = machine.toUpperCase();
				
				dataid = 0+rsCommon("dataid") 
				total = 0+ rsCommon("total")		
				data["mlist"][data["mlist"].length++] = machine
				data["llist"][data["llist"].length++] =  Legendname
				if(data[machine] == null){
					data[machine] = new Array();
					//im++;
				}
				if(data[Legendname] ==null)
				{
					data[Legendname] = new Array();
					//il++;
				}
				
				data[Legendname]["Average"] = Average
				data[Legendname]["machine"] = machine
				data[Legendname]["dataid"] = dataid
				data[Legendname]["total"] = total
				if(data[machine]["Legend"] == null) data[machine]["Legend"] = new Array();
				data[machine]["Legend"][data[machine]["Legend"].length++] = Legendname
				//iml++;

				      //Move to the next record in the database
					   	rsCommon.MoveNext()
					
					//Loop back round   	
					}
			var machinelist = "";
			machinelist = "'" + data["mlist"].join("','") +"'";
			if(machinelist !="" && viewServer=="y")
			{
				//search it.
				//Intialise the ADO recordset object
				mrc = Server.CreateObject("ADODB.Recordset")

				sql = "SELECT count(*) as event,MachineName  FROM QDB.dbo.Event where MachineName IN ("+machinelist+") Group by MachineName"; 

				mrc.Open (sql, adoCon)
				while (!mrc.EOF ) {
					thism = ""+mrc("MachineName");
					thism = thism.toUpperCase();
					data[thism]["Event"] = 0 + mrc("event");
					
					//topdetail = topdetail.replace("<?"+mrc("MachineName")+"_Event?>","(" +mrc("event") +")")
					//".innerHTML  = )
					mrc.MoveNext();
				}
				mrc.close();
			}
			if(machinelist !=""  && viewUptimes=="y"){
				utrc = Server.CreateObject("ADODB.Recordset");
				upsql = "SELECT  adh.MachineName , (" +
						"SELECT   TOP 1 Value " +
						"from  Data  where dataid = max(adh.DataID ) " +
						"ORDER BY  [Time] DESC " +
						") as value " +
						" FROM DataHeader adh  " +
						" WHERE  " +
						"(adh.Legend LIKE '%Server Uptime%')  " +
						"AND ( " +
						"adh.MachineName IN ("+machinelist+") " +
						" )  " +
						"GROUP BY  " +
						"adh.MachineName  ORDER BY value"
				//Response.write(upsql)
				utrc.Open (upsql, adoCon);
				var iu = 0;
				data["uptime"] = new Array();
				while (!utrc.EOF ) {
					if(utrc("value") > 0 )
					{
						thism = ""+utrc("MachineName");
						thism = thism.toUpperCase();
						
					data["uptime"][iu] = thism ;
					//if(data[""+utrc("MachineName")] == null ) data[""+utrc("MachineName")] = new Array();
					data[thism]["uptime"] = 0 + utrc("value")
					iu++;
					//topdetail = topdetail.replace("<?"+utrc("MachineName")+"_Uptime?>",utrc("value") )
					//".innerHTML  = )
					}
					utrc.MoveNext();
				}

	
				utrc.close();
				utrc = null;					
			}
		if (sort == "ut"){
		
			top=0;
			if(la) toplist++
			
			for(j=0; j<data["uptime"].length; j++)
			{
				//get machine
				thism= data["uptime"][j];
				
				for( var x=0; x < data[thism]["Legend"].length; x++ )
				{
					thisl = data[thism]["Legend"][x];
					//thisl = 
					
					
				Average = data[thisl]["Average"];
				if(Average > 0)
				{
					Average  = Math.round(1000*Average)/1000;
					strAvg =  Average + "%"
					dataid = data[thisl]["dataid"];
					total = data[thisl]["total"];
					event = (""+data[thism]["event"] == "undefined") ? "" : data[thism]["event"]  
					uptime = (""+data[thism]["uptime"] == "undefined") ? "" : data[thism]["uptime"] 
					if (top % 2 == 0) 
						thisclass="row1"
					else
						thisclass="row3"
					Legendname = thisl.replace(search,replace);
					
					printMachine = thism.toUpperCase();				

					if(Average < warn ) {
						Legendname = "<font Color=red>"+Legendname +"</font>"
						strAvg = "<font Color=red>"+strAvg +"</font>"
					}
						topdetail+="						<tr>";
						topdetail+="						<td class="+thisclass+" ><span class=genmed>";
						topdetail+="											"+Legendname+"</span></td>";
									if(viewAvailability=="y"){
						topdetail+="								<td class="+thisclass+" align=right><span class=genmed>";
														if(Average != 100 ) {
						topdetail+="								<a href=\"javascript:void(0)\" onclick=\"popup('l.asp?d="+ dataid+ "&dfrom="+ dfrom +"&dto="+ dto +"','','800','500')\" class=nav>";									
							}

						topdetail+=								strAvg
														if(Average != 100) {
						topdetail+="								</a>";
														}
						topdetail+="								</span></td>";
									}
									if(viewTotal=="y"){
						topdetail+="								<td class="+thisclass+" align=\"right\"><span class=genmed>"+total+"</span></td>";
									}
									if(viewServer=="y"){
						topdetail+="								<td class="+ thisclass +" align=\"left\"><a href=\"javascript:void(0)\" onclick=\"popup('/netiq/avnetiq.asp?Computer="+ thism +"&submitAction=FilterEventsByComputer&s="+ strSQLServerName+"&db="+strSQLDBName+"','','1000','600')\" class=nav>";
						topdetail+=								printMachine +"  "+event+"</a></td>";
									}

									if(viewUptimes=="y"){
						topdetail+="								<td class="+thisclass +" align=right><span class=genmed>";
						topdetail+="								 " + uptime;
						topdetail+="								</span></td>";
									}

						topdetail+="			</tr>"	

					//Response.write(thisl)
					top++;
					if (top > toplist) x = data[thism]["Legend"].length //exit loop
					}//if
					
				}//for
				//get machine's legend
				//Response.write(data[thism]["Legend"])
				
				if (top > toplist) j = data["uptime"].length //exit loop
			}
		}
		else
		{
			top=0;
			for(j=0; j<data["llist"].length; j++)
			{
				thisl= data["llist"][j];
				thism = data[thisl]["machine"];
				
				Average = data[thisl]["Average"];
				if(Average > 0)
				{
					Average  = Math.round(1000*Average)/1000;
					strAvg =  Average + "%"
					dataid = data[thisl]["dataid"];
					total = data[thisl]["total"];
					event = (""+data[thism]["event"] == "undefined") ? "" : data[thism]["event"]  
					uptime = (""+data[thism]["uptime"] == "undefined") ? "" : data[thism]["uptime"] 
					if (top % 2 == 0) 
						thisclass="row1"
					else
						thisclass="row3"
					Legendname = thisl.replace(search,replace);
					
					printMachine = thism.toUpperCase();				

					if(Average < warn ) {
						Legendname = "<font Color=red>"+Legendname +"</font>"
						strAvg = "<font Color=red>"+strAvg +"</font>"
					}
						topdetail+="						<tr>";
						topdetail+="						<td class="+thisclass+" ><span class=genmed>";
						topdetail+="											"+Legendname+"</span></td>";
									if(viewAvailability=="y"){
						topdetail+="								<td class="+thisclass+" align=right><span class=genmed>";
														if(Average != 100 ) {
						topdetail+="								<a href=\"javascript:void(0)\" onclick=\"popup('l.asp?d="+ dataid+ "&dfrom="+ dfrom +"&dto="+ dto +"','','800','500')\" class=nav>";									
							}

						topdetail+=								strAvg
														if(Average != 100) {
						topdetail+="								</a>";
														}
						topdetail+="								</span></td>";
									}
									if(viewTotal=="y"){
						topdetail+="								<td class="+thisclass+" align=\"right\"><span class=genmed>"+total+"</span></td>";
									}
									if(viewServer=="y"){
						topdetail+="								<td class="+ thisclass +" align=\"left\"><a href=\"javascript:void(0)\" onclick=\"popup('/netiq/avnetiq.asp?Computer="+ thism +"&submitAction=FilterEventsByComputer&s="+ strSQLServerName+"&db="+strSQLDBName+"','','1000','600')\" class=nav>";
						topdetail+=								printMachine +"  "+event+"</a></td>";
									}

									if(viewUptimes=="y"){
						topdetail+="								<td class="+thisclass +" align=right><span class=genmed>";
						topdetail+="								 " + uptime;
						topdetail+="								</span></td>";
									}

						topdetail+="			</tr>"	

					//Response.write(thisl)
					top++;
					if (top > toplist) j = data["llist"].length //exit loop
				}

			}
		}
		%>
		<tbody>
		
		<%=topdetail%>
		</tbody>
			<%if(viewAvailability=="y"){%>
			<tfoot>
			<tr>
								<td class="catBottom" align=right><span class=gen>
											ALL </span></td>
								<td class="catBottom" align="right"><span class=gen><b>
								<%=allavg%> %</b></span>
								</td>
			<%if(viewTotal=="y"){%>
			<td class="catBottom" align="right"><span class=genmed> </span></td>
						<%}%>
			<%if(viewServer=="y"){%>
				<td class="catBottom" align="left"> </td>
						<%}%>
			<%if(viewUptimes=="y"){%>
								<td class="catBottom" align="left"> </td>
						
						<%}%>
						</tr>
			</tfoot>
			<%}%>
		<%

		}
		
		%>
		
		<%
			rsCommon.Close()
	}
	else
		grouplist = true;
	
}
else
grouplist = true;

if(grouplist)
{
var l = getlist()
%>
<table width="500">
	<tr>
		<th colspan="2" align="center">		No Group setting for "<%=g%>"....<BR>
		</th>
		</tr>
	<tr>
		<td colspan=2><a href="s.asp" target="YearlyReport" >IT Service KPI</a></td>
	</tr>
	<tr>
		<td class="row3" colspan=2 align="center">
		<a href="setting.asp" class="span">Setting Config Files.</a>
		
	</tr>
	<tr>
		<th>List of config files</th>
	</tr>
	<tr>
	<td class="row1" align="left">
	<%=l%>
	<%


}
%>
	</td>
	</tr>
	
</Table>