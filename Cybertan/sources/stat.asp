
<%
Response.contenttype="text/html;charset=Big5"

			var kslist ="";
			var ckslist = ""
			var alist = ""
			if(region != "")
			{
			kslist =  " AND ah.KPNAME LIKE '%"+region+"%'"
			ckslist =  " AND KPNAME LIKE '%"+region+"%'"
			alist = " WHERE KPNAME LIKE '%"+region+"%' "
			}
			var d = new Date()
			
			var lastmonth =d.getMonth()+1;
			var monthdata = new Object();
			
		%>
<script type='text/javascript' src='js/common.js'></script>
<script type='text/javascript' src='js/css.js'></script>

<h1>IT Service KPI <%=(region)? "for " + region : "" %></h1>
		<table width="100%" class='sortable'>
			<thead>
			<tr>
			<th>Month</th>
			<%	for(i = 0; i<13; i ++){
			//new Date(year, month, date[, hours[, minutes[, seconds[,ms]]]]) 
			//http://msdn2.microsoft.com/en-us/library/cd9w2te4.aspx
			
				var m = (lastmonth -i == 0 ) ? -12 :lastmonth -i;
				
				var thismonth = new Date(d.getYear(), m , 1)
				var vm= (thismonth.getMonth() ==0 ) ? 12 : thismonth.getMonth() ;
				
				monthdata[thismonth.getYear()+"-"+vm] = new Array();
				monthdata[thismonth.getYear()+"-"+vm]["slat5"] = new Array();	
				monthdata[thismonth.getYear()+"-"+vm]["unct5"] = new Array();					
			%>
			<td class="catHead" align=center><%=thismonth.getYear()+"/"+vm %></td>
			<%
			}
	%>
			
			</tr>
			</thead>


		<%

	
strSQL = "SELECT  " +
" (select count( distinct(legend))  from archivedataheader  "+
" where Legend LIKE 'PingMachine%' " + ckslist +"  ) as Total ,"+

"   SUM(ad.[Value]) / SUM(ad.[total]) AS thisavg , " +
"DateAdd(Month, DateDiff(Month, 0, ad.[time]), 0) as date ,max( datepart(mm, ad.time))as month  " +

"                                FROM              ArchiveDataDaily ad INNER JOIN " +
"                                                           archivedataheader ah ON ad.dataid = ah.dataid " +
"                                WHERE          (ad.DataID IN " +
"                                                               (SELECT         dataid " +
"                                                                 FROM              ArchiveDataDaily " +
"                                                                 WHERE          dataid = ad.dataid " +
"                                                                 GROUP BY   dataid)) " +
" AND  " +
" ah.Legend LIKE 'PingMachine%' " + kslist +
" Group by DateAdd(Month, DateDiff(Month, 0,  ad.[time]), 0) " +
" order by Month desc"

//Response.write(timelimit);
//Response.write(strSQL);
		//Set the cursor type property of the record set to dynamic so we can naviagate through the record set
		//rsCommon.CursorType = 3
		//Query the database
		rsCommon.Open(strSQL, adoCon)
		
		if(!rsCommon.EOF)
		{
%>
		<tr>
			<th align=left>&nbsp; <a href="/av/default.asp?g=PingAll" target="avReport"><font color="#FFA34F">Server</font></a> (<%=rsCommon("Total")%>)</th>
<%

		while( !rsCommon.EOF )
		{
			
			var thisavg = 0+rsCommon("thisavg");
			thisavg = Math.round(1000*thisavg )/1000;
			//rsCommon("date");
			var slam = new Date(rsCommon("date"));
			
			monthdata[slam.getYear()+"-"+ (slam.getMonth()+1)]["sla"] = thisavg;
			rsCommon.MoveNext();
		}
		
		%>
		<%	
		for(i = 0; i<13; i ++){
			//new Date(year, month, date[, hours[, minutes[, seconds[,ms]]]]) 
			//http://msdn2.microsoft.com/en-us/library/cd9w2te4.aspx
			
				var m = (lastmonth -i == 0 ) ? -12 :lastmonth -i;
				
				var thismonth = new Date(d.getYear(), m , 1)
				var vm= (thismonth.getMonth() ==0 ) ? 12 : thismonth.getMonth() ;

				if ((thismonth.getYear() >= 2007 && thismonth.getMonth() > 5) ){

				if(monthdata[thismonth.getYear()+"-"+vm]["sla"] != null ){
				
				thisavg = monthdata[thismonth.getYear()+"-"+vm]["sla"]
				thisavg = (thisavg < sla ) ? "<font color=red>"+thisavg+"</font>": thisavg;
			%>
			<td class="" align=right><span class="gensmall"><%=thisavg %> %</span></td>
			<%
				}
				}
			}
			%>

			
		</tr>

		<%}%>

		
		<%
		
		uncrc = Server.CreateObject("ADODB.Recordset");
		
strSQL = "SELECT  " +
" (select count( distinct(legend))  from archivedataheader  "+
" where (KPNAME LIKE '%UNC_Check%') AND ( Legend LIKE 'Ldsk AVAIL%') " + ckslist +"  ) as Total ,"+
"   SUM(ad.[Value]) / SUM(ad.[total]) AS thisavg , " +
"DateAdd(Month, DateDiff(Month, 0, ad.[time]), 0) as date ,max( datepart(mm, ad.time))as month  " +

"                                FROM              ArchiveDataDaily ad INNER JOIN " +
"                                                           archivedataheader ah ON ad.dataid = ah.dataid " +
"                                WHERE          (ad.DataID IN " +
"                                                               (SELECT         dataid " +
"                                                                 FROM              ArchiveDataDaily " +
"                                                                 WHERE          dataid = ad.dataid " +
"                                                                 GROUP BY   dataid)) " +
" AND  " +
" ((ah.KPNAME LIKE '%UNC_Check%') AND ( ah.Legend LIKE 'Ldsk AVAIL%')) " +kslist +
" Group by DateAdd(Month, DateDiff(Month, 0,  ad.[time]), 0) " +
" order by Month desc"

//Response.write(timelimit);
//Response.write(strSQL);
		//Set the cursor type property of the record set to dynamic so we can naviagate through the record set
		//rsCommon.CursorType = 3
		//Query the database
		uncrc.Open(strSQL, adoCon)
		if( !uncrc.EOF ){
%>
		<tr><th align=left>&nbsp; <a href="/av/default.asp?g=unc_check_all" target="avReport"><font color="#FFA34F">File Share</font></a> (<%=uncrc("Total")%>)</th>
<%
	
		while( !uncrc.EOF )
		{
			
			var thisavg = 0+uncrc("thisavg");
			thisavg = Math.round(1000*thisavg )/1000;
			//rsCommon("date");
			var slam = new Date(uncrc("date"));
			
			monthdata[slam.getYear()+"-"+ (slam.getMonth()+1)]["unc"] = thisavg;
			uncrc.MoveNext();
		}
		
		%>
		<%	
		for(i = 0; i<13; i ++){
			//new Date(year, month, date[, hours[, minutes[, seconds[,ms]]]]) 
			//http://msdn2.microsoft.com/en-us/library/cd9w2te4.aspx
			
				var m = (lastmonth -i == 0 ) ? -12 :lastmonth -i;
				
				var thismonth = new Date(d.getYear(), m , 1)
				var vm= (thismonth.getMonth() ==0 ) ? 12 : thismonth.getMonth() ;
				
				if(monthdata[thismonth.getYear()+"-"+vm]["unc"] != null){
				thisavg = monthdata[thismonth.getYear()+"-"+vm]["unc"]
				thisavg = (thisavg < sla ) ? "<font color=red>"+thisavg+"</font>": thisavg;
			%>
			<td class="" align=right><span class="gensmall"><%=thisavg %> %</span></td>
			<%
				}
			}
			%>

			</tr>
		<%}%>

		

		<%
		webrc = Server.CreateObject("ADODB.Recordset");
		
strSQL = "SELECT  " +
" (select count( distinct(legend))  from archivedataheader  "+
" where Legend LIKE 'Availability%'  " + ckslist +" ) as Total ,"+
"   SUM(ad.[Value]) / SUM(ad.[total]) AS thisavg , " +
"DateAdd(Month, DateDiff(Month, 0, ad.[time]), 0) as date ,max( datepart(mm, ad.time))as month  " +

"                                FROM              ArchiveDataDaily ad INNER JOIN " +
"                                                           archivedataheader ah ON ad.dataid = ah.dataid " +
"                                WHERE          (ad.DataID IN " +
"                                                               (SELECT         dataid " +
"                                                                 FROM              ArchiveDataDaily " +
"                                                                 WHERE          dataid = ad.dataid " +
"                                                                 GROUP BY   dataid)) " +
" AND  " +
" (ah.Legend LIKE 'Availability%' ) " + kslist +
" Group by DateAdd(Month, DateDiff(Month, 0,  ad.[time]), 0) " +
" order by Month desc"

//Response.write(timelimit);
//Response.write(strSQL);
		//Set the cursor type property of the record set to dynamic so we can naviagate through the record set
		//rsCommon.CursorType = 3
		//Query the database
		webrc.Open(strSQL, adoCon)
		if( !webrc.EOF ){
		
%>
		<tr><th align=left >&nbsp; <a href="/av/default.asp?g=web_check_all" target="avReport"><font color="#FFA34F">Web</font></a> (<%=webrc("Total")%>)</th>
<%
		
		while( !webrc.EOF )
		{
			
			var thisavg = 0+webrc("thisavg");
			thisavg = Math.round(1000*thisavg )/1000;
			//rsCommon("date");
			var slam = new Date(webrc("date"));
			
			monthdata[slam.getYear()+"-"+ (slam.getMonth()+1)]["web"] = thisavg;
			webrc.MoveNext();
		}
		
		%>
		<%	
		for(i = 0; i<13; i ++){
			//new Date(year, month, date[, hours[, minutes[, seconds[,ms]]]]) 
			//http://msdn2.microsoft.com/en-us/library/cd9w2te4.aspx
			
				var m = (lastmonth -i == 0 ) ? -12 :lastmonth -i;
				
				var thismonth = new Date(d.getYear(), m , 1)
				var vm= (thismonth.getMonth() ==0 ) ? 12 : thismonth.getMonth() ;
				
				if(monthdata[thismonth.getYear()+"-"+vm]["web"] != null){
				thisavg = monthdata[thismonth.getYear()+"-"+vm]["web"]
				thisavg = (thisavg < sla ) ? "<font color=red>"+thisavg+"</font>": thisavg;
			%>
			<td class="" align=right><span class="gensmall"><%=thisavg %> %</span></td>
			<%
				}
			}
			%>
			
		</tr>
		<%}%>
	

		<%
	
		
		cpurc = Server.CreateObject("ADODB.Recordset");
		
strSQL = "SELECT  " +
" (select count( distinct(MachineName) )  from dataheader  "+ alist +
" ) as Total ,"+
"   SUM(ad.[Value]) / SUM(ad.[total]) AS thisavg , " +
"DateAdd(Month, DateDiff(Month, 0, ad.[time]), 0) as date ,max( datepart(mm, ad.time))as month  " +

"                                FROM              ArchiveDataDaily ad INNER JOIN " +
"                                                           archivedataheader ah ON ad.dataid = ah.dataid " +
"                                WHERE          (ad.DataID IN " +
"                                                               (SELECT         dataid " +
"                                                                 FROM              ArchiveDataDaily " +
"                                                                 WHERE          dataid = ad.dataid " +
"                                                                 GROUP BY   dataid)) " +
" AND  " +
" (ah.Legend LIKE 'PROCESSOR Utilization - Overall CPU%' ) " + kslist +
" Group by DateAdd(Month, DateDiff(Month, 0,  ad.[time]), 0) " +
" order by Month desc"

//Response.write(timelimit);
//Response.write(strSQL);
		//Set the cursor type property of the record set to dynamic so we can naviagate through the record set
		//rsCommon.CursorType = 3
		//Query the database
		cpurc.Open(strSQL, adoCon)
		if( !cpurc.EOF ){
%>
			<tr><th align=left>&nbsp; CPU(<%=cpurc("Total")%>)</th>

<%
	
		while( !cpurc.EOF )
		{
			
			var thisavg = 0+cpurc("thisavg");
			thisavg = Math.round(1000*thisavg )/1000;
			//rsCommon("date");
			var slam = new Date(cpurc("date"));
			
			monthdata[slam.getYear()+"-"+ (slam.getMonth()+1)]["cpu"] = thisavg;
			cpurc.MoveNext();
		}
		
		%>
		<%	
		for(i = 0; i<13; i ++){
			//new Date(year, month, date[, hours[, minutes[, seconds[,ms]]]]) 
			//http://msdn2.microsoft.com/en-us/library/cd9w2te4.aspx
			
				var m = (lastmonth -i == 0 ) ? -12 :lastmonth -i;
				
				var thismonth = new Date(d.getYear(), m , 1)
				var vm= (thismonth.getMonth() ==0 ) ? 12 : thismonth.getMonth() ;
		if ((thismonth.getYear() >= 2007 && thismonth.getMonth() > 5) ){		
				if(monthdata[thismonth.getYear()+"-"+vm]["cpu"] != null){
				thisavg = monthdata[thismonth.getYear()+"-"+vm]["cpu"]

///AMReports/Report/TopXlist(M)-CPU-Static-2007-8/default.htm1.htm

				thisavg = (thisavg > cpusla) ? "<font color=red>"+thisavg+"</font>": thisavg;
				
				if(i > 0)
				thisurl = "<a href=\"/AMReports/Report/TopXlist(M)-CPU-Static-"+ thismonth.getYear() +"-"+vm +"/default.htm1.htm\" target=\"NetiqReport\">";
				else
				thisurl = ""
			%>
			<td class="" align=right><%=thisurl%><span class="gensmall"><%=thisavg %></a> %</span></td>
			<%
				}
			}
			}
			%>
			
		</tr>
		<%}%>
		


		<%
		memrc = Server.CreateObject("ADODB.Recordset");
		
strSQL = "SELECT  " +
" (select count( distinct(MachineName))  from dataheader  "+ alist +
" ) as Total ,"+
"   SUM(ad.[Value]) / SUM(ad.[total]) AS thisavg , " +
"DateAdd(Month, DateDiff(Month, 0, ad.[time]), 0) as date ,max( datepart(mm, ad.time))as month  " +

"                                FROM              ArchiveDataDaily ad INNER JOIN " +
"                                                           archivedataheader ah ON ad.dataid = ah.dataid " +
"                                WHERE          (ad.DataID IN " +
"                                                               (SELECT         dataid " +
"                                                                 FROM              ArchiveDataDaily " +
"                                                                 WHERE          dataid = ad.dataid " +
"                                                                 GROUP BY   dataid)) " +
" AND  " +
" (ah.Legend LIKE 'MemPhysUsage%' ) " + kslist +
" Group by DateAdd(Month, DateDiff(Month, 0,  ad.[time]), 0) " +
" order by Month desc"

//Response.write(timelimit);
//Response.write(strSQL);
		//Set the cursor type property of the record set to dynamic so we can naviagate through the record set
		//rsCommon.CursorType = 3
		//Query the database
		memrc.Open(strSQL, adoCon)
		if( !memrc.EOF ){
%>
		<tr><th align=left>&nbsp; Memory(<%=memrc("Total")%>)</th>
<%	
		
		while( !memrc.EOF )
		{
			
			var thisavg = 0+memrc("thisavg");
			thisavg = Math.round(1000*thisavg )/1000;
			//rsCommon("date");
			var slam = new Date(memrc("date"));
			
			monthdata[slam.getYear()+"-"+ (slam.getMonth()+1)]["mem"] = thisavg;
			memrc.MoveNext();
		}
		
		%>
		<%	
		for(i = 0; i<13; i ++){
			//new Date(year, month, date[, hours[, minutes[, seconds[,ms]]]]) 
			//http://msdn2.microsoft.com/en-us/library/cd9w2te4.aspx
			
				var m = (lastmonth -i == 0 ) ? -12 :lastmonth -i;
				
				var thismonth = new Date(d.getYear(), m , 1)
				var vm= (thismonth.getMonth() ==0 ) ? 12 : thismonth.getMonth() ;
			if ((thismonth.getYear() >= 2007 && thismonth.getMonth() > 5) ){	
				if(monthdata[thismonth.getYear()+"-"+vm]["mem"] != null){
				thisavg = monthdata[thismonth.getYear()+"-"+vm]["mem"]
				thisavg = (thisavg > memsla) ? "<font color=red>"+thisavg+"</font>": thisavg;
///AMReports/Report/TopXlist(M)-Mem-Static-2007-8/default.htm1.htm
				if(i > 0)
				thisurl = "<a href=\"/AMReports/Report/TopXlist(M)-Mem-Static-"+ thismonth.getYear() +"-"+vm +"/default.htm1.htm\" target=\"NetiqReport\">";
				else
				thisurl = ""
			%>
			<td class="" align=right><%=thisurl%>
			
			<span class="gensmall"><%=thisavg %></a> %</span></td>
			<%
				}
			  }
			}
			%>
		</tr>
		<%}%>
		

		<%
		diskrc = Server.CreateObject("ADODB.Recordset");
		
strSQL = "SELECT  " +
" (select count( distinct(MachineName))  from dataheader  "+ alist +
"  ) as Total ,"+
"   SUM(ad.[Value]) / SUM(ad.[total]) AS thisavg , " +
"DateAdd(Month, DateDiff(Month, 0, ad.[time]), 0) as date ,max( datepart(mm, ad.time))as month  " +

"                                FROM              ArchiveDataDaily ad INNER JOIN " +
"                                                           archivedataheader ah ON ad.dataid = ah.dataid " +
"                                WHERE          (ad.DataID IN " +
"                                                               (SELECT         dataid " +
"                                                                 FROM              ArchiveDataDaily " +
"                                                                 WHERE          dataid = ad.dataid " +
"                                                                 GROUP BY   dataid)) " +
" AND  " +
" (ah.Legend LIKE 'Ldsk: %:USED%' ) " + kslist +
" Group by DateAdd(Month, DateDiff(Month, 0,  ad.[time]), 0) " +
" order by Month desc"

//Response.write(timelimit);
//Response.write(strSQL);
		//Set the cursor type property of the record set to dynamic so we can naviagate through the record set
		//rsCommon.CursorType = 3
		//Query the database
		diskrc.Open(strSQL, adoCon)
		if( !diskrc.EOF ){
%>
		<tr><th align=left>&nbsp; Disk(<%=diskrc("Total")%>)</th>

<%		

		
		while( !diskrc.EOF )
		{
			
			var thisavg = 0+diskrc("thisavg");
			thisavg = Math.round(1000*thisavg )/1000;
			//rsCommon("date");
			var slam = new Date(diskrc("date"));
			
			monthdata[slam.getYear()+"-"+ (slam.getMonth()+1)]["disk"] = thisavg;
			diskrc.MoveNext();
		}
		
		%>
		<%	
		for(i = 0; i<13; i ++){
			//new Date(year, month, date[, hours[, minutes[, seconds[,ms]]]]) 
			//http://msdn2.microsoft.com/en-us/library/cd9w2te4.aspx
			
				var m = (lastmonth -i == 0 ) ? -12 :lastmonth -i;
				
				var thismonth = new Date(d.getYear(), m , 1)
				var vm= (thismonth.getMonth() ==0 ) ? 12 : thismonth.getMonth() ;
				if ((thismonth.getYear() >= 2007 && thismonth.getMonth() > 5) ){
				if(monthdata[thismonth.getYear()+"-"+vm]["disk"] != null){
				thisavg = monthdata[thismonth.getYear()+"-"+vm]["disk"]
				thisavg = (thisavg > disksla) ? "<font color=red>"+thisavg+"</font>": thisavg;
///AMReports/Report/TopXlist(M)-Disk-Static-2007-8/default.htm1.htm
				if(i > 0)
				thisurl = "<a href=\"/AMReports/Report/TopXlist(M)-Disk-Static-"+ thismonth.getYear() +"-"+vm +"/default.htm1.htm\" target=\"NetiqReport\">";
				else
				thisurl = ""			%>
			<td class="" align=right><span class="gensmall"><%=thisurl%><%=thisavg %></a> %</span></td>
			<%
				}
			   }
			}
			%>
	</tr>
	<%}%>
	
</Table>
<BR />



		<%
		slat5rc = Server.CreateObject("ADODB.Recordset");
		
strSQL = "SELECT         (SELECT         SUM(ad1.[Value]) / SUM(ad1.[total]) "
+"                           FROM              ArchiveDataDaily ad1 INNER JOIN "
+"                                                      archivedataheader ah1 ON ad1.dataid = ah1.dataid "
+"                           WHERE          (ad1.DataID IN "
+"                                                          (SELECT         dataid "
+"                                                            FROM              ArchiveDataDaily "
+"                                                            WHERE          dataid = ad1.dataid "
+"                                                            GROUP BY   dataid)) AND ah1.Legend  =ah.Legend) AS allavg,  "
+"                          SUM(ad.[Value]) / SUM(ad.Total) AS thisavg, DATEADD([Month],  "
+"                          DATEDIFF([Month], 0, ad.[Time]), 0) AS [Month], ah.Legend "
+" FROM             ArchiveDataDaily ad INNER JOIN "
+"                          ArchiveDataHeader ah ON ad.DataID = ah.DataID "
+" WHERE         (ad.DataID IN "
+"                              (SELECT         dataid "
+"                                FROM              ArchiveDataDaily "
+"                                WHERE          dataid = ad.dataid "
+"                                GROUP BY   dataid)) AND (ah.Legend LIKE 'PingMachine%') " + kslist 
+" GROUP BY  DATEADD([Month], DATEDIFF([Month], 0, ad.[Time]), 0), ah.Legend "
+" ORDER BY  allavg, ah.Legend, [Month] "

//Response.write(strSQL)
		slat5rc.Open(strSQL, adoCon)
		var top = 0;
		if(!slat5rc.EOF)
		{
		%>
<HR>
<BR /><br>

<B>Server Availability Top5</B>
		<table width="100%" class='sortable'>
			<thead>
			<tr>
			<th>Month</th>
			<%	for(i = 0; i<13; i ++){
			//new Date(year, month, date[, hours[, minutes[, seconds[,ms]]]]) 
			//http://msdn2.microsoft.com/en-us/library/cd9w2te4.aspx
			
				var m = (lastmonth -i == 0 ) ? -12 :lastmonth -i;
				
				var thismonth = new Date(d.getYear(), m , 1)
				var vm= (thismonth.getMonth() ==0 ) ? 12 : thismonth.getMonth() ;
				
				monthdata[thismonth.getYear()+"-"+vm] = new Array();
				var thisyear = ""+thismonth.getYear();
				thisyear = thisyear.substr(2);				
			%>
			<td class="catHead" align=center><%=thisyear+"/"+vm %></td>
			<%
			}
			%>
			
			</tr>
			</thead>
		<tr>
		<tr>
		<%
		
		while( !slat5rc.EOF && top <6 )
		{
			var allavg = 0+slat5rc("allavg");
			allavg = Math.round(1000*allavg )/1000;
			
			var thisavg = 0+slat5rc("thisavg");
			thisavg = Math.round(100*thisavg )/100;

			var slam = new Date(slat5rc("Month"));

			if(monthdata["slat5"] == null)
			{
				monthdata["slat5"] = new Array()
			}
			if(monthdata["slat5uptime"] == null)
			{
				monthdata["slat5uptime"] = new Array()
			}
			machine = ""+slat5rc("Legend")
			machine = machine.replace(/PingMachine (.*)$/, "$1");
			if( monthdata[slam.getYear()+"-"+ (slam.getMonth()+1)]["slat5"] == null)
				monthdata[slam.getYear()+"-"+ (slam.getMonth()+1)]["slat5"] = new Array();
			if(allavg > 0 ){
				if( monthdata["slat5"][top-1] != machine)
				{
				monthdata["slat5"][top] = machine
				top++;
				}
			}			
			monthdata[slam.getYear()+"-"+ (slam.getMonth()+1)]["slat5"][machine] = thisavg;
			monthdata["slat5"][machine] = allavg;
			monthdata["slat5uptime"][machine] = -1;
			//Response.write(slat5rc("Legend"));
			slat5rc.MoveNext();
		}


			var machinelist = "";
		machinelist = "'" + monthdata["slat5"].join("','") +"'";
			
		
				utrc = Server.CreateObject("ADODB.Recordset");
				upsql = "SELECT  adh.MachineName , (" +
						"SELECT   TOP 1 Value " +
						"from  Data  where dataid = max(adh.DataID ) " +
						"ORDER BY  [Time] DESC " +
						") as value " +
						" FROM ArchiveDataHeader adh  " +
						" WHERE  " +
						"(adh.Legend LIKE '%Server Uptime%')  " +
						"AND ( " +
						"adh.MachineName IN ("+machinelist+") " +
						" )  " +
						"GROUP BY  " +
						"adh.MachineName "
				
				utrc.Open (upsql, adoCon);
				while (!utrc.EOF ) {
					//if(utrc("value") > 0 )
											thism = ""+utrc("MachineName");
						thism = thism.toUpperCase()
						
						monthdata["slat5uptime"][thism] = 0+utrc("value");
						//Response.write(utrc("MachineName") +"<BR>");
					utrc.MoveNext();
				}

	
				utrc.close();
				utrc = null;				
		%>
		<%	
		var thisuptime
		for( x = 0 ; x < 5; x++){ 
		var thismachine = monthdata["slat5"][x];
		if(thismachine)
		{
		var allavg = monthdata["slat5"][thismachine]
		allavg = (monthdata["slat5"][thismachine] < sla ) ? "<font color=red>" + allavg +"</font>" : allavg;
		if(monthdata["slat5uptime"][thismachine.toUpperCase()] > -1)
			thisuptime = "(" +monthdata["slat5uptime"][thismachine.toUpperCase()] + " hrs)";
		else
			thisuptime = "";
		%>
			<td class="catLeft"><span class="gensmall"> <%=thismachine%> (<%=allavg%>%)<%=thisuptime%></span></td>
		<%
			for(i = 0; i<13; i++){
				//new Date(year, month, date[, hours[, minutes[, seconds[,ms]]]]) 
				//http://msdn2.microsoft.com/en-us/library/cd9w2te4.aspx
				
					var m = (lastmonth -i == 0 ) ? -12 :lastmonth -i;
					
					var thismonth = new Date(d.getYear(), m , 1)
					var vm= (thismonth.getMonth() ==0 ) ? 12 : thismonth.getMonth() ;
					
					if(monthdata[thismonth.getYear()+"-"+vm]["slat5"] != null){
					thisavg = monthdata[thismonth.getYear()+"-"+vm]["slat5"][thismachine]
					thisavg = (thisavg < sla ) ? "<font color=red>"+thisavg+" </font>": thisavg;
					if(""+thisavg == "undefined") thisavg="NA"
				%>
				<td class="" align=right><span class="gensmall"><%=thisavg %> %</span></td>
				<%
					}
				}
				%>
				</tr>
				<%
		}
		}
			%>
			



		</tr>
</table>

<BR />
<%}%>



		<%
		unc5rc = Server.CreateObject("ADODB.Recordset");
		
strSQL = "SELECT         (SELECT         SUM(ad1.[Value]) / SUM(ad1.[total]) "
+"                           FROM              ArchiveDataDaily ad1 INNER JOIN "
+"                                                      archivedataheader ah1 ON ad1.dataid = ah1.dataid "
+"                           WHERE          (ad1.DataID IN "
+"                                                          (SELECT         dataid "
+"                                                            FROM              ArchiveDataDaily "
+"                                                            WHERE          dataid = ad1.dataid "
+"                                                            GROUP BY   dataid)) AND ah1.Legend = ah.legend) AS allavg,  "
+"                          SUM(ad.[Value]) / SUM(ad.Total) AS thisavg, DATEADD([Month],  "
+"                          DATEDIFF([Month], 0, ad.[Time]), 0) AS [Month], ah.Legend "
+" FROM             ArchiveDataDaily ad INNER JOIN "
+"                          ArchiveDataHeader ah ON ad.DataID = ah.DataID "
+" WHERE         (ad.DataID IN "
+"                              (SELECT         dataid "
+"                                FROM              ArchiveDataDaily "
+"                                WHERE          dataid = ad.dataid "
+"                                GROUP BY   dataid)) AND ((ah.KPNAME LIKE '%UNC_Check%') AND ( ah.Legend LIKE 'Ldsk AVAIL%')) "+ kslist 
+" GROUP BY  DATEADD([Month], DATEDIFF([Month], 0, ad.[Time]), 0), ah.Legend "
+" ORDER BY  allavg, ah.Legend, [Month] "

		unc5rc.Open(strSQL, adoCon)
		var top = 0;
		if(!unc5rc.EOF)
		{
%>
<HR>
<BR />
<B>File Share Availability Top5</B>
		<table width="100%" class='sortable'>
			<thead>
			<tr>
			<th>Month</th>
			<%	for(i = 0; i<13; i ++){
			//new Date(year, month, date[, hours[, minutes[, seconds[,ms]]]]) 
			//http://msdn2.microsoft.com/en-us/library/cd9w2te4.aspx
			
				var m = (lastmonth -i == 0 ) ? -12 :lastmonth -i;
				
				var thismonth = new Date(d.getYear(), m , 1)
				var vm= (thismonth.getMonth() ==0 ) ? 12 : thismonth.getMonth() ;
				
				monthdata[thismonth.getYear()+"-"+vm] = new Array();
				var thisyear = ""+thismonth.getYear();
				thisyear = thisyear.substr(2);
			%>
			<td class="catHead" align=center><%=thisyear +"/"+vm %></td>
			<%
			}
			%>
			
			</tr>
			</thead>
		<tr>
		<tr>
<%
		while( !unc5rc.EOF && top < 6 )
		{
			var allavg = 0+unc5rc("allavg");
			allavg = Math.round(1000*allavg )/1000;
			
			var thisavg = 0+unc5rc("thisavg");
			thisavg = Math.round(100*thisavg )/100;

			var slam = new Date(unc5rc("Month"));

			if(monthdata["unct5"] == null)
			{
				monthdata["unct5"] = new Array()
			}
			if(monthdata["unct5uptime"] == null)
			{
				monthdata["unct5uptime"] = new Array()
			}
			machine = ""+unc5rc("Legend")
			mname = ""+unc5rc("Legend")
			machine = machine.replace(/.*\\\\(.*)\\(.*)/, "$1\\$2");
			mname =  mname.replace(/.*\\\\(.*)\\(.*)/, "$1");
			if( monthdata[slam.getYear()+"-"+ (slam.getMonth()+1)]["unct5"] == null)
				monthdata[slam.getYear()+"-"+ (slam.getMonth()+1)]["unct5"] = new Array();
			if(allavg > 0 ){
				if( monthdata["unct5"][top-1] != machine)
				{
				monthdata["unct5"][top] = machine
				monthdata["unct5uptime"][top] = mname
				top++;
				}
			}			
			monthdata[slam.getYear()+"-"+ (slam.getMonth()+1)]["unct5"][machine] = thisavg;
			monthdata["unct5"][machine] = allavg;
			monthdata["unct5uptime"][mname] = -1;
			//Response.write(slat5rc("Legend"));
			unc5rc.MoveNext();
		}
			var machinelist = "";
			machinelist = "'" + monthdata["unct5uptime"].join("','") +"'";
			
		//Response.write(monthdata["unct5uptime"])
				utrc = Server.CreateObject("ADODB.Recordset");
				upsql = "SELECT  adh.MachineName , (" +
						"SELECT   TOP 1 Value " +
						"from  Data  where dataid = max(adh.DataID ) " +
						"ORDER BY  [Time] DESC " +
						") as value " +
						" FROM ArchiveDataHeader adh  " +
						" WHERE  " +
						"(adh.Legend LIKE '%Server Uptime%')  " +
						"AND ( " +
						"adh.MachineName IN ("+machinelist+") " +
						" )  " +
						"GROUP BY  " +
						"adh.MachineName "
				
				utrc.Open (upsql, adoCon);
				while (!utrc.EOF ) {
					//if(utrc("value") > 0 )
						thism = ""+utrc("MachineName");
						thism = thism.toUpperCase()
						monthdata["slat5uptime"][thism] = 0+utrc("value");
						//Response.write(utrc("MachineName") +":" +utrc("value")+"<BR>");
					utrc.MoveNext();
				}

	
				utrc.close();
				utrc = null;			
		%>
		<%	
		var thisuptime;
		for( x = 0 ; x < 5; x++){ 
		var thismachine = monthdata["unct5"][x];
		var thismname = monthdata["unct5uptime"][x];
		//Response.write(thismname)
		var allavg = monthdata["unct5"][thismachine]
		allavg = (monthdata["unct5"][thismachine] < sla ) ? "<font color=red>" + allavg +"</font>" : allavg;
		//Response.write(monthdata["unct5uptime"][thismname] );
		if(monthdata["unct5uptime"][thismname.toUpperCase()] > -1)
			thisuptime = "(" +monthdata["unct5uptime"][thismname.toUpperCase()] + " hrs)";
		else
			thisuptime = "";
		%>
			<td class="catLeft"><span class="gensmall"> <%=thismachine%> (<%=allavg%>%) <%=thisuptime%></span></td>
		<%
			for(i = 0; i<13; i++){
				//new Date(year, month, date[, hours[, minutes[, seconds[,ms]]]]) 
				//http://msdn2.microsoft.com/en-us/library/cd9w2te4.aspx
				
					var m = (lastmonth -i == 0 ) ? -12 :lastmonth -i;
					
					var thismonth = new Date(d.getYear(), m , 1)
					var vm= (thismonth.getMonth() ==0 ) ? 12 : thismonth.getMonth() ;
					
					if(monthdata[thismonth.getYear()+"-"+vm]["unct5"] != null){
					thisavg = monthdata[thismonth.getYear()+"-"+vm]["unct5"][thismachine]
					thisavg = (thisavg < sla ) ? "<font color=red>"+thisavg+"</font>": thisavg;
					if(""+thisavg == "undefined") thisavg="NA"
				%>
				<td class="" align=right><span class="gensmall"><%=thisavg %> %</span></td>
				<%
					}
				}
				%>
				</tr>
				<%
		}

			%>
			



		</tr>
</table>

<BR />


<%}%>



		<%
		web5rc = Server.CreateObject("ADODB.Recordset");
		
strSQL = "SELECT         (SELECT         SUM(ad1.[Value]) / SUM(ad1.[total]) "
+"                           FROM              ArchiveDataDaily ad1 INNER JOIN "
+"                                                      archivedataheader ah1 ON ad1.dataid = ah1.dataid "
+"                           WHERE          (ad1.DataID IN "
+"                                                          (SELECT         dataid "
+"                                                            FROM              ArchiveDataDaily "
+"                                                            WHERE          dataid = ad1.dataid "
+"                                                            GROUP BY   dataid)) AND ah1.Legend = ah.legend) AS allavg,  "
+"                          SUM(ad.[Value]) / SUM(ad.Total) AS thisavg, DATEADD([Month],  "
+"                          DATEDIFF([Month], 0, ad.[Time]), 0) AS [Month], ah.Legend "
+" FROM             ArchiveDataDaily ad INNER JOIN "
+"                          ArchiveDataHeader ah ON ad.DataID = ah.DataID "
+" WHERE         (ad.DataID IN "
+"                              (SELECT         dataid "
+"                                FROM              ArchiveDataDaily "
+"                                WHERE          dataid = ad.dataid "
+"                                GROUP BY   dataid)) AND (ah.Legend LIKE 'Availability%') "+ kslist 
+" GROUP BY  DATEADD([Month], DATEDIFF([Month], 0, ad.[Time]), 0), ah.Legend "
+" ORDER BY  allavg, ah.Legend, [Month] "

		web5rc.Open(strSQL, adoCon)
		var top = 0;
		
		if(!web5rc.EOF)
		{
	%>
<HR>

<BR />

<B>Web Availability Top5</B>
		<table width="100%" class='sortable'>
			<thead>
			<tr>
			<th>Month</th>
			<%	for(i = 0; i<13; i ++){
			//new Date(year, month, date[, hours[, minutes[, seconds[,ms]]]]) 
			//http://msdn2.microsoft.com/en-us/library/cd9w2te4.aspx
			
				var m = (lastmonth -i == 0 ) ? -12 :lastmonth -i;
				
				var thismonth = new Date(d.getYear(), m , 1)
				var vm= (thismonth.getMonth() ==0 ) ? 12 : thismonth.getMonth() ;
				
				monthdata[thismonth.getYear()+"-"+vm] = new Array();
				var thisyear = ""+thismonth.getYear();
				thisyear = thisyear.substr(2);
			%>
			<td class="catHead" align=center><%=thisyear+"/"+vm %></td>
			<%
			}
			%>
			
			</tr>
			</thead>
		<tr>
		<tr>
		<%
		while( !web5rc.EOF && top < 6 )
		{
			var allavg = 0+web5rc("allavg");
			allavg = Math.round(1000*allavg )/1000;
			
			var thisavg = 0+web5rc("thisavg");
			thisavg = Math.round(100*thisavg )/100;

			var slam = new Date(web5rc("Month"));

			if(monthdata["webt5"] == null)
			{
				monthdata["webt5"] = new Array()
			}
			if(monthdata["webt5uptime"] == null)
			{
				monthdata["webt5uptime"] = new Array()
			}
			machine = ""+web5rc("Legend")
			machine = machine.replace(/.*\{(.*)\}$/,"$1");
			if( monthdata[slam.getYear()+"-"+ (slam.getMonth()+1)]["webt5"] == null)
				monthdata[slam.getYear()+"-"+ (slam.getMonth()+1)]["webt5"] = new Array();
			if(allavg > 0 ){
				if( monthdata["webt5"][top-1] != machine)
				{
				monthdata["webt5"][top] = machine;
				top++;
				}
			}			
			monthdata[slam.getYear()+"-"+ (slam.getMonth()+1)]["webt5"][machine] = thisavg;
			monthdata["webt5"][machine] = allavg;
			//Response.write(slat5rc("Legend"));
			monthdata["webt5uptime"][machine] = -1;
			
			web5rc.MoveNext();
		}
		var machinelist = "";
		machinelist = "'" + monthdata["webt5"].join("','") +"'";
			
		
				utrc = Server.CreateObject("ADODB.Recordset");
				upsql = "SELECT  adh.MachineName , (" +
						"SELECT   TOP 1 Value " +
						"from  Data  where dataid = max(adh.DataID ) " +
						"ORDER BY  [Time] DESC " +
						") as value " +
						" FROM ArchiveDataHeader adh  " +
						" WHERE  " +
						"(adh.Legend LIKE '%Server Uptime%')  " +
						"AND ( " +
						"adh.MachineName IN ("+machinelist+") " +
						" )  " +
						"GROUP BY  " +
						"adh.MachineName "
				
				utrc.Open (upsql, adoCon);
				while (!utrc.EOF ) {
					//if(utrc("value") > 0 )
					
						monthdata["webt5uptime"][""+utrc("MachineName")] = 0+utrc("value");
						//Response.write(utrc("MachineName") +":"+utrc("value")+"<BR>");
					utrc.MoveNext();
				}

	
				utrc.close();
				utrc = null;			
		%>
		<%	
		for( x = 0 ; x < 5; x++){ 
		var thismachine = monthdata["webt5"][x];
		//thismachine = thismachine.toUpperCase();
		var allavg = monthdata["webt5"][thismachine]
		allavg = (monthdata["webt5"][thismachine] < sla ) ? "<font color=red>" + allavg +"</font>" : allavg;
		try{
		if(monthdata["webt5uptime"][thismachine.toUpperCase()] > -1)
			thisuptime = "(" +monthdata["webt5uptime"][thismachine.toUpperCase()] + " hrs)";
		else
			thisuptime = "";
			}
			catch(exception){
			
			}
		%>
		
			<td class="catLeft"><span class="gensmall"> <%=thismachine%> (<%=allavg%>%) <%=thisuptime%></span></td>
		<%
			for(i = 0; i<13; i++){
				//new Date(year, month, date[, hours[, minutes[, seconds[,ms]]]]) 
				//http://msdn2.microsoft.com/en-us/library/cd9w2te4.aspx
				
					var m = (lastmonth -i == 0 ) ? -12 :lastmonth -i;
					
					var thismonth = new Date(d.getYear(), m , 1)
					var vm= (thismonth.getMonth() ==0 ) ? 12 : thismonth.getMonth() ;
					
					if(monthdata[thismonth.getYear()+"-"+vm]["webt5"] != null){
					thisavg = monthdata[thismonth.getYear()+"-"+vm]["webt5"][thismachine]
					thisavg = (thisavg < sla ) ? "<font color=red>"+thisavg+"</font>": thisavg;
					if(""+thisavg == "undefined") thisavg="NA"

				%>
				<td class="" align=right><span class="gensmall"><%=thisavg %> %</span></td>
				<%
					}
				}
				%>
				</tr>
				<%
		}
			%>
			



		</tr>
</table>

<BR />
<%}%>
<HR>
<BR />
