<%
//Group
function print_group_status()
{

	glist = ""
	t = "<a name='top'></a><div align=center><Table width=98% >";
		for(var gID in data["gdata"])
		{
			gname = data["gdata"][gID]["gname"]
			glist += "<option value='"+gID+"_"+gname+"'>"+gname+"</option>\n" 
			t += "<tr><Th align=left colspan=10><a name='"+gID+"_"+gname+"' /> "+gname+" <input type=button onClick=refresh() value='Reload'></th></tr>\n";
			//t += "<tr><td class=catHead>KPIName</td><td class=catHead>From - To</td>\n"
			for(var kpiid in data["gdata"][gID]["kslist"])
			{
				kname = data["kpidata"][kpiid]["name"]
				kdfrom = data["kpidata"][kpiid]["dfrom"]
				kdto = data["kpidata"][kpiid]["dto"]
				kxmlfilter = getFilters(data["kpidata"][kpiid]["xmlfilter"])  
				kxmlfilter = kxmlfilter.replace(/ OR /g,"\nOR");
				kxmlfilter = kxmlfilter.replace(/ AND /g,"\nAND");
				t += "<tr><td  class=catHead><span class=genmed>KPI NAME : "+kname+"</span>"
				t += "</td></tr>\n";
				t += "<tr><td  class=row1>";
				t += "<BR /><span class=genmed>Date Filter: "+kdfrom+" - "+kdto+"</span>"
				t += "<BR /><span class=gensmall>Legend Filter: <BR /><textarea rows=3 cols=100>"+kxmlfilter +"</textarea></span>"
				t += "</td></tr>\n";
				t += "<tr><td colspan = 10>\n";
				t += "<div align=center><table align=center width =80% >\n"
				t += "<tr>\n"
					+"<td class=cat><span class=genmed>KSName</span></td> \n"
					+"<td class=cat><span class=genmed>Jobid</span></td> \n"
					+"<td class=cat><span class=genmed>Job Status</span></td> \n"
					+"<td class=cat><span class=genmed>JobUpdate</span></td> \n"
					+"<td class=cat><span class=genmed>Machine</span></td> \n"
					+"<td class=cat><span class=genmed>Machine Status</span></td> \n"
					+"<td class=cat><span class=genmed>Machine Update</span></td> \n"
					+" </tr>"
					var i = 0;
					for(var jobid in data["kpidata"][kpiid]["joblist"])
					{
					 c= "row3"
						thistime = new Date();
						//Response.write(jobid +"<BR>")
						if(jobid != "NA")
						{
						
						
						jtime = data["joblist"][jobid]["jtime"].format("mm/dd hhh:nn");
						if(datediff(thistime,data["joblist"][jobid]["jtime"]) > 3)
							jtime = "<font color=Red>"+jtime+"</font>";
						
						ksname = data["joblist"][jobid]["ksname"] 
						jstatus = getjstatus(data["joblist"][jobid]["status"])
						
						mname = data["joblist"][jobid]["mname"] 
						mtime = data["joblist"][jobid]["mtime"].format("mm/dd hhh:nn"); 
						if(datediff(thistime,data["joblist"][jobid]["mtime"]) > 3)
							mtime = "<font color=Red>"+mtime+"</font>";
						mstatus = getmstatus(data["joblist"][jobid]["mstatus"])
						jobidview = jobid
						}
						else
						{
							//no job 
							jobidview = dlast = jtime = ksname =jstatus =mname =mtime =mstatus =  "<span class=grey>NA</span>";
					
						}
						
						t += "<tr>\n"
							+"<td class="+c+"><span class=gensmall>"+ksname+"</span></td> \n"
							+"<td class="+c+"><span class=gensmall>"+jobidview+"</span></td> \n"
							+"<td class="+c+"><span class=gensmall>"+jstatus+"</span></td> \n"
							+"<td class="+c+"><span class=gensmall>"+jtime+"</span></td> \n"
							+"<td class="+c+"><span class=gensmall>"+mname+"</span></td> \n"
							+"<td class="+c+"><span class=gensmall>"+mstatus+"</span></td> \n"
							+"<td class="+c+"><span class=gensmall>"+mtime+"</span></td> \n"
							+" </tr>"
						t += "<tr><td></td><td colspan=10> <table width=90% >\n";
						t += "<tr><td class=cat><span class=genmed>Dataid</span></td> \n"
						+"<td class=cat><span class=genmed>Legend</span></td> \n"
							+"<td class=cat><span class=genmed>Kpi LastData</span></td> \n"
							+"<td class=cat><span class=genmed>LastData</span></td></tr> \n"

						i = 0
						for(var dataid in data["kpidata"][kpiid]["joblist"][jobid])
						{
						 if(i%2) c= "row2"
						 else c = "row1"
							legend = data["idlist"][dataid]["legend"]
							if(jobid != "NA")
							{
							dlast = data["idlist"][dataid]["dtime"].format("mm/dd hhh:nn");
							if(datediff(thistime,data["idlist"][dataid]["dtime"]) > 3)
							dlast = "<font color=Red>"+dlast+"</font>";
							}
							else dlast = "<span class=grey>NA</span>";
							//dataid = data["kpidata"][kpiid]["idlist"][id]
							kpilast = data["idlist"][dataid]["kpilasttime"].format("mm/dd");
							if(datediff(thistime,data["idlist"][dataid]["kpilasttime"]) > 24.1)
								kpilast = "<font color=Red>"+kpilast+"</font>";							
						 t+= "<tr><td class="+c+"><span class=gensmall>"+dataid+"</span></td> \n"
						 +"<td class="+c+"><span class=gensmall>"+legend+"</span></td> \n"
							+"<td class="+c+"><span class=gensmall>"+kpilast+"</span></td> \n"
							+"<td class="+c+"><span class=gensmall>"+dlast+"</span></td> \n"
						 t += "</tr>"
						i++;
						}
						t += "<tr><td colspan=4 class=cat /></tr></table></td></tr>";
					}
					
					
				t += "</table></div>\n";
				t += "</td></tr>\n";
			}
			var today = new Date();
			
				t += "<tr><td colspan=10 class= catBottom align=right><a href='#top'>Top</a> <input type=button onClick=refresh() value='Reload'> <span class=grey>@"+today.format('yyyy-mm-dd hhh:nn')+"</span></td></tr>"
			
		}
	t += "</table></div>";	
	glist = "<span class=genmed>Group list: </span><select onChange='window.location=\"#\"+this.value; return false'><option value='top'>Top</option>"+glist+"</select>"
	t = glist + t + glist
	Response.write(t);
}


function print_group_yearly()
{

dbd_print("print_group_yearly")
	if(error) return;
	get_monthlist(kpiurl);
rlist = "";
rtitle = ""
//rtitle += "<div align=center><div id='container' style='width:800px;height:300px;'></div></div>"
rtitle += "<table width='98%'>";
//var glabel = "";
var target= ""
	for(var gID in data["glist"])
	{
		dbd_print("gID: "+gID);
		dbd_print("gname:"+ data["glist"][gID])
		getGroup(gID,"monthly");
		thisgname = data["glist"][gID];
		if(data["gdata"][gID]["gtarget"])
			target = getTarget(data["gdata"][gID]["gtarget"],year);
		else
			target  = ""
		thistotalavg = data["gdata"][gID]["totalavg"];
		thisgunit = data["gdata"][gID]["gunit"];
		thistotalweight = 0+data["gdata"][gID]["totalweight"];
		label_color = data["gdata"][gID]["label_color"] ;
			thiscolor = getColor(label_color, thistotalavg)
			if(thiscolor ) {
				strtotalavg = "<font Color="+thiscolor+">"+numberformat(thistotalavg,2)+"</font>"
			}
			else
			{
				strtotalavg = numberformat(thistotalavg,2)
			}
			dbd_print("thistotalweight-" + thistotalweight)
		thismonthavg = 0; //reset 
//		graphic +="var d"+gID+" = [];\n";
//		glabel += "{data:d"+gID+", label:'"+thisgname+"'}, \n"
		rlist += "<tr>";

				
		rlist += "<th align=left>"
				+"<a href='"+kpiurl+"&g="+gID+"'>" + thisgname +"</a> </th>"
				+"<td align=right class=catRight><span class=genmed>"+target+"</span><span class=grey>"+thisgunit+"</span></td>"
				+"<td align=right class=catRight><span class=genmed>"+strtotalavg+"</span><span class=grey>"+thisgunit+"</span></td>"
		var mi = 0
		var xaxis = ""
		for (var m in data["mlist"])
		{
			xaxis += "["+mi+",'"+m.right(5)+"'],"
			thimyear = m.replace(/(.*?)\/.*/, "$1")
			thimmonth = m.replace(/.*\/(.*)/, "$1");
//		dbd_print("Print data for month-" + m)
			//get all kpi
			nodata = true;
			sumavg = 0
			strsumavg =""
			for(var kpiw in data["gdata"][gID]["kslist"])
			{

				thisweighting = data["gdata"][gID]["kslist"][kpiw]
				if(data["kpidata"][kpiw][m]!=null)
				{
					nodata = false;
					sumavg += data["kpidata"][kpiw][m] * thisweighting/thistotalweight
				}
			}
//			graphic +="d"+gID+".push( ["+mi+","+sumavg+"]); \n";
			if(!nodata){
			thiscolor = getColor(label_color, sumavg)
				if(thiscolor ) {
					strsumavg = "<font Color="+thiscolor+">"+numberformat(sumavg,2)+"</font>"
				}
				else
				{
					strsumavg = numberformat(sumavg,2)
				}
			}
			else
			{
				strsumavg = "<span class=grey>NA</span>";
			}
			rlist += "<td align=right>"
			if(sumavg > 0)
				rlist += "<a href='"+kpiurl+"&g="+gID+"&y="+thimyear+"&m="+thimmonth+"'>"
			rlist += "<span class=genmed>"
			rlist += strsumavg
			rlist += "</span><span class=grey>"+thisgunit+"</span>"
			if(sumavg > 0)
				rlist += "</a>";
				mi++;
		}
		rlist += "</tr>";
	}
/*	graphic += " var f = Flotr.draw( \n";
	graphic += " 	$('container'),[ \n";
	graphic += glabel										
	graphic +="	],{\n";
	graphic +="		legend:{\n";
	graphic +="			position: 'se', // => position the legend 'south-east'.\n";
	graphic +="			backgroundColor: '#D2E8FF' // => a light blue background color.\n";
	graphic +="		},\n";
	graphic +="		xaxis:{ \n ";
	graphic +="		ticks:["+ xaxis +"] \n"
	graphic +="		},\n";
	graphic +="	});\n";
	*/
	Response.write(rtitle);
	Response.write("<tr><th></th><th>Target</th><th>Avg.</th>"+mlist+"</tr>");
	Response.write(rlist);
	Response.write("<tr><td class=catBottom colspan=20></td></tr>");
	Response.write("</table>");


	
}

function print_group_monthly()
{
if(error) return;
dbd_print("print_group_monthly")
get_weeknolist();
get_weekdaylist();
rlist = "";
rtitle = "<h3>Montly report</h3><div align=center><table width='80%'>";
var target = ""
	for(var gID in data["glist"])
	{
		dbd_print("gID: "+gID);
		dbd_print("gname:"+ data["glist"][gID])
		getGroup(gID,"weekly");
		if(error) return;
		if(data["gdata"][gID]["gtarget"])
			target = getTarget(data["gdata"][gID]["gtarget"],year);
		else
			target  = ""
			thisgname = data["gdata"][gID]["gname"];
		thisgunit = data["gdata"][gID]["gunit"];
		thistotalavg = (data["gdata"][gID]["totalavg"])? data["gdata"][gID]["totalavg"] : 0;
		thistotalweight = 0+data["gdata"][gID]["totalweight"];
		label_color = data["gdata"][gID]["label_color"] ;
		thiscolor = getColor(label_color, thistotalavg)
		if(thiscolor ) {
			strtotalavg = "<font Color="+thiscolor+">"+numberformat(thistotalavg,2)+"</font>"
		}
		else
		{
			strtotalavg = numberformat(thistotalavg,2)
		}
			dbd_print("thistotalweight-" + thistotalweight)
		thismonthavg = 0; //reset 

		rlist += "<tr>";
		rlist += "<th align=left>"
				+"<a href='"+kpiurl+"&g="+gID+"'>" + thisgname +"</a> </th>"
				+"<td align=right class=catRight><span class=genmed>"+target+"</span><span class=grey>"+thisgunit+"</span></td>"
				+"<td align=right class=catRight><span class=genmed>"+strtotalavg+"</span><span class=grey>"+thisgunit+"</span></td>"
		for (var wno in data["weeklist"])
		{

//		dbd_print("Print data for month-" + m)
			//get all kpi
			nodata = true;
			sumavg = 0
			strsumavg =""
			for(var kpiw in data["gdata"][gID]["kslist"])
			{

				thisweighting = data["gdata"][gID]["kslist"][kpiw]
				if(data["kpidata"][kpiw] != null && data["kpidata"][kpiw]["weekno"] !=null)
				{
					if(data["kpidata"][kpiw]["weekno"][wno]!=null)
					{
						nodata = false;
						sumavg += data["kpidata"][kpiw]["weekno"][wno] * thisweighting/thistotalweight
					}
				}
			}
			if(!nodata){
				thiscolor = getColor(label_color, sumavg)
				if(thiscolor ) {
					strsumavg = "<font Color="+thiscolor+">"+numberformat(sumavg,2)+"</font>"
				}
				else
				{
					strsumavg = numberformat(sumavg,2)
				}
			}
			else
			{
				strsumavg = "<span class=grey>NA</span>";
			}
			rlist += "<td align=right><span class=genmed>"+strsumavg+"</span><span class=grey>"+thisgunit+"</span></td>";
		}
		rlist += "</tr>";
	}
	Response.write(rtitle);
	Response.write("<tr><th>"+y+"-"+ gsMonthNames[m-1] +"</th><th>Target</th><th>Avg.</th>"+ weeknolist + "</tr>");
	Response.write(rlist);
	Response.write("<tr><td class=catBottom colspan=10 align=right><span class=grey>By WeekNumber</span></td></tr></table></div><HR/><HR/>");
	
rlist = "";
rtitle = "<div align=center><table width='80%'>";
	for(var gID in data["glist"])
	{
		dbd_print("gID: "+gID);
		dbd_print("gname:"+ data["glist"][gID])
		if(error) return;
		thisgname = data["gdata"][gID]["gname"];
		if(data["gdata"][gID]["gtarget"])
			target = getTarget(data["gdata"][gID]["gtarget"],year);
		else
			target  = ""
			thistotalavg = (data["gdata"][gID]["totalavg"])? data["gdata"][gID]["totalavg"] : 0;
		thistotalweight = 0+data["gdata"][gID]["totalweight"];
		thisgunit = data["gdata"][gID]["gunit"];
		label_color = data["gdata"][gID]["label_color"] ;
		dbd_print("thistotalweight-" + thistotalweight)
		thismonthavg = 0; //reset 
		thiscolor = getColor(label_color, thistotalavg)
		if(thiscolor ) {
			strtotalavg = "<font Color="+thiscolor+">"+numberformat(thistotalavg,2)+"</font>"
		}
		else
		{
			strtotalavg = numberformat(thistotalavg,2)
		}
		rlist += "<tr>";
		rlist += "<th align=left>"
				+"<a href='"+kpiurl+"&g="+gID+"'>" + thisgname +"</a> </th>"
				+"<td align=right class=catRight><span class=genmed>"+target+"</span><span class=grey>"+thisgunit+"</span></td>"
				+"<td align=right class=catRight><span class=genmed>"+strtotalavg+"</span><span class=grey>"+thisgunit+"</span></td>"
		for (wd = 1; wd<=7; wd++)
		{

//dbd_print("Print data for month-" + m)
			//get all kpi
			nodata = true;
			sumavg = 0
			strsumavg =""
			for(var kpiw in data["gdata"][gID]["kslist"])
			{

				thisweighting = data["gdata"][gID]["kslist"][kpiw]
				if(data["kpidata"][kpiw] != null && data["kpidata"][kpiw]["weekday"] !=null)
				{
					if(data["kpidata"][kpiw]["weekday"][wd]!=null)
					{
						nodata = false;
						sumavg += data["kpidata"][kpiw]["weekday"][wd] * thisweighting/thistotalweight
					}
				}
			}
			if(!nodata){
				thiscolor = getColor(label_color, sumavg)
				if(thiscolor ) {
					strsumavg = "<font Color="+thiscolor+">"+numberformat(sumavg,2)+"</font>"
				}
				else
				{
					strsumavg = numberformat(sumavg,2)
				}
			}
			else
			{
				strsumavg = "<span class=grey>NA</span>";
			}
			rlist += "<td align=right><span class=genmed>"+strsumavg+"</span><span class=grey>"+thisgunit+"</span></td>";
		}
		rlist += "</tr>";
	}
	Response.write(rtitle);
	Response.write("<tr><th>"+y+"-"+ gsMonthNames[m-1] +"</th><th>Target</th><th>Avg.</th>"+ wdlist + "</tr>");
	Response.write(rlist);
	Response.write("<tr><td class=catBottom colspan=20 align=right><span class=grey>By WeekDay</span></td></tr></table></div>");
	
}


//KPI

function print_KPI_yearly()
{
dbd_print("print_KPI_yearly")
get_monthlist(kpiurl);
rlist = "";
		getGroup(gID,"monthly");
		thisgname = data["gdata"][gID]["gname"];
var target= ""
		if(data["gdata"][gID]["gtarget"])
			target = getTarget(data["gdata"][gID]["gtarget"],year);
		else
			target  = ""
		thistotalavg = data["gdata"][gID]["totalavg"];
doctitle = thisgname+" KPI Yearly Report"
rtitle = "<h1>"+thisgname+" KPI Yearly Report</h1>"
rtitle += "<table width='98%'>";


		thistotalweight = 0+data["gdata"][gID]["totalweight"];
		thisgunit = data["gdata"][gID]["gunit"];
		label_color = data["gdata"][gID]["label_color"] ;
		dbd_print("thistotalweight-" + thistotalweight)
		thismonthavg = 0; //reset 
			thiscolor = getColor(label_color, thistotalavg)
			if(thiscolor ) {
				strtotalavg = "<font Color="+thiscolor+">"+numberformat(thistotalavg,2)+"</font>"
			}
			else
			{
				strtotalavg = numberformat(thistotalavg,2)
			}
		rlist += "<tr>";
		rlist += "<th align=left>"+thisgname+"</th>"
				+"<td align=right class=catRight><span class=genmed>"+target+"<span><span class=grey>"+thisgunit+"</span></td>"
				+"<td align=right class=catRight><span class=genmed>"+strtotalavg+"</span><span class=grey>"+thisgunit+"</span></td>"
		rlist += "<td class=catRight align=right><span class=grey>["+thistotalweight+"]</span></td>\n"
		for (var m in data["mlist"])
		{
			thimyear = m.replace(/(.*?)\/.*/, "$1")
			thimmonth = m.replace(/.*\/(.*)/, "$1");
//		dbd_print("Print data for month-" + m)
			//get all kpi
			nodata = true;
			sumavg = 0
			strsumavg =""
			for(var kpiw in data["gdata"][gID]["kslist"])
			{
				thisweighting = data["gdata"][gID]["kslist"][kpiw]
				if(data["kpidata"][kpiw][m]!=null)
				{
					nodata = false;
					sumavg += data["kpidata"][kpiw][m] * thisweighting/thistotalweight
				}
			}
			if(!nodata){
				thiscolor = getColor(label_color, sumavg)
				if(thiscolor ) {
					strsumavg = "<font Color="+thiscolor+">"+numberformat(sumavg,2)+"</font>"
				}
				else
				{
					strsumavg = numberformat(sumavg,2)
				}
			}
			else
			{
				strsumavg = "<span class=grey>NA</span>";
			}
			
			rlist += "<td align=right class=catHead>"
			rlist += "<span class=genmed>"+strsumavg+"</span><span class=grey>"+thisgunit+"</span>"
			
			rlist += "</td>";
		}
		rlist += "</tr>";
		var kpilist = "";
		for(var kpiw in data["gdata"][gID]["kslist"])
		{
			thisweighting = data["gdata"][gID]["kslist"][kpiw]
			thisavg = data["kpidata"][kpiw]["totalavg"]
			thisdataid = data["kpidata"][kpiw]["dataid"]
			thisunit = data["kpidata"][kpiw]["unit"]
			thiscolor = getColor(data["kpidata"][kpiw]["label_color"] , thisavg)
				if(thiscolor ) {
					stravg = "<font Color="+thiscolor+">"+numberformat(thisavg,2)+"</font>"
				}
				else
				{
					stravg = numberformat(thisavg,2)
				}	

			//dbd_print("kpiw: "+kpiw)
			//dbd_print("data[kpidata]["+kpiw+"]: "+data["kpidata"][kpiw]["name"])
			kpilist += "<td class='catSides' align=right colspan=2><span class=genmed>"
					+"<a href='"+khiurl+"&k="+kpiw+"&g="+gID+"&gname="+thisgname+"' class=genmed>"+data["kpidata"][kpiw]["name"] +"</a></td>" 
			kpilist += "<td class=catSides align=right><span class=genmed>"+stravg +"</span><span class=grey>"+thisunit+"</span>"
					+"</span></td>\n";
			kpilist += "<td align = right class=catsides><span class=grey>["+thisweighting+""+thisunit+"]</span></td>\n";
			for (var m in data["mlist"])
			{
				if(data["kpidata"][kpiw][m]!=null)
				{
					val = data["kpidata"][kpiw][m] 
					thiscolor = getColor(data["kpidata"][kpiw]["label_color"] , val)
					if(thiscolor ) {
						strval = "<font Color="+thiscolor+">"+numberformat(val,2)+"</font>"
					}
					else
					{
						strval = numberformat(val,2)
					}	
				}
				else
				{
					strval = "<span class=grey>NA</span>"
				}
				kpilist += "<td align=right><span class=genmed>"+strval+"</span><span class=grey>"+thisunit+"</span></td>"
			}
			kpilist += "</tr>";
		}
	

	Response.write(rtitle);
	Response.write("<tr><th></th><th>Target</th><th>Avg.</th><th>Weight</th>" +mlist+"</tr>");
	Response.write(rlist);
	Response.write(kpilist);
	Response.write("<tr><td class=catBottom colspan=20></td></tr>");
	Response.write("</table><HR><HR>");
	
	//print bottom 5 khi
	var khilist = "";
	
	for(var kpiw in data["gdata"][gID]["kslist"])
	{
		dbd_print("kslist: " + kpiw)
			thisweighting = data["gdata"][gID]["kslist"][kpiw]
			thisavg = data["kpidata"][kpiw]["totalavg"]
			thislegendreplace = data["kpidata"][kpiw]["legend_replace"];
			thisunit = data["kpidata"][kpiw]["unit"];
			thiscolor = getColor(data["kpidata"][kpiw]["label_color"] , thisavg)
				if(thiscolor ) {
					stravg = "<font Color="+thiscolor+">"+numberformat(thisavg,2)+"</font>"
				}
				else
				{
					stravg = numberformat(thisavg,2)
				}	
		khilist += "<h3>"+ data["kpidata"][kpiw]["name"] +" Bottom 5 "+"("+stravg+""+thisunit+")</h3>"
		khilist += "<div align=center><table width = '80%'><tr><th></th><th>Avg.</th>"+mlist+"</tr>"
		khihead = "<tr><th align=left>"+data["kpidata"][kpiw]["name"] +"</th>";
		khihead += "<th align=right>"+stravg+""+thisunit+"</th>"
		var khidetail =""; //reset
			for (var m in data["mlist"])
			{
					if(data["kpidata"][kpiw][m]!=null)
					{
						val = data["kpidata"][kpiw][m] 
						thiscolor = getColor(data["kpidata"][kpiw]["label_color"] , val)
						if(thiscolor ) {
							strval = "<font Color="+thiscolor+">"+numberformat(val,2)+"</font>"
						}
						else
						{
							strval = numberformat(val,2)
						}	
					}
					else
					{
						strval = "<span class=grey>NA</span>"
					}
					khihead += "<td class=catHead align=right><span class=genmed>"+strval+"</span><span class=grey>"+thisunit+"</span></td>"

			}

		for(khii in data["kpidata"][kpiw]["llist"])
		{	//bottom 5
			if(khii < 5)
			{				
				thislegendID  = data["kpidata"][kpiw]["llist"][khii]
				khidetail += "<tr>"
				thislegendview = xmlReplace(thislegendreplace,'label',data["khidata"][thislegendID]["legend"]);
				thisdataid = data["khidata"][thislegendID]["dataid"];
				thiscolor = getColor(data["kpidata"][kpiw]["label_color"],data["khidata"][thislegendID]["Average"] )
				if(thiscolor ) {
					thisAverage = "<font Color="+thiscolor+">"+numberformat(data["khidata"][thislegendID]["Average"],2)+"</font>"
				}
				else
				{
					thisAverage = numberformat(data["khidata"][thislegendID]["Average"],2)
				}				
			if(data["khidata"][thislegendID]["Average"])
			{
			thisAverage ="<a href=\"javascript:void(0)\" onclick=\"popup('l.asp?d="+ thisdataid+"&k="+kpiw+"','','800','500')\" class=nav>"
				    + thisAverage
					+ "</a>"
			
			}
			
				khidetail += "<td class=catsides><span class=genmed>"+thislegendview+"</td>"
				khidetail += "<td class=catsides align=right><span class=genmed>"+thisAverage+"</span><span class=grey>"+thisunit+""+"</span></td>";

				dbd_print("kpi legendlist" + thislegendID)
				
				for (var m in data["mlist"])
				{
					thimyear = m.replace(/(.*?)\/.*/, "$1")
					thimmonth = m.replace(/.*\/(.*)/, "$1");
			
					if(data["khidata"][thislegendID]["mlist"][m]!=null)
					{
						val = data["khidata"][thislegendID]["mlist"][m]
						thiscolor = getColor(data["kpidata"][kpiw]["label_color"] , val)
						if(thiscolor ) {
							strval = "<font Color="+thiscolor+">"+numberformat(val,2)+"</font>"
						}
						else
						{
							strval = numberformat(val,2)
						}	

						strval ="<a href=\"javascript:void(0)\" onclick=\"popup('l.asp?d="+ thisdataid+"&k="+kpiw+"&y="+thimyear+"&m="+thimmonth+"','','800','500')\" class=nav>"
							    + strval
								+ "</a>"
					}
					else
					{
						strval = "<span class=grey>NA</span>"
					}

					khidetail+="<td align=right><span class=gensmall>"+strval+"</span><span class=grey>"+thisunit+"</span></td>"; 
				}
				khidetail += "</tr>"
			}
		}
		khihead += "<tr>";
		khilist += khihead;
		khilist += khidetail;
		khilist += "<tr><td class=catBottom colspan=20></td></tr>";
		khilist +="</table></div><HR>";
	}	

	
	Response.write(khilist);
}

function print_KPI_monthly()
{
if(error) return;
dbd_print("print_KPI_monthly")
get_weeknolist();
get_weekdaylist();
rlist = "";

		getGroup(gID,"weekly");
		if(error) return;
		dbd_print("gID: "+gID);
		dbd_print("gname:"+ data["glist"][gID])
		thisgname = data["gdata"][gID]["gname"];
		var target= ""
		if(data["gdata"][gID]["gtarget"])
			target = getTarget(data["gdata"][gID]["gtarget"],year);
		else
			target  = ""
			thisgunit = data["gdata"][gID]["gunit"];
dbd_print("y:"  + y)
		doctitle = thisgname+" KPI Report for "
			+y+"-"+gsMonthNames[thism]
rtitle = "<h1>"+thisgname+" KPI Report for "
			+y+"-"+gsMonthNames[thism]
			+"</h1>" 
rtitle += "<h3>Montly report</h3><div align=center><table width='80%'>";

		thistotalavg = (data["gdata"][gID]["totalavg"])? data["gdata"][gID]["totalavg"] : 0;
		thistotalweight = 0+data["gdata"][gID]["totalweight"];
		label_color = data["gdata"][gID]["label_color"] ;
			thiscolor = getColor(label_color, thistotalavg)
			if(thiscolor ) {
				strtotalavg = "<font Color="+thiscolor+">"+numberformat(thistotalavg,2)+"</font>"
			}
			else
			{
				strtotalavg = numberformat(thistotalavg,2)
			}
			dbd_print("thistotalweight-" + thistotalweight)
		thismonthavg = 0; //reset 
		rlist += "<tr>";
		rlist += "<th align=left>"
				+"<a href='kpi.asp?g="+gID+"'>" + thisgname +"</a></th> "
				+"<td class=cat align=right><span class=genmed>"+target+"</span><span class=grey>"+thisgunit+"</span>"+"</td>"
		rlist += "<td class=cat align=right><span class=grey>["+thistotalweight+""+thisgunit+"]</span></td>\n"
				+"<td class=cat align=right><span class=genmed>"+strtotalavg+"</span><span class=grey>"+thisgunit+"</span>"+"</td>"
		for (var wno in data["weeklist"])
		{

//		dbd_print("Print data for month-" + m)
			//get all kpi
			nodata = true;
			sumavg = 0
			strsumavg =""
			for(var kpiw in data["gdata"][gID]["kslist"])
			{

				thisweighting = data["gdata"][gID]["kslist"][kpiw]
				if(data["kpidata"][kpiw] != null && data["kpidata"][kpiw]["weekno"] !=null)
				{
					if(data["kpidata"][kpiw]["weekno"][wno]!=null)
					{
						nodata = false;
						sumavg += data["kpidata"][kpiw]["weekno"][wno] * thisweighting/thistotalweight
					}
				}
			}
			if(!nodata){
				thiscolor = getColor(label_color, sumavg)
				if(thiscolor ) {
					strsumavg = "<font Color="+thiscolor+">"+numberformat(sumavg,2)+"</font>"
				}
				else
				{
					strsumavg = numberformat(sumavg,2)
				}
			}
			else
			{
				strsumavg = "<span class=grey>NA</span>";
			}
			rlist += "<td align=right><span class=gensmall>"+strsumavg+"</span><span class=grey>"+thisgunit+"</span></td>";
		}
		rlist += "</tr>";

	
	var kpilist = "";
	for(var kpiw in data["gdata"][gID]["kslist"])
	{
		thisweighting = data["gdata"][gID]["kslist"][kpiw]
			
		if(thisavg = data["kpidata"][kpiw]["totalavg"])
		thisavg = data["kpidata"][kpiw]["totalavg"]
		else 
		thisavg = 0
		thisunit = data["kpidata"][kpiw]["unit"]
		thiscolor = getColor(data["kpidata"][kpiw]["label_color"] , thisavg)
			if(thiscolor ) {
				stravg = "<font Color="+thiscolor+">"+numberformat(thisavg,2)+"</font>"
			}
			else
			{
				stravg = numberformat(thisavg,2)
			}	
		//dbd_print("kpiw: "+kpiw)
		//dbd_print("data[kpidata]["+kpiw+"]: "+data["kpidata"][kpiw]["name"])
		kpilist += "<td class='catSides' align=right colspan=2><span class=gensmall>"
				+"<a href='"+khiurl+"&k="+kpiw+"&g="+gID+"&gname="+thisgname+"' class=gensmall>"+data["kpidata"][kpiw]["name"] +"</a></td>" 
		kpilist +="<td class=catSides align=right><span class=grey>["+thisweighting+""+thisunit+"]</span></td>\n"
				+" <td class='catSides' align=right><span class=gensmall>"+stravg +"</span><span class=grey>"+thisunit+"</span>"
				+"</span></td>\n";
		for (var wno in data["weeklist"])
		{
			strval = "<span class=grey>NA</span>"
			if(data["kpidata"][kpiw]["weekno"]!=null)
			{
				if(data["kpidata"][kpiw]["weekno"][wno] != null)
				{
					val = data["kpidata"][kpiw]["weekno"][wno] 
					thiscolor = getColor(data["kpidata"][kpiw]["label_color"] , val)
					if(thiscolor ) {
						strval = "<font Color="+thiscolor+">"+numberformat(val,2)+"</font>"
					}
					else
					{
						strval = numberformat(val,2)
					}
				}				
			}
			kpilist += "<td align=right><span class=gensmall>"+strval+"</span><span class=grey>"+thisunit+"</span></td>"
		}
		kpilist += "</tr>";
	}
	Response.write(rtitle);
	Response.write("<tr><th>"+y+"-"+ gsMonthNames[m-1] +"</th><th>Target</th><th>Weight</th><th>Avg.</th>"+ weeknolist + "</tr>");
	Response.write(rlist);
	Response.write(kpilist);
	Response.write("<tr><td colspan=10 class=catBottom align=right><span class=grey>by WeekNumber</span></td></tr></table></div><HR />");	

rlist = "";
rtitle = "<div align=center><table width='80%'>";
		dbd_print("gID: "+gID);
		dbd_print("gname:"+ data["glist"][gID])
		if(error) return;
		thisgname = data["gdata"][gID]["gname"];
		thistotalavg = (data["gdata"][gID]["totalavg"])? data["gdata"][gID]["totalavg"] : 0;

		thistotalweight = 0+data["gdata"][gID]["totalweight"];
		label_color = data["gdata"][gID]["label_color"] ;
			thiscolor = getColor(label_color, thistotalavg)
			if(thiscolor ) {
				strtotalavg = "<font Color="+thiscolor+">"+numberformat(thistotalavg,2)+"</font>"
			}
			else
			{
				strtotalavg = numberformat(thistotalavg,2)
			}
			dbd_print("thistotalweight-" + thistotalweight)
		thismonthavg = 0; //reset 
		rlist += "<tr>";
		rlist += "<th align=left>"
				+"<a href='kpi.asp?g="+gID+"'>" + thisgname +"</a></th> "
				+"<td class=cat align=right><span class=genmed>"+target+"</span><span class=grey>"+thisgunit+"</span>"+"</td>"
		rlist += "<td class=cat align=right><span class=grey>["+thistotalweight+""+thisgunit+"]</span></td>\n"
				+"<td class=cat align=right><span class=genmed>"+strtotalavg+"</span><span class=grey>"+thisgunit+"</span>"+"</td>"

		for (wd = 1; wd<=7; wd++)
		{

//dbd_print("Print data for month-" + m)
			//get all kpi
			nodata = true;
			sumavg = 0
			strsumavg =""
			for(var kpiw in data["gdata"][gID]["kslist"])
			{

				thisweighting = data["gdata"][gID]["kslist"][kpiw]
				if(data["kpidata"][kpiw] != null && data["kpidata"][kpiw]["weekday"] !=null)
				{
					if(data["kpidata"][kpiw]["weekday"][wd]!=null)
					{
						nodata = false;
						sumavg += data["kpidata"][kpiw]["weekday"][wd] * thisweighting/thistotalweight
					}
				}
			}
			if(!nodata){
				thiscolor = getColor(label_color, sumavg)
				if(thiscolor ) {
					strsumavg = "<font Color="+thiscolor+">"+numberformat(sumavg,2)+"</font>"
				}
				else
				{
					strsumavg = numberformat(sumavg,2)
				}
			}
			else
			{
				strsumavg = "<span class=grey>NA</span>";
			}
			rlist += "<td align=right><span class=gensmall>"+strsumavg+"</span><span class=grey>"+thisgunit+"</span></td>";
		}
		rlist += "</tr>";

	var kpilist = "";
	for(var kpiw in data["gdata"][gID]["kslist"])
	{
		thisweighting = data["gdata"][gID]["kslist"][kpiw]
		if(data["kpidata"][kpiw]["totalavg"])
		thisavg = data["kpidata"][kpiw]["totalavg"]
		else
		thisavg = 0
		thiscolor = getColor(data["kpidata"][kpiw]["label_color"] , thisavg)
			if(thiscolor ) {
				stravg = "<font Color="+thiscolor+">"+numberformat(thisavg,2)+"</font>"
			}
			else
			{
				stravg = numberformat(thisavg,2)
			}	
		//dbd_print("kpiw: "+kpiw)
		//dbd_print("data[kpidata]["+kpiw+"]: "+data["kpidata"][kpiw]["name"])
		kpilist += "<td class='catSides' align=right colspan=2><span class=gensmall>"
				+"<a href='"+khiurl+"&k="+kpiw+"&g="+gID+"&gname="+thisgname+"' class=gensmall>"+data["kpidata"][kpiw]["name"] +"</a></td>" 
		kpilist +="<td class=catSides align=right><span class=grey>["+thisweighting+""+thisunit+"]</span></td>\n"
				+" <td class='catSides' align=right><span class=gensmall>"+stravg +"</span><span class=grey>"+thisunit+"</span>"
				+"</span></td>\n";
		for (wd = 1; wd<=7; wd++)
		{
			strval = "<span class=grey>NA</span>"

			if(data["kpidata"][kpiw] != null && data["kpidata"][kpiw]["weekday"] !=null)
			{
				if(data["kpidata"][kpiw]["weekday"][wd]!=null)
				{
					val = data["kpidata"][kpiw]["weekday"][wd] 
					thiscolor = getColor(data["kpidata"][kpiw]["label_color"] , val)
					if(thiscolor ) {
						strval = "<font Color="+thiscolor+">"+numberformat(val,2)+"</font>"
					}
					else
					{
						strval = numberformat(val,2)
					}
				}
			}
			kpilist += "<td align=right><span class=gensmall>"+strval+"</span><span class=grey>"+thisunit+"</span></td>"
		}
		kpilist += "</tr>";
	}
	
	Response.write(rtitle);
	Response.write("<tr><th>"+y+"-"+ gsMonthNames[m-1] +"</th><th>Target</th><th>Weight</th><th>Avg.</th>"+ wdlist + "</tr>");
	Response.write(rlist);
	Response.write(kpilist);
	Response.write("<tr><td colspan=20 class=catBottom align=right><span class=grey>by WeekDay</span></td></tr></table></div><HR><HR>");

	//print bottom 5 khi
	var khilist = "";
	
	for(var kpiw in data["gdata"][gID]["kslist"])
	{
		khiwd = "" //reset
			thisweighting = data["gdata"][gID]["kslist"][kpiw]
			thisavg = (data["kpidata"][kpiw]["totalavg"] )? data["kpidata"][kpiw]["totalavg"] : 0;
			thislegendreplace = data["kpidata"][kpiw]["legend_replace"];
			
			thiscolor = getColor(data["kpidata"][kpiw]["label_color"] , thisavg)
				if(thiscolor ) {
					stravg = "<font Color="+thiscolor+">"+numberformat(thisavg,2)+"</font>"
				}
				else
				{
					stravg = numberformat(thisavg,2)
				}	
		khilist += "<h3>"+ data["kpidata"][kpiw]["name"] +" Bottom 5 "+"("+stravg+""+thisunit+")</h3>"
		khilist += "<div align=center><table width='80%'><tr><th>"+y+"-"+ gsMonthNames[m-1] +"</th><th>Avg.</th>"+weeknolist +"</tr>"
		khiwd += "<div align=center><table width='80%'><tr><th>"+y+"-"+ gsMonthNames[m-1] +"</th><th>Avg.</th>"+wdlist +"</tr>"

		khihead = "<tr><th align=left>"+data["kpidata"][kpiw]["name"] +"</th><td class=cat align=right><span class=genmed>"+stravg+"</span><span class=grey>"+thisunit+"</span></td></th>";
		khiwdhead = "<tr><th align=left>"+data["kpidata"][kpiw]["name"] +"</th><td class=cat align=right><span class=genmed>"+stravg+"</span><span class=grey>"+thisunit+"</span></td></th>";
		var khidetail =""; //reset
		var khiwddetail ="";
			for (var wno in data["weeklist"])
			{
				if(data["kpidata"][kpiw]["weekno"] == null) data["kpidata"][kpiw]["weekno"]  = new Array();
					if(data["kpidata"][kpiw]["weekno"][wno]!=null)
					{
						val = data["kpidata"][kpiw]["weekno"][wno] 
						thiscolor = getColor(data["kpidata"][kpiw]["label_color"] , val)
						if(thiscolor ) {
							strval = "<font Color="+thiscolor+">"+numberformat(val,2)+"</font>"
						}
						else
						{
							strval = numberformat(val,2)
						}	
					}
					else
					{
						strval = "<span class=grey>NA</span>"
					}
					khihead += "<td class=catHead align=right><span class=gensmall>"+strval+"</span><span class=grey>"+thisunit+"</span></td>"
			}
			for (var wdi = 1; wdi<=7; wdi++)
			{
				if(data["kpidata"][kpiw]["weekday"] == null) data["kpidata"][kpiw]["weekday"]  = new Array();
					if(data["kpidata"][kpiw]["weekday"][wdi]!=null)
					{
						val = data["kpidata"][kpiw]["weekday"][wdi]
						thiscolor = getColor(data["kpidata"][kpiw]["label_color"] , val)
						if(thiscolor ) {
							strval = "<font Color="+thiscolor+">"+numberformat(val,2)+"</font>"
						}
						else
						{
							strval = numberformat(val,2)
						}	
					}
					else
					{
						strval = "<span class=grey>NA</span>"
					}
					khiwdhead += "<td class=catHead align=right><span class=gensmall>"+strval+"</span><span class=grey>"+thisunit+"</span></td>"
			}
			

		for(khii in data["kpidata"][kpiw]["llist"])
		{	//bottom 5
			if(khii < 5)
			{				
				thislegendID  = data["kpidata"][kpiw]["llist"][khii]
				thisdataid = data["khidata"][thislegendID]["dataid"];
				
				khidetail += "<tr>"
				khiwddetail += "<tr>"
				thislegendview = xmlReplace(thislegendreplace,'label',data["khidata"][thislegendID]["legend"]);
				thiscolor = getColor(data["kpidata"][kpiw]["label_color"],data["khidata"][thislegendID]["Average"] )
				if(thiscolor ) {
					thisAverage = "<font Color="+thiscolor+">"+numberformat(data["khidata"][thislegendID]["Average"],2)+"</font>"
				}
				else
				{
					thisAverage = numberformat(data["khidata"][thislegendID]["Average"],2)
				}				
			
				if(data["khidata"][thislegendID]["Average"])
				{
				thisAverage ="<a href=\"javascript:void(0)\" onclick=\"popup('l.asp?d="+ thisdataid+"&k="+kpiw+"&y="+y+"&m="+m+"','','800','500')\" class=nav>"
					    + thisAverage
						+ "</a>"
				
				}
				
			khidetail += "<td class=catsides><span class=gensmall>"+thislegendview+"</td><td class=catsides align=right><span class=gensmall>"+thisAverage+"<span class=grey>"+thisunit+"</span></td>";
				khiwddetail += "<td class=catsides><span class=gensmall>"+thislegendview+"</td><td class=catsides align=right><span class=gensmall>"+thisAverage+"<span class=grey>"+thisunit+"</span></td>";
				
				dbd_print("kpi legendlist" + thislegendID)
				
				for (var wno in data["weeklist"])
				{
					if(data["khidata"][thislegendID]["weekno"][wno]!=null)
					{
						val = data["khidata"][thislegendID]["weekno"][wno]
						thiscolor = getColor(data["kpidata"][kpiw]["label_color"] , val)
						if(thiscolor ) {
							strval = "<font Color="+thiscolor+">"+numberformat(val,2)+"</font>"
						}
						else
						{
							strval = numberformat(val,2)
						}
						strval ="<a href=\"javascript:void(0)\" onclick=\"popup('l.asp?d="+ thisdataid+"&k="+kpiw+"&y="+y+"&m="+m+"&wno="+wno+"','','800','500')\" class=nav>"
					    + strval
						+ "</a>"
					}
					else
					{
						strval = "<span class=grey>NA</span>"
					}
					
					khidetail+="<td align=right><span class=gensmall>"+strval+"</span><span class=grey>"+thisunit+"</span></td>"; 
				}
				khidetail += "</tr>"
				for (var wdi=1; wdi <=7 ; wdi++)
				{
					if(data["khidata"][thislegendID]["weekday"][wdi]!=null)
					{
						val = data["khidata"][thislegendID]["weekday"][wdi]
						thiscolor = getColor(data["kpidata"][kpiw]["label_color"] , val)
						if(thiscolor ) {
							strval = "<font Color="+thiscolor+">"+numberformat(val,2)+"</font>"
						}
						else
						{
							strval = numberformat(val,2)
						}	
						strval ="<a href=\"javascript:void(0)\" onclick=\"popup('l.asp?d="+ thisdataid+"&k="+kpiw+"&y="+y+"&m="+m+"&wd="+wdi+"','','800','500')\" class=nav>"
					    + strval
						+ "</a>"
					}
					else
					{
						strval = "<span class=grey>NA</span>"
					}
					
					khiwddetail+="<td align=right><span class=gensmall>"+strval+"</span><span class=grey>"+thisunit+"</span></td>"; 
				}
				khiwddetail += "</tr>"
			}
		}
		khihead += "<tr>";
		khilist += khihead;
		khilist += khidetail;
		khilist +="<tr><td colspan=10 class=catBottom align=right><span class=grey>by WeekNumber</span></td></tr></table> <p align=right class=gensmall> </p></div><HR>";
		khilist += khiwd;
		khilist += "<tr>"+ khiwdhead;
		khilist += khiwddetail
		khilist +="<tr><td colspan=20 class=catBottom align=right><span class=grey>by WeekDay</span></td></tr></table> <p align=right class=gensmall> </p></div><HR>";
		
	}	

	
	Response.write(khilist);
	
}


//KHI


function printKHIList()
{
	if(error) return;
	var topdetail = "";
	
	thisunit = data["kpidata"][kpiID]["unit"];
	for(j=0; j<data["llist"].length; j++)
	{
		thisl= data["llist"][j];
		thism = data[thisl]["machine"];
		thism = thism.toUpperCase();
		Average = data[thisl]["Average"];
		
		thiscolor = getColor(label_color, Average)

//		Average  = Math.round(1000*Average)/1000;
		strAvg =  numberformat(Average,2) 
		dataid = data[thisl]["dataid"];
		total = data[thisl]["total"];
		event = (""+data[thism]["Event"] == "undefined") ? "" : "("+data[thism]["Event"]+")"  
		uptime = (""+data[thism]["Uptime"] == "undefined") ? "" : data[thism]["Uptime"] 
		if (j % 2 == 0) 
			thisclass="row1"
		else
			thisclass="row3"
		Legendname = data[thisl]["legend"];
			
		printMachine = thism.toUpperCase();				
		
			if(thiscolor ) {
				//Legendname = "<font Color="+thiscolor+">"+Legendname +"</font>"
				strAvg = "<font Color="+thiscolor+">"+strAvg +"</font>"
			}
			
				topdetail+="						<tr>\n";
				topdetail+="						<td class="+thisclass+" ><span class=genmed>\n";
				topdetail+="											"+utf8(Legendname)+"</span></td>\n";
				if(viewAvg>0){
					topdetail+="								<td class="+thisclass+" align=right><span class=genmed>\n";
					//if(Average != 100 ) {
					topdetail+="								<a href=\"javascript:void(0)\" onclick=\"popup('l.asp?d="+ dataid+ "&dfrom="+ dfrom +"&dto="+ dto +"&y="+y+"&m="+m+"&k="+kpiID+"','','800','500')\" class=nav>";									
					//topdetail+="	<a href=\"l.asp?d="+ dataid+ "&dfrom="+ dfrom +"&dto="+ dto +"&y="+y+"&m="+m+"&k="+kpiID+"&height=500&width=800\" title='' class='thickbox'>\n"

					//}

					topdetail +=								"<strong>" + strAvg +"</strong>\n"+ "<span class=grey>"+thisunit+"</span>"
					//if(Average != 100) {
						topdetail+="								</a>\n";
					//}
					topdetail+="								</span></td>\n";
				}
				if(viewSample>0){
					topdetail+="								<td class="+thisclass+" align=\"right\"><span class=genmed>"+total+"</span></td>\n";
				}
				if(viewEvent >0){
					topdetail+="								<td class="+ thisclass +" align=\"left\"><a href=\"javascript:void(0)\" onclick=\"popup('/netiq/avnetiq.asp?Computer="+ thism +"&submitAction=FilterEventsByComputer&s="+ strSQLServerName+"&db="+netiqDBName+"','','1000','600')\" class=nav><span class=gensmall>\n";
					topdetail+=								printMachine +"  "+event+"</span></a></td>\n";
				}

				if(viewUptimes>0){
					topdetail+="								<td class="+thisclass +" align=right><span class=genmed>\n";
					topdetail+="								 " + uptime;
					topdetail+="								</span></td>\n";
				}

				topdetail+="			</tr>\n"	


	
	}
	
	header = "<table width=100% class=\"sortable resizable\">\n";
	header += "			<thead>\n";
	header += "			<tr>\n";
	header += "				<th class=thHead colspan=5>\n"+title
	if(y.length > 0) 
	header += " for " + y
	if(m.length > 0)
	header += "-" + gsMonthNames[m-1]
	header += "</th>\n";
	header += "			</tr>\n";
	header += "			<tr>\n";
	header += "				<th Align=Center>Legend</th>\n";

	tail =" </tbody> <tfoot><tr>\n";
	tail += "<td class=catBottom align=right><span class=gen>ALL </span></td>\n";
	
	if(viewAvg>0){
	header += "				<th Align=Center>Availability</th>\n";
	tail += "<td class=catBottom align=right><span class=gen><b>\n";
	tail += allavg +" "+thisunit+"</b></span>\n";
	tail += "</td>";
	}
	if(viewSample>0){
	header += "				<th  Align=Center>Samples</th>\n";
	tail += "<td class=catBottom align=right><span class=genmed> </span></td>\n";
	}
	if(viewEvent >0){
	header += "				<th  Align=Center>Server(Events)</th>\n";
	tail += "<td class=catBottom align=left> </td>\n";
	}
	if(viewUptimes>0){
	header += "				<th  Align=Center>Uptimes(hrs)</th>\n";
	tail += "<td class=catBottom align=left> </td>\n";
	}
	header += "				</tr>\n";
	header += "			</thead>\n";
	header += "<tbody>\n";
	
	tail += "</tr></tfoot></table>\n"		
			

					
	Response.write(header);
	Response.write(topdetail);
	Response.write(tail);
	
}


%>