<%

//from db.
function Grouplist()
{
dbd_print("Get GroupList")
	if(error) return;
		if(data["glist"]== null) data["glist"] = new Array();		
	rc = Server.CreateObject("ADODB.Recordset")
		sql = "SELECT g.[group_id] ";
	    sql += "  ,g.[group_name] ";
		sql += "  FROM "+kpigs+" g \n";
		sql += " where g.[group_view] =1 order by group_weight,group_name,group_id"
		debug_print( "Grouplist() sql: " + sql.replace(/\n/g,"<BR>") );
		rc.Open (sql, adoCon)
		if(!rc.EOF)
		{
			while (!rc.EOF ) {
				gID = ""+rc("group_id")
				gname = ""+rc("group_name");

				data["glist"][gID] = gname;
				debug_print("data.glist.gID:" + data["glist"][gID])
				rc.MoveNext();
			}
		}
		rc.close();
		rc = null;
dbd_print("data['glist']:"+data["glist"].toString())
}
function getDataID(kpiid,xmlfilter)
{
	filterSQL = getFilters(xmlfilter) 

	kpiSQL = " select h.dataid,h.legend,max(d.time) as lasttime from "+kpidh+" h \n";
	kpiSQL += " , "+kpidata+" d  \n";
	kpiSQL += " where d.dataid = h.dataid and \n";
	kpiSQL +=  filterSQL +" group by h.dataid,h.legend ;\n";
	debug_print( "getDataID() kpiSQL: <textarea rows=10 cols=100>"+ kpiSQL +"</textarea>"  );



	thisrc = Server.CreateObject("ADODB.Recordset")
	thisrc.Open (kpiSQL, adoCon)
	if(!thisrc.EOF)
	{
		while(!thisrc.EOF)
		{
			var dataid = ""+thisrc("dataid");
			if(data["kpidata"][kpiid]["idlist"] == null) data["kpidata"][kpiid]["idlist"] = new Array();
			data["kpidata"][kpiid]["idlist"][data["kpidata"][kpiid]["idlist"].length++] =  dataid;
			if(data["idlist"] == null) data["idlist"] = new Array();
			data["idlist"][dataid] = new Array() 
			data["idlist"][dataid]["kpilasttime"] = new Date(thisrc("lasttime"));
			data["idlist"][dataid]["legend"] = ""+thisrc("legend");
			
			thisrc.moveNext();
		}
	}
}
function getjobidlist()
{
	for(var kpiid in  data["kpidata"] )
	{
		for(var id in data["kpidata"][kpiid]["idlist"])
		{
			dataid = data["kpidata"][kpiid]["idlist"][id];
			
			if(data["idlist"][dataid]["jobid"])
				jobid = data["idlist"][dataid]["jobid"];
			else
				jobid = "NA";
				
			if( data["kpidata"][kpiid]["joblist"] == null) data["kpidata"][kpiid]["joblist"] = new Array();
			if( data["kpidata"][kpiid]["joblist"][jobid] == null ) data["kpidata"][kpiid]["joblist"][jobid] = new Array();

			data["idlist"][dataid]["mstatus"] = ""+thisrc("mstatus"); 
			if( data["kpidata"][kpiid]["joblist"][jobid][dataid] == null) data["kpidata"][kpiid]["joblist"][jobid][dataid] = new Array();
		}
	}
}
function getJobstatus()
{
	var idlist = "";
		for(var i in data["idlist"])
		{
			idlist += (idlist.length > 0 )? ("," + i) : i;
			//debug_print( "getJoblist() dataid:" + i);
		}
	if(idlist.length > 0 )
	{
	kpisql = " DECLARE @jobstatus table ( \n";
	kpisql += " dataid int, \n";
	kpisql += " dtime datetime, \n";
	kpisql += " jobid int, \n";
	kpisql += " jtime datetime, \n";
	kpisql += " ksname varchar(256), \n";
	kpisql += " status int, \n";
	kpisql += " mobjid int, \n";
	kpisql += " mtime datetime, \n";
	kpisql += " mname varchar(128), \n";
	kpisql += " mstatus int \n";
	kpisql += " ) \n";
	kpisql += " set nocount on; \n";
	kpisql += " insert into @jobstatus (dataid,dtime,jobid) \n";
	kpisql += " (select dataid,CAST(DATEADD(s, [modificationtime] + 28800 , '1970-01-01 00:00:00') AS smalldatetime), jobid from "+netiqDBName+".dbo.dataheader  \n";
	kpisql += " where dataid IN ("+ idlist +") )  \n";

	kpisql += "  set nocount on; \n";
	kpisql += " update js set \n";
	kpisql += " js.ksname = j.ksname, \n";
	kpisql += " js.status = j.status, \n";
	kpisql += " js.mobjid = j.machineobjid  \n";
	kpisql += " ,js.jtime = CAST(DATEADD(s, j.ModificationTime + 28800, '1970-01-01 00:00:00') AS smalldatetime) \n";
 	kpisql += " from @jobstatus js  \n";
	kpisql += " inner join  "+netiqDBName+".dbo.job j on \n";
	kpisql += " j.jobid = js.jobid \n";
	kpisql += " where js.jobid in (select jobid from  @jobstatus)  \n";

	kpisql += " update js set \n";
	kpisql += " js.mname = o.Name, \n";
	kpisql += " js.mstatus = o.Status \n";
	kpisql += " ,js.mtime = CAST(DATEADD(s, o.[modificationtime]+ 28800, '1970-01-01 00:00:00') AS smalldatetime) \n";
 	kpisql += " from @jobstatus js \n";
	kpisql += " inner join  "+netiqDBName+".dbo.object o on \n";
	kpisql += " o.objid = js.mobjid \n";
	kpisql += " where js.mobjid IN ( select mobjid from @jobstatus group by mobjid) \n";

	kpisql += " select * from @jobstatus  \n";
	debug_print( "getJobstatus() kpiSQL: <textarea rows=10 cols=100>"+ kpisql +"</textarea>"  );

	thisrc = Server.CreateObject("ADODB.Recordset")
	thisrc.Open (kpisql, adoCon)
	if(!thisrc.EOF)
	{
		while(!thisrc.EOF)
		{
			var dataid = ""+thisrc("dataid");
			var jobid = ""+thisrc("jobid");
			data["idlist"][dataid]["dtime"] =new Date(thisrc("dtime"));
			data["idlist"][dataid]["jobid"] = ""+thisrc("jobid");
			if(data["joblist"] == null) data["joblist"] = new Array();
			if(data["joblist"][jobid] == null) data["joblist"][jobid] = new Array();
			data["joblist"][jobid]["jobid"] = ""+thisrc("jobid"); 
			data["joblist"][jobid]["jtime"] =new Date(thisrc("jtime"));
			data["joblist"][jobid]["ksname"] = ""+thisrc("ksname"); 
			data["joblist"][jobid]["status"] = ""+thisrc("status"); 
			data["joblist"][jobid]["mname"] = ""+thisrc("mname"); 
			data["joblist"][jobid]["mtime"] =new Date(thisrc("mtime"));
			
			data["joblist"][jobid]["mstatus"] = ""+thisrc("mstatus"); 
			
			thisrc.moveNext();
		}
	}
	}
	
}

function getJoblist()
{
dbd_print("getJoblist()" );

		var sumavg = 0;
		var sumtotal = 0;
		if(data["kpidata"] ==null)
		{
			data["kpidata"] = new Array();
		}	
		if(data["gdata"]== null) data["gdata"] = new Array();
		if(data["glist"]== null) data["glist"] = new Array();

		rc = Server.CreateObject("ADODB.Recordset")
		sql = "SELECT g.[group_id] ";
	    sql += "  ,g.[group_name] ";
	    sql += "  ,g.[group_view] ";
		sql += "  ,k.kpi_id ";
		sql += "  ,k.kpi_name ";
		sql += "  ,k.kpi_filter ";
		sql += "  ,k.kpi_date_from ";
		sql += "  ,k.kpi_date_to ";
		sql += "  FROM "+kpigs+" g \n";
		sql += " inner join "+kpigk+" gk on gk.group_id=g.group_id \n";
		sql += " inner join "+kpiks+" k on gk.kpi_id = k.kpi_id  \n";
		if(gID.length > 0 )
			sql += " where g.group_id ="+ gID
		sql += " order by g.group_weight,g.group_name, g.group_id,k.kpi_name ";

	debug_print( "getGroup() sql:<textarea rows=10 cols=100>"+ sql +"</textarea>" );

		rc.Open (sql, adoCon)
		if(!rc.EOF)
		{
			
			while (!rc.EOF ) {
				gID = 0+rc("group_id");
				kpiid = 0+ rc("kpi_id");
				gname = ""+ rc("group_name");
				gview = ""+rc("group_view");
				kname = ""+rc("kpi_name");
				xmlfilter = ""+rc("kpi_filter");
				dfrom = ""+rc("kpi_date_from");
				dto = ""+rc("kpi_date_to");

				if(data["gdata"][gID]== null) data["gdata"][gID] = new Array();

				data["gdata"][gID]["gname"] = gname;
				if(data["gdata"][gID]["kslist"] ==null) data["gdata"][gID]["kslist"] = new Array()
				data["gdata"][gID]["kslist"][kpiid] = kname;

				if(data["kpidata"][kpiid] == null) data["kpidata"][kpiid] = new Array()
				data["kpidata"][kpiid]["name"] = kname
				data["kpidata"][kpiid]["xmlfilter"] = xmlfilter
				data["kpidata"][kpiid]["dfrom"] = dfrom
				data["kpidata"][kpiid]["dto"] = dto
				getDataID(kpiid,xmlfilter);
				
				rc.MoveNext();
			}
		}
	getJobstatus();
	getjobidlist();
}
//get year list

function getdblist()
{
	var url = Request.ServerVariables("URL")  
	var qs = (""+Request.Querystring).split("&")
	var thisqs = "";
	for(i=0; i<qs.length; i++)
	{
		r = qs[i].match(/db=.*/)
		if(!r)
		{
		thisqs += (thisqs.length>0)? ("&"+qs[i]) : qs[i];

		}
	}
	if(thisqs.length > 0 )
		thisurl = url +"?" + thisqs
	else thisurl = url +"?z=1"

	rc = Server.CreateObject("ADODB.Recordset")
	sql = "select name from sysobjects where type = 'U' and name LIKE 'kpi_setting_%'"
	rc.Open (sql, adoCon)
	if(!rc.EOF)
	{
	kpidb = "<script lang='javascript'>function changedb(v){"
	//kpidb += "alert('"+thisurl+"&db='+v)\n"
	kpidb += "if(v.length>0) window.location = '"+thisurl+"&db='+v \n"
	kpidb += "else window.location= '"+thisurl+"'\n"
	kpidb += "}</script>"
	kpidb += "<select name=\"db\" onChange=\"changedb(this.value)\"><option value=\"\">Default</option>\n";
		while (!rc.EOF ) {
			thisdb = ""+rc("name")
			thisdb = thisdb.replace("kpi_setting_","")
			if(thisdb.length>0)
			{
			if(thisdb == db) thiss = " SELECTED ";
			else thiss = ""
			kpidb += "<option value="+thisdb+thiss+">"+thisdb+"</option>\n"
			}
			rc.MoveNext();
		}
	kpidb += "</select>\n";
	}
	rc.Close();
}

//group
function getGroup(gID,reporttype)
{
dbd_print("getGroup for gid " + gID);

		var sumavg = 0;
		var sumtotal = 0;
		if(data["kpidata"] ==null)
		{
			data["kpidata"] = new Array();
		}	
		if(data["gdata"]== null) data["gdata"] = new Array();
		if(data["glist"]== null) data["glist"] = new Array();
	rc = Server.CreateObject("ADODB.Recordset")
		sql = "SELECT g.[group_id] ";
	    sql += "  ,g.[group_name] ";
	    sql += "  ,g.[group_view] ";
	    sql += "  ,g.[group_unit] ";
		sql += "  ,g.group_label_color ";
		sql += "  , g.group_target ";
		sql += "  ,gk.weighting ";
		sql += "  ,(select sum(weighting) from "+kpigk+" where group_id = g.group_id) as totalweighting";
		sql += "  ,k.kpi_id ";
		sql += "  ,k.kpi_name ";
		sql += "  ,k.kpi_formula ";
		sql += "  ,k.kpi_unit ";
		sql += "  ,k.kpi_filter ";
		sql += "  ,kpi_legend_replace ";
		sql += "  ,k.kpi_date_from ";
		sql += "  ,k.kpi_date_to ";
		sql += "  ,k.kpi_label_color ";
		sql += "  FROM "+kpigs+" g \n";
		sql += " inner join "+kpigk+" gk on gk.group_id=g.group_id \n";
		sql += " inner join "+kpiks+" k on gk.kpi_id = k.kpi_id \n";
		sql += " where g.group_id ="+ gID

	debug_print( "getGroup() sql:<textarea rows=10 cols=100>"+ sql +"</textarea>" );

		rc.Open (sql, adoCon)
		if(!rc.EOF)
		{
			if(data["gdata"][gID]== null) data["gdata"][gID] = new Array();
			data["gdata"][gID]["totalweight"]  = 0
			while (!rc.EOF ) {
				kpiid = 0+rc("kpi_id");
				data["gdata"][gID]["totalweight"] = 0+rc("totalweighting");
				data["gdata"][gID]["gname"] = ""+rc("group_name");
				data["gdata"][gID]["gunit"] = ""+rc("group_unit");
				data["gdata"][gID]["gtarget"] = ""+rc("group_target");
				data["gdata"][gID]["label_color"] = ""+rc("group_label_color");
				if(data["gdata"][gID]["kslist"] ==null) data["gdata"][gID]["kslist"] = new Array()
				data["gdata"][gID]["kslist"][kpiid] = 0+rc("weighting");

				switch(reporttype)
				{
					case 'weekly':
						thisavg = getKPIWeedly(kpiid,rc("kpi_filter"),""+rc("kpi_date_from"), ""+rc("kpi_date_to"),""+rc("kpi_formula"))
					break;
					case 'monthly':
						thisavg = getKPIMonthly(kpiid,rc("kpi_filter"),""+rc("kpi_date_from"), ""+rc("kpi_date_to"),""+rc("kpi_formula"))
					break;
				}
				
				//thisavg = getKPIAvg(rc("kpi_filter"),""+rc("kpi_date_from"), ""+rc("kpi_date_to"))
				sumavg += thisavg * rc("weighting")/rc("totalweighting") ;
				debug_print(kpiid + " thisavg: "+ thisavg + " w:"+ rc("weighting")+" totalw:"+rc("totalweighting")  +"<BR>");
				debug_print(gID + " sumavg: " +sumavg+"<BR>")

				data["gdata"][gID]["totalavg"] = sumavg
				if(data["kpidata"][kpiid] == null) data["kpidata"][kpiid] = new Array()
				data["kpidata"][kpiid]["name"] = ""+rc("kpi_name");
				data["kpidata"][kpiid]["legend_replace"] = ""+rc("kpi_legend_replace");
				data["kpidata"][kpiid]["label_color"] = ""+rc("kpi_label_color");
				data["kpidata"][kpiid]["formula"] = ""+rc("kpi_formula");
				data["kpidata"][kpiid]["unit"] = ""+rc("kpi_unit");
				dbd_print("data[kpidata]["+kpiid+"][formula] "+ data["kpidata"][kpiid]["formula"]);
				dbd_print("data[kpidata]["+kpiid+"][name] "+ data["kpidata"][kpiid]["name"] )
				dbd_print("data[kpidata]["+kpiid+"][label_color] "+ data["kpidata"][kpiid]["label_color"] )
//			dbd_print(gID+"kslist=" +data["gdata"][gID]["kslist"])
				rc.MoveNext();
			}
		}
		rc.close();
		//data["glist"][data["glist"].length++] = gID;
if(debugdetail)
{
		for(var i in data["kpidata"])
		{
			dbd_print( "getGroup() kpiid:" + i);
			for( var j in data["kpidata"][i])
			{ 
				dbd_print( "getGroup() Month:" + j +"="+data['kpidata'][i][j]);

			}
		}
		dbd_print( "group Totalavg:"+gID+"="+data["gdata"][gID]["totalavg"] );
}
		rc=null
}


//KPI
function getKPIMonthly(kpiid, xmlfilter,dfrom,dto,formula)
{
dbd_print("getKPIMonthly: " +"<BR>kpiid:"+kpiid+"<BR>xmlfilter:"+xmlfilter+"<BR>dfrom:"+dfrom+"<BR>dto:"+dto+"<BR>year:"+year );
	if(formula.length==0)
		formula = "V";
		
	
	//if(error) return;
	//thiskpi already in kpidata
	if(data["kpidata"][kpiid]) return data["kpidata"][kpiid]["totalavg"];
	dbd_print("formula: " + formula)
	
	filterSQL = getFilters(xmlfilter) 
	dateSQL = "";
	if(dfrom.length > 0 || dto.length > 0)
	{
		if(dfrom.length > 0)
			dateSQL = "time >= '" + dfrom +"'"
		if(dto.length > 0 )
		{
			if(dateSQL.length > 0 )
			dateSQL = dateSQL +" AND " + " time <= '" + dto+"'";
			else
			dateSQL = " time <= '" + dto +"'"
		}
	}
	kpiSQL = " DECLARE @KHI table ( \n";
	kpiSQL += " [Legend] [varchar](300), \n";
	kpiSQL += " [dataid] [int],  \n";
	kpiSQL += " [month] [varchar](10), \n";
	kpiSQL += " [monthavg] [float], \n";
	kpiSQL += " [AllAvg] [float], \n";
	kpiSQL += " [TotalAvg] [float], \n";
	kpiSQL += " [Average] [float] \n";
	kpiSQL += " ); \n";
	kpiSQL += " DECLARE @KHIMON table( \n";
	kpiSQL += " [month] varchar (10), \n";
	kpiSQL += " [monthavg] [float] \n";
	kpiSQL += " ) \n";
	kpiSQL += "	DECLARE @IDLIST table\n";
	kpiSQL += "(\n";
	kpiSQL += "[dataid] [int]\n";
	kpiSQL += ",[Legend] [varchar](255)";
	kpiSQL += ")\n";
	kpiSQL += " set nocount on; \n";
	kpiSQL += " insert into @IDLIST ([dataid],[Legend])  \n";
	kpiSQL += " ( select h.dataid,h.Legend from "+kpidh+" h \n";
	kpiSQL += " , "+kpidata+" d  \n";
	kpiSQL += " where d.dataid = h.dataid and \n";
	kpiSQL +=  filterSQL +"\n";
	kpiSQL += " group by h.dataid,[Legend]  having sum(d.value)/sum(d.total) > 0 ) \n";
	
	
	kpiSQL += " declare @allavg float; \n";
	kpiSQL += " select @allavg = (select  average= case when sum(total)>0 then sum(value)/sum(total) else 0 end from "+ kpidata +" \n";
	kpiSQL += " where dataid in \n";
	kpiSQL += "  ( select dataid from @IDLIST) \n";
	if(year.length > 0)
	kpiSQL += "		and datepart(yy, [time]) ='"+year+"'\n";
	else
	kpiSQL += "	and [time] between '"+dyf+"' and '"+dyt+"' \n";
	if(dateSQL.length > 0 )
	kpiSQL += " AND ("+dateSQL+") \n"  
	kpiSQL += " ) ; \n";
	kpiSQL += " set nocount on; \n";
	kpiSQL += " INSERT INTO @KHIMON ([month],monthavg) \n";
	kpiSQL += " (select convert(char(7),DateAdd(Month, DateDiff(Month, 0, [time]),0) , 111) as month, \n";
	kpiSQL += " sum(value)/sum(total) as Average from "+ kpidata +" \n";
	kpiSQL += " where dataid in \n";
	kpiSQL += "  ( select dataid from @IDLIST) \n";
	if(year.length > 0)
	kpiSQL += "		and datepart(yy, [time]) ='"+year+"'\n";
	else
	kpiSQL += "	and [time] between '"+dyf+"' and '"+dyt+"' \n";
	if(dateSQL.length > 0 )
	kpiSQL += " AND ("+dateSQL+") \n"  
	kpiSQL += " group by convert(char(7),DateAdd(Month, DateDiff(Month, 0, [time]),0) , 111) \n";
	kpiSQL += " )  \n";


	kpiSQL += " set nocount on; \n";
	kpiSQL += " Insert into @KHI ( Legend,Dataid, [month], Allavg,TotalAvg,monthavg, Average) \n";

	kpiSQL += " select dataheader.legend,max(dataheader.dataid) as dataid, convert(char(7),DateAdd(Month, DateDiff(Month, 0, [time]),0) , 111) as month, @allavg as Allavg \n";
	kpiSQL += " ,(select sum(value)/sum(total) from "+kpidata+" data \n";
	kpiSQL += " where dataid in \n";
	kpiSQL += "  ( select dataid from @IDLIST where legend =dataheader.legend) \n";
	if(year.length > 0)
	kpiSQL += "		and datepart(yy, [time]) ='"+year+"'\n";
	else
	kpiSQL += "	and [time] between '"+dyf+"' and '"+dyt+"' \n";
	if(dateSQL.length > 0 )
	kpiSQL += " AND ("+dateSQL+") \n"  
	kpiSQL += " ) as Average \n";
	kpiSQL += " ,(select monthavg from @khimon \n";
	kpiSQL += " 	where [month] =convert(char(7),DateAdd(Month, DateDiff(Month, 0, data.[time]),0) , 111) \n";
	kpiSQL += " ) \n";
	kpiSQL += " ,sum(value)/sum(total) as Average from "+kpidata+" as data \n";
	kpiSQL += " left join "+kpidh+" as dataheader  \n";
	kpiSQL += " on dataheader.dataid = data.dataid \n";
	kpiSQL += " where data.dataid in \n";
	kpiSQL += "  ( select dataid from @IDLIST) \n";
	if(year.length > 0)
	kpiSQL += "		and datepart(yy, [time]) ='"+year+"'\n";
	else
	kpiSQL += "	and [time] between '"+dyf+"' and '"+dyt+"' \n";
	if(dateSQL.length > 0 )
	kpiSQL += " AND ("+dateSQL+") \n"  
	kpiSQL += " group by convert(char(7),DateAdd(Month, DateDiff(Month, 0, [time]),0) , 111) ,dataheader.legend \n";
	kpiSQL += " select * from @KHI order by TotalAvg; \n";


	debug_print( "getKPIMonthly() kpiSQL: <textarea rows=10 cols=100>"+ kpiSQL +"</textarea>"  );



	thisrc = Server.CreateObject("ADODB.Recordset")
	thisrc.Open (kpiSQL, adoCon)
	//default value
		if(data["kpidata"][kpiid] ==null)
		{
			data["kpidata"][kpiid] = new Array();
		}
		data["kpidata"][kpiid]["totalavg"] = 0
		
	if(!thisrc.EOF)
	{

		if(data["kpidata"]["kpilist"] == null) data["kpidata"]["kpilist"] = new Array();
		allavg = 0 + thisrc("allavg")
		allavg = eval(formula.replace("V",allavg))
		
		data["kpidata"][kpiid]["totalavg"] = allavg
		while(!thisrc.EOF)
		{
			monthavg = 0+thisrc("monthavg")
			monthavg = eval(formula.replace("V",monthavg));
			
			var TotalAvg = 0+ thisrc("totalAvg");
			var Average = 0+thisrc("Average");
			TotalAvg = eval(formula.replace("V",TotalAvg))
			Average = eval(formula.replace("V",Average))
			month = ""+ thisrc("month")
			var Legendname = ""+thisrc("Legend")
			var dataid = ""+thisrc("dataid");
			
			data["kpidata"][kpiid][month] = monthavg

			if(data["khidata"] == null) data["khidata"] = new Array();
				LegendID = Legendname.toUpperCase()
				if(data["kpidata"][kpiid]["llist"] == null) data["kpidata"][kpiid]["llist"] = new Array();
				
								var ll = data["kpidata"][kpiid]["llist"].length;
				var linlist = false;
				for(x = 0 ; x < ll ; x++)
				{
					if(data["kpidata"][kpiid]["llist"][x] ==  LegendID)
					{
						linlist = true;
						break;
					}
				}
				if(! linlist)
				data["kpidata"][kpiid]["llist"][data["kpidata"][kpiid]["llist"].length++] =  LegendID;

				if(data["khidata"][LegendID] ==null)
				{
					data["khidata"][LegendID] = new Array();
				}
				data["khidata"][LegendID]["legend"] = Legendname
				data["khidata"][LegendID]["Average"] = TotalAvg
				data["khidata"][LegendID]["dataid"] = dataid
				if(data["khidata"][LegendID]["mlist"] == null) data["khidata"][LegendID]["mlist"] = new Array();
					data["khidata"][LegendID]["mlist"][month] = Average
				
			thisrc.moveNext();
		}
	}
	else
	{
		//no data form
		allavg = 0;
	}
		dbd_print(kpiid + " allavg: "+allavg+"<BR>")

	thisrc.close();
	thisrc = null
	return allavg
}

function getKPIWeedly(kpiid, xmlfilter,dfrom,dto,formula)
{
dbd_print("getKPIWeedly: " +"<BR>kpiid:"+kpiid+"<BR>xmlfilter:"+xmlfilter+"<BR>dfrom:"+dfrom+"<BR>dto:"+dto+"<BR>year:"+year );
	if(formula.length==0)
		formula = "V";
		
	if(error) return;
	var allavg = 0;
	//thiskpi already in kpidata
	if(data["kpidata"][kpiid]) return data["kpidata"][kpiid]["totalavg"];
	
	filterSQL = getFilters(xmlfilter) 
	dateSQL = "";
	if(dfrom.length > 0 || dto.length > 0)
	{
		if(dfrom.length > 0)
			dateSQL = "time >= '" + dfrom +"'"
		if(dto.length > 0 )
		{
			if(dateSQL.length > 0 )
			dateSQL = dateSQL +" AND " + " time <= '" + dto+"'";
			else
			dateSQL = " time <= '" + dto +"'"
		}
	}

	kpiSQL = " DECLARE @KHI table ( \n";
	kpiSQL += " [Legend] [varchar](300), \n";
	kpiSQL += " [dataid] [int], \n";
	kpiSQL += " [week] [varchar](10), \n";
	kpiSQL += " [weekavg] [float], \n";
	kpiSQL += " [AllAvg] [float], \n";
	kpiSQL += " [TotalAvg] [float], \n";
	kpiSQL += " [Average] [float] \n";
	kpiSQL += " ); \n";
	kpiSQL += " DECLARE @KHIWEEK table( \n";
	kpiSQL += " [week] varchar (10), \n";
	kpiSQL += " [weekavg] [float] \n";
	kpiSQL += " ) \n";
	kpiSQL += "declare @allavg float;\n";
	kpiSQL += "	DECLARE @IDLIST table\n";
	kpiSQL += "(\n";
	kpiSQL += "[dataid] [int]\n";
	kpiSQL += ",[Legend] [varchar](255)";
	kpiSQL += ")\n";
	kpiSQL += " set nocount on; \n";
	kpiSQL += " insert into @IDLIST ([dataid],[Legend])  \n";
	kpiSQL += " ( select h.dataid,h.Legend from "+kpidh+" h \n";
	kpiSQL += " , "+kpidata+" d  \n";
	kpiSQL += " where d.dataid = h.dataid and \n";
	kpiSQL +=  filterSQL +"\n";
	kpiSQL += " group by h.dataid,[Legend]  having sum(d.value)/sum(d.total) > 0 ) \n";
		

	kpiSQL += " select @allavg = (select sum(value)/sum(total) as Average from "+kpidata+" \n";
	kpiSQL += " 	where dataid in \n";
	kpiSQL += "  ( select dataid from @IDLIST) \n";
	if(y.length > 0)
	kpiSQL += "		and datepart(yy, [time])  ='"+y+"'\n";
	if(m.length > 0)
	kpiSQL += "		and datepart(mm, [time])  ='"+m+"'\n";
	if(year.length > 0)
	kpiSQL += "		and datepart(yy, [time])  ='"+year+"'\n";
	else
	kpiSQL += "	and [time] between '"+dyf+"' and '"+dyt+"' \n";
	if(dateSQL.length > 0 )
	kpiSQL += " AND ("+dateSQL+") \n"  
	kpiSQL += " ) ; \n";

	kpiSQL += " set nocount on; \n";
	kpiSQL += " insert into @KHIWEEK ([week],[weekavg]) \n";
	kpiSQL += " select datepart(week,[time]) as weekno, sum(value)/sum(total) as Average from "+ kpidata+" \n";
	kpiSQL += "	where dataid in \n";
	kpiSQL += "  ( select dataid from @IDLIST) \n";
	if(dateSQL.length > 0 )
	kpiSQL += " AND ("+dateSQL+") \n"  
	if(y.length > 0)
	kpiSQL += "		and datepart(yy, [time])  ='"+y+"'\n";
	if(m.length > 0)
	kpiSQL += "		and datepart(mm, [time])  ='"+m+"'\n";
	if(year.length>0)
	kpiSQL += "	and datepart(yy, [time]) ='"+year+"'\n";
	else
	kpiSQL += "	and [time] between '"+dyf+"' and '"+dyt+"' \n";
	
	kpiSQL += " group by datepart(week,[time])  \n";
	
	kpiSQL += " set nocount on; \n";
	kpiSQL += " Insert into @KHI ( Legend,Dataid, [week], Allavg,TotalAvg,weekavg, Average) \n";
	kpiSQL += " select dataheader.legend,max(dataheader.dataid) as dataid,datepart(week, data.[time]) as week , @allavg as Allavg \n";
	kpiSQL += " ,(select sum(value)/sum(total) from "+kpidata+" data \n";
	kpiSQL += " where dataid in \n";
	kpiSQL += "  ( select dataid from @IDLIST where legend =dataheader.legend) \n";
	if(dateSQL.length > 0 )
	kpiSQL += " AND ("+dateSQL+") \n"  
	if(y.length > 0)
	kpiSQL += "		and datepart(yy, [time])  ='"+y+"'\n";
	if(m.length > 0)
	kpiSQL += "		and datepart(mm, [time])  ='"+m+"'\n";
	if(year.length>0)
	kpiSQL += "	and datepart(yy, [time]) ='"+year+"'\n";
	else
	kpiSQL += "	and [time] between '"+dyf+"' and '"+dyt+"' \n";

	kpiSQL += " ) as Average \n";
	kpiSQL += " ,(select weekavg from @khiweek \n";
	kpiSQL += " where [week] = datepart(week, data.[time]) \n";
	kpiSQL += " ) \n";
	kpiSQL += " ,sum(value)/sum(total) as Average from "+kpidata+" as data \n";
	kpiSQL += " left join "+kpidh+" as dataheader \n";
	kpiSQL += " on dataheader.dataid = data.dataid \n";
	kpiSQL += " where data.dataid in \n";
	kpiSQL += "  ( select dataid from @IDLIST) \n";
	if(dateSQL.length > 0 )
	kpiSQL += " AND ("+dateSQL+") \n"  
	if(y.length > 0)
	kpiSQL += "		and datepart(yy, [time])  ='"+y+"'\n";
	if(m.length > 0)
	kpiSQL += "		and datepart(mm, [time])  ='"+m+"'\n";
	if(year.length>0)
	kpiSQL += "	and datepart(yy, [time]) ='"+year+"'\n";
	else
	kpiSQL += "	and [time] between '"+dyf+"' and '"+dyt+"' \n";
	kpiSQL += " group by datepart(week, data.[time]) ,dataheader.legend \n";
	kpiSQL += " select * from @KHI order by TotalAvg  \n";

	debug_print( "getKPIWeedly() kpiSQL: <textarea rows=10 cols=100>"+ kpiSQL +"</textarea>"  );

	var formula = ""
	if(data["kpidata"][kpiid] != null)
		formula = data["kpidata"][kpiid]["formula"] 
	else
		formula = "V";	
	
	
	thisrc = Server.CreateObject("ADODB.Recordset")
	thisrc.Open (kpiSQL, adoCon)
	if(!thisrc.EOF)
	{
		if(data["kpidata"][kpiid] ==null)
		{
			data["kpidata"][kpiid] = new Array();
		}
		if(data["kpidata"][kpiid]["weekno"] == null) data["kpidata"][kpiid]["weekno"]= new Array();
		allavg = 0 + thisrc("allavg")
		allavg = eval(formula.replace("V",allavg));
		
		data["kpidata"][kpiid]["totalavg"] = allavg
		
		while(!thisrc.EOF)
		{
			

			weekavg = 0+thisrc("weekavg")
			var TotalAvg = 0+ thisrc("totalAvg");
			var Average = 0+thisrc("Average");
			weekavg = eval(formula.replace("V",weekavg));
			TotalAvg = eval(formula.replace("V",TotalAvg));
			Average = eval(formula.replace("V",Average));
			
			week = ""+ thisrc("week")
			var Legendname = ""+thisrc("Legend")
			var dataid = ""+thisrc("dataid");
			
			data["kpidata"][kpiid]["weekno"][week] = weekavg

			if(data["khidata"] == null) data["khidata"] = new Array();
				LegendID = Legendname.toUpperCase()
				if(data["kpidata"][kpiid]["llist"] == null) data["kpidata"][kpiid]["llist"] = new Array();
				var ll = data["kpidata"][kpiid]["llist"].length;
				var linlist = false;
				for(x = 0 ; x < ll ; x++)
				{
					if(data["kpidata"][kpiid]["llist"][x] ==  LegendID)
					{
						linlist = true;
						break;
					}
				}
				if(! linlist)
				data["kpidata"][kpiid]["llist"][data["kpidata"][kpiid]["llist"].length++] =  LegendID;

				if(data["khidata"][LegendID] ==null)
				{
					data["khidata"][LegendID] = new Array();
				}
				data["khidata"][LegendID]["legend"] = Legendname
				data["khidata"][LegendID]["Average"] = TotalAvg
				data["khidata"][LegendID]["dataid"] = dataid
				if(data["khidata"][LegendID]["weekno"] == null) data["khidata"][LegendID]["weekno"] = new Array();
					data["khidata"][LegendID]["weekno"][week] = Average

			thisrc.moveNext();

		}
	}
	

	kpiSQL = " DECLARE @KHI table ( \n";
	kpiSQL += " [Legend] [varchar](300), \n";
	kpiSQL += " [dataid] [int], \n";
	kpiSQL += " [week] [varchar](10), \n";
	kpiSQL += " [weekavg] [float], \n";
	kpiSQL += " [TotalAvg] [float], \n";
	kpiSQL += " [Average] [float] \n";
	kpiSQL += " ); \n";
	kpiSQL += " DECLARE @KHIWEEK table( \n";
	kpiSQL += " [week] varchar (10), \n";
	kpiSQL += " [weekavg] [float] \n";
	kpiSQL += " ) \n";
	kpiSQL += "declare @allavg float;\n";
	kpiSQL += "	DECLARE @IDLIST table\n";
	kpiSQL += "(\n";
	kpiSQL += "[dataid] [int]\n";
	kpiSQL += ",[Legend] [varchar](255)";
	kpiSQL += ")\n";
	kpiSQL += " set nocount on; \n";
	kpiSQL += " insert into @IDLIST ([dataid],[Legend])  \n";
	kpiSQL += " ( select h.dataid,h.Legend from "+kpidh+" h \n";
	kpiSQL += " , "+kpidata+" d  \n";
	kpiSQL += " where d.dataid = h.dataid and \n";
	kpiSQL +=  filterSQL +"\n";
	kpiSQL += " group by h.dataid,[Legend]  having sum(d.value)/sum(d.total) > 0 ) \n";
	
	
	kpiSQL += " set nocount on; \n";
	kpiSQL += " insert into @KHIWEEK ([week],[weekavg]) \n";
	kpiSQL += " select datepart(dw,[time]) as weekno, sum(value)/sum(total) as Average from "+ kpidata+" \n";
	kpiSQL += "	where dataid in \n";
	kpiSQL += "  ( select dataid from @IDLIST) \n";
	if(dateSQL.length > 0 )
	kpiSQL += " AND ("+dateSQL+") \n"  
	if(y.length > 0)
	kpiSQL += "		and datepart(yy, [time])  ='"+y+"'\n";
	if(m.length > 0)
	kpiSQL += "		and datepart(mm, [time])  ='"+m+"'\n";
	if(year.length>0)
	kpiSQL += "	and datepart(yy, [time]) ='"+year+"'\n";
	else
	kpiSQL += "	and [time] between '"+dyf+"' and '"+dyt+"' \n";

	kpiSQL += " group by datepart(dw,[time])  \n";
	
	kpiSQL += " set nocount on; \n";
	kpiSQL += " Insert into @KHI ( Legend,Dataid, [week],TotalAvg,weekavg, Average) \n";
	kpiSQL += " select dataheader.legend,max(dataheader.dataid) as dataid,datepart(dw, data.[time]) as week \n";
	kpiSQL += " ,(select sum(value)/sum(total) from "+kpidata+" data \n";
	kpiSQL += " where dataid in \n";
	kpiSQL += "  ( select dataid from @IDLIST where legend =dataheader.legend) \n";

	if(dateSQL.length > 0 )
	kpiSQL += " AND ("+dateSQL+") \n"  
	if(y.length > 0)
	kpiSQL += "		and datepart(yy, [time])  ='"+y+"'\n";
	if(m.length > 0)
	kpiSQL += "		and datepart(mm, [time])  ='"+m+"'\n";
	if(year.length>0)
	kpiSQL += "	and datepart(yy, [time]) ='"+year+"'\n";
	else
	kpiSQL += "	and [time] between '"+dyf+"' and '"+dyt+"' \n";
	kpiSQL += " ) as Average \n";
	kpiSQL += " ,(select weekavg from @khiweek \n";
	kpiSQL += " where [week] = datepart(dw, data.[time]) \n";
	kpiSQL += " ) \n";
	kpiSQL += " ,sum(value)/sum(total) as Average from "+kpidata+" as data \n";
	kpiSQL += " left join "+kpidh+" as dataheader \n";
	kpiSQL += " on dataheader.dataid = data.dataid \n";
	kpiSQL += " where data.dataid in \n";
	kpiSQL += "  ( select dataid from @IDLIST) \n";
	if(dateSQL.length > 0 )
	kpiSQL += " AND ("+dateSQL+") \n"  
	if(y.length > 0)
	kpiSQL += "		and datepart(yy, [time])  ='"+y+"'\n";
	if(m.length > 0)
	kpiSQL += "		and datepart(mm, [time])  ='"+m+"'\n";
	kpiSQL += " group by datepart(dw, data.[time]) ,dataheader.legend \n";
	kpiSQL += " select * from @KHI order by TotalAvg  \n";


	debug_print( "getKPIWeedly() weekday kpiSQL: <textarea rows=10 cols=100>"+ kpiSQL +"</textarea>"  );

	
	
	
	thisrc = Server.CreateObject("ADODB.Recordset")
	thisrc.Open (kpiSQL, adoCon)
	if(!thisrc.EOF)
	{
		if(data["kpidata"][kpiid] ==null)
		{
			data["kpidata"][kpiid] = new Array();
		}
		if(data["kpidata"][kpiid]["weekday"] == null) data["kpidata"][kpiid]["weekday"]= new Array();
		
		while(!thisrc.EOF)
		{
			

			weekavg = 0+thisrc("weekavg")
			var TotalAvg = 0+ thisrc("totalAvg");
			var Average = 0+thisrc("Average");
			weekavg = eval(formula.replace("V",weekavg));
			TotalAvg = eval(formula.replace("V",TotalAvg));
			Average = eval(formula.replace("V",Average));
			
			
			week = ""+ thisrc("week")
			var Legendname = ""+thisrc("Legend")
			var dataid = ""+thisrc("dataid");
			
			data["kpidata"][kpiid]["weekday"][week] = weekavg

			if(data["khidata"] == null) data["khidata"] = new Array();
				LegendID = Legendname.toUpperCase()
				if(data["kpidata"][kpiid]["llist"] == null) data["kpidata"][kpiid]["llist"] = new Array();
								var ll = data["kpidata"][kpiid]["llist"].length;
				var linlist = false;
				for(x = 0 ; x < ll ; x++)
				{
					if(data["kpidata"][kpiid]["llist"][x] ==  LegendID)
					{
						linlist = true;
						break;
					}
				}
				if(! linlist)
				data["kpidata"][kpiid]["llist"][data["kpidata"][kpiid]["llist"].length++] =  LegendID;

				if(data["khidata"][LegendID] ==null)
				{
					data["khidata"][LegendID] = new Array();
				}
				data["khidata"][LegendID]["legend"] = Legendname
				data["khidata"][LegendID]["Average"] = TotalAvg
				data["khidata"][LegendID]["dataid"] = dataid
				if(data["khidata"][LegendID]["weekday"] == null) data["khidata"][LegendID]["weekday"] = new Array();
					data["khidata"][LegendID]["weekday"][week] = Average

			thisrc.moveNext();

		}
		
	}
	
	thisrc.close();
	thisrc = null
	return allavg
}

function getKPIFilter(kpiID)
{
	getkpiSQL = "select * from "+kpiks+" where kpi_id='"+kpiID+"'"
	//Intialise the ADO recordset object
	thirs = Server.CreateObject("ADODB.Recordset")
	thirs.Open(getkpiSQL, adoCon)
	if( thirs .EOF ){
		error =1;
		err_msg("KPI Setting error","Can't find KPI Setting..");
	}
	else
	{
		kpidfrom = ""+ thirs("kpi_date_from");
		kpidto =  ""+ thirs("kpi_date_to");
		return ""+thirs ("kpi_filter");
	}
	thirs.Close()
	thirs =null
}

//KHI


function getKHI(kpiID)
{
dbd_print("getKHI("+kpiID+")")
	if(error) return;
	getkpiSQL = "select * from "+kpiks+" where kpi_id='"+kpiID+"'"
	//Intialise the ADO recordset object
	rsCommon = Server.CreateObject("ADODB.Recordset")
	rsCommon.Open(getkpiSQL, adoCon)
	if( rsCommon.EOF ){
		error =1;
		err_msg("KPI Setting error","Can't find KPI Setting..");
	}
	else
	{
		if(data["kpidata"] ==null)
		{
			data["kpidata"] = new Array();
		}	
		if(data["kpidata"][kpiID] == null) data["kpidata"][kpiID] = new Array();
		
		title = ""+rsCommon("kpi_title")
		name = "" +rsCommon("kpi_name");
		
		if(""+rsCommon("kpi_date_from") != "null" )
		dfrom =  ""+rsCommon("kpi_date_from");
		if(""+rsCommon("kpi_date_to") != "null")
		dto = ""+rsCommon("kpi_date_to");

		topx = 0+rsCommon("kpi_topx");
		unit = ""+rsCommon("kpi_unit");
		data["kpidata"][kpiID]["title"] = title
		data["kpidata"][kpiID]["name"] = name
		data["kpidata"][kpiID]["unit"] = unit
		var topxSQL = "";
		if(topx > 0 )
		{
			topxSQL = " top " +topx
		}
		label_color = ""+rsCommon("kpi_label_color");
		var legend_replace = ""+ rsCommon("kpi_legend_replace");
		
		formula = ""+rsCommon("kpi_formula");
		if(formula.length == 0 )
			formula = "V";
			

		viewAvg =0+rsCommon("kpi_view_avg");
		viewSample=0 + rsCommon("kpi_view_sample");
		viewEvent=0+ rsCommon("kpi_view_event");
		viewUptimes=0+rsCommon("kpi_view_sysuptime");
		
		var filter = ""+rsCommon("kpi_filter");
		var getmachine = ""+ rsCommon("kpi_getmachine");

		filterSQL = getFilters(filter)
		dateSQL = "";
		if(dfrom.length > 0 || dto.length > 0)
		{
			if(dfrom.length > 0)
				dateSQL = "time >= '" + dfrom +"'"
			if(dto.length > 0 )
			{
				if(dateSQL.length > 0 )
				dateSQL = dateSQL +" AND " + " time <= '" + dto+"'";
				else
				dateSQL = " time <= '" + dto +"'"
			}
		}
		
	//http://www.sqlteam.com/article/temporary-tables

	kpiSQL = " DECLARE @KHI table ( \n" 
	+"	[dataid] [int],\n" 
	+"	[AllAvg] [float],\n" 
	+"		[Average] [float],\n" 
	+"		[Value] [float],\n" 
	+"		[Total] [bigint] ,\n" 
	+"		[Legend] [varchar](255)\n" 
	+"	); ";		
	kpiSQL += "	DECLARE @IDLIST table\n";
	kpiSQL += "(\n";
	kpiSQL += "[dataid] [int]\n";
	kpiSQL += ",[Legend] [varchar](255)";
	kpiSQL += ")\n";
	kpiSQL += " set nocount on; \n";
	kpiSQL += " insert into @IDLIST ([dataid],[Legend] )  \n";
	kpiSQL += " ( select h.dataid,h.Legend from "+kpidh+" h \n";
	kpiSQL += " , "+kpidata+" d  \n";
	kpiSQL += " where d.dataid = h.dataid and \n";
	kpiSQL +=  filterSQL +"\n";
	kpiSQL += " group by h.dataid,[Legend]  having sum(d.value)/sum(d.total) > 0 ) \n";
	
	kpiSQL += " SET NOCOUNT ON; \n";			
	kpiSQL += "		declare @allavg as float; \n";
	kpiSQL += " select @allavg = (select sum(value)/sum(total) from "+kpidata+"  \n";
	kpiSQL += " where dataid in \n";
	kpiSQL += "  ( select dataid from @IDLIST) \n";

	if(dateSQL.length > 0 )
	kpiSQL += " AND ("+dateSQL+") \n"  
	if(y.length > 0)
	kpiSQL += "		and datepart(yy, [time])  ='"+y+"'\n";
	if(m.length > 0)
	kpiSQL += "		and datepart(mm, [time])  ='"+m+"'\n";
	if(year.length > 0)
	kpiSQL += "		and datepart(yy, [time]) ='"+year+"'\n";
	else
	kpiSQL += "	and [time] between '"+dyf+"' and '"+dyt+"' \n";

	kpiSQL += " ) ;\n";
	//http://topic.csdn.net/t/20040221/21/2761007.html
	//經過我一番查找,終於發現要在每個Insert語句之前都加一句set   nocount   on  
	//  也就是在游標循環裡面加一句

	kpiSQL += " SET NOCOUNT ON; \n";
	kpiSQL += " Insert into @KHI (Dataid, Allavg, Average,Value, Total, Legend) \n"

	kpiSQL += " SELECT  max(dataid) \n" ;
	kpiSQL += " ,@allavg as AllAvg \n";
	
	kpiSQL += " ,(select sum(value)/sum(total) from "+kpidata+" data \n";
	kpiSQL += " where dataid in \n";
	kpiSQL += "  ( select dataid from @IDLIST where legend = h.legend) \n";

	if(dateSQL.length > 0 )
	kpiSQL += " AND ("+dateSQL+") \n"  
	if(y.length > 0)
	kpiSQL += "		and datepart(yy, [time])  ='"+y+"'\n";
	if(m.length > 0)
	kpiSQL += "		and datepart(mm, [time])  ='"+m+"'\n";
	if(year.length > 0)
	kpiSQL += "		and datepart(yy, [time]) ='"+year+"'\n";
	else
	kpiSQL += "	and [time] between '"+dyf+"' and '"+dyt+"' \n";
		
	kpiSQL += "  ) as Average \n";
	kpiSQL += " ,(select sum(Value) from "+kpidata+" data \n";
	kpiSQL += " where dataid in \n";
	kpiSQL += "  ( select dataid from @IDLIST where legend = h.legend) \n";
	if(dateSQL.length > 0 )
	kpiSQL += " AND ("+dateSQL+") \n"  
	if(y.length > 0)
	kpiSQL += "		and datepart(yy, [time])  ='"+y+"'\n";
	if(m.length > 0)
	kpiSQL += "		and datepart(mm, [time])  ='"+m+"'\n";
	if(year.length > 0)
	kpiSQL += "		and datepart(yy, [time]) ='"+year+"'\n";
	else
	kpiSQL += "	and [time] between '"+dyf+"' and '"+dyt+"' \n";
	
	kpiSQL += "  ) as Value \n";
	kpiSQL += " ,(select sum(total) from "+kpidata+" data \n";
	kpiSQL += " where dataid in \n";
	kpiSQL += "  ( select dataid from @IDLIST where legend = h.legend) \n";
	if(dateSQL.length > 0 )
	kpiSQL += " AND ("+dateSQL+") \n"  
	if(y.length > 0)
	kpiSQL += "		and datepart(yy, [time])  ='"+y+"'\n";
	if(m.length > 0)
	kpiSQL += "		and datepart(mm, [time])  ='"+m+"'\n";
	if(year.length > 0)
	kpiSQL += "		and datepart(yy, [time]) ='"+year+"'\n";
	else
	kpiSQL += "	and [time] between '"+dyf+"' and '"+dyt+"' \n";
	kpiSQL += "  ) as Sample \n";
	kpiSQL += " ,[Legend] \n";
	kpiSQL += "   FROM "+kpidh+" h \n";
	kpiSQL += " where \n";
	kpiSQL += "dataid in (select dataid from @IDLIST) \n";
//	kpiSQL += filterSQL +"\n";
	kpiSQL += " Group by h.legend; \n";
	kpiSQL += " SET NOCOUNT OFF; \n";
	kpiSQL += " select "+ topxSQL +" * from @KHI where Average > 0 \n";
	kpiSQL += " order by average , total ; \n";


debug_print( "getKHI() kpiSQL: <textarea rows=10 cols=100>"+ kpiSQL +"</textarea>" );
	//if(data[khilist] == null) data[khilist] = new Array();
	//if(data[khilist][kpiID] == null) data[khilist][kpiID] = new Array();
	
	data["mlist"] = new Array();
	data["llist"] = new Array();

		kphrs = Server.CreateObject("ADODB.Recordset");
try{
			//Query the database
			kphrs.Open(kpiSQL , adoCon)


			if( !kphrs.EOF ){
				allavg = 0+kphrs("allavg");
				allavg = eval(formula.replace("V",allavg));
				
				allavg = numberformat(allavg,3) //Math.round(1000*allavg )/1000;
				
				while (!kphrs.EOF ) {
					var Legendname =new String(kphrs("Legend"))
					Average = 0+kphrs("Average")
					total = 0+kphrs("Total")
					dataid = 0+kphrs("dataid");
					Average = eval(formula.replace("V",Average));

					machine = ""+kphrs("Legend");
					machine = xmlReplace(getmachine,'machine',machine);
					//Response.write(legend_replace)
					//legend_replace = legend_replace.replace(/\\/,"\\\\")
					legendview = xmlReplace(legend_replace,'label',Legendname);
				machineID = machine.toUpperCase()
				LegendID = Legendname.toUpperCase()
				data["mlist"][data["mlist"].length++] = machineID;
				data["llist"][data["llist"].length++] =  LegendID;
				if(data[machineID] == null){
					data[machineID] = new Array();
				}
				if(data[LegendID] ==null)
				{
					data[LegendID] = new Array();
				}
				data[LegendID]["legend"] = legendview
				data[LegendID]["Average"] = Average
				data[LegendID]["machine"] = machine
				data[LegendID]["dataid"] = dataid
				data[LegendID]["total"] = total
				if(data[machineID]["Legend"] == null) data[machineID]["Legend"] = new Array();
				data[machineID]["Legend"][data[machineID]["Legend"].length++] = Legendname.toUpperCase();

				kphrs.MoveNext();
				}

			}else
			{
			
			}
	}
	catch(e)
	{
		kpiSQL = utf8(kpiSQL);
		err_msg ("Get_KHI Error", "error msg : <BR>" + e.description+"<HR>" 
		+"<HR>kpiSQL <textarea rows=10 cols=100>"+ kpiSQL +"</textarea><HR>")
		Response.end()
	}
	kphrs = null
	rsCommon = null
	}
	
}

function getUptimes()
{
dbd_print("getUptimes()")
	if(error) return;
		var machinelist = "";
		machinelist = "'" + data["mlist"].join("','") +"'";
		if(data["mlist"].length > 0)
		{
			//search it.
			//Intialise the ADO recordset object
			mrc = Server.CreateObject("ADODB.Recordset")

			sql = "SELECT [MachineName] ";
			sql +="	,(select top 1 Lastval from ["+netiqDBName+"].[dbo].[DataHeader] dh1 where dh1.MachineName = dh.MachineName and HiddenLegend LIKE '%Server Uptime%' order by ModificationTime Desc) as  LastVal ";
			sql +="			  FROM ["+netiqDBName+"].[dbo].[DataHeader] dh";
			sql +="				where HiddenLegend LIKE '%Server Uptime%' ";
			sql +="				and MachineName IN ("+machinelist+")  ";
			sql +="				Group by MachineName ";


	debug_print( "getUptimes() sql: <textarea rows=10 cols=100>"+ sql +"</textarea>"  );


			mrc.Open (sql, adoCon)
			while (!mrc.EOF ) {
				thism = ""+mrc("MachineName");
				thism = thism.toUpperCase();
				data[thism]["Uptime"] = 0 + mrc("LastVal");
//Response.write(thism +"="+data[thism]["LastVal"]+"<HR>");
				mrc.MoveNext();
			}
			mrc.close();
		}
		mrc=null
}

function getEvents()
{
dbd_print("getEvents()")
	if(error) return;
		var machinelist = "";
		machinelist = "'" + data["mlist"].join("','") +"'";
		if(data["mlist"].length > 0)
		{
			//search it.
			//Intialise the ADO recordset object
			mrc = Server.CreateObject("ADODB.Recordset")

			sql = "SELECT count(*) as event,MachineName  FROM "+netiqDBName+".dbo.Event where Status=0 and MachineName IN ("+machinelist+") Group by MachineName"; 


	debug_print( "getEvents() sql: <textarea rows=10 cols=100>"+ sql +"</textarea>"  );

			mrc.Open (sql, adoCon)
			while (!mrc.EOF ) {
				thism = ""+mrc("MachineName");
				thism = thism.toUpperCase();
				data[thism]["Event"] = 0 + mrc("event");
//Response.write(thism +"="+data[thism]["Event"]+"<HR>");
				mrc.MoveNext();
			}
			mrc.close();
		}
		mrc = null
}

//function.

function get_monthlist(url)
{
dbd_print("get_monthlist()")


	if(data["mlist"] == null) data["mlist"] = new Array();
	if(year.length > 0)
	{
			dbd_print("for "+year )

		for(i=1;i<=12;i++)
		{
			m = (i<10) ? ("0"+i) : i;
			thismonth = year + "/" + m
			data["mlist"][thismonth] = new Array(); 
//			dbd_print("-"+thismonth);
			//mlist +="<th>"+thismonth.right(5)+"</th>";
			mlist +="<th><a href='"+url+"&y="+year+"&m="+ m+"'>"+thismonth.right(5)+"</a></th>"
		}
	}
	else
	{
			var d = new Date()
			var lastmonth =d.getMonth();
		dbd_print("Monlist default: " + d);
		for(i = 0; i<12; i ++){
			//new Date(year, month, date[, hours[, minutes[, seconds[,ms]]]]) 
			//http://msdn2.microsoft.com/en-us/library/cd9w2te4.aspx
			
				var m =lastmonth -i;
				var thismonth = new Date(d.getYear(), m , 1)
				var vm = thismonth.getMonth()+1

				var vm= (vm ==0 ) ? 12 : vm ;
				vm = (vm<10) ? ("0"+vm) : vm;
				data["mlist"][thismonth.getYear()+"/"+vm] = new Array();
				pm = ""+thismonth.getYear()+"/"+vm
				mlist +="<th><a href='"+url+"&y="+thismonth.getYear()+"&m="+ vm+"'>"+pm.right(5)+"</a></th>";
				
//				dbd_print("-"+thismonth.getYear()+"/"+vm);
		}
				
	}
	return mlist;
}
function get_weekdaylist()
{

		for(i = 1; i<=7; i++){
			wdlist += "<th>"+gsWeekNames[i]+"</th>\n"
		}
}				
function get_weeknolist()
{
if(data["weeklist"] == null )data["weeklist"] = new Array();
dbd_print("getWeekList")
	//http://javascript.about.com/library/bllday.htm
	var janone = new Date(y,0,1);
	var shiftone = 0;
	if(janone.getWeek() == 0)
	{
		shiftone = 1;
	}
	firstd = new Date(y, m-1, 1);
	var lastd = new Date(y, m, 0);

	thisweekno = firstd.getWeek() + shiftone;
	thisd = firstd
	dbd_print("firstd:" +firstd)
	dbd_print("thisweekno:" +thisweekno)
	for (var i=0; i<7; i++) {
	//http://www.irt.org/script/1127.htm
		sms = thisd.getTime() - ( 24*60*60*1000*(thisd.getDay())); 
		s  = new Date(sms);
		if(s.getTime() < firstd.getTime()) s = firstd;

		e = new Date(sms+24*60*60*1000*6);
		if(e.getTime() >= lastd.getTime())
		{
		e = lastd;
		i = 7
		}
		dbd_print("thisweekno: " +  thisweekno +"@"+s.getDate() + "-" + e.getDate())
		data["weeklist"][thisweekno] = new Array();
		data["weeklist"][thisweekno]["name"] = s.getDate() + "-" + e.getDate()
		weeknolist += "<th>"+s.getDate() + "-" + e.getDate()+"</th>"
		thisweekno++;

		if(thisd.getTime() < lastd.getTime() )
		{		
		thisd = new Date(thisd.getTime() + (7 * 86400000));
		}
		else
		{
			thisd = lastd
		}
	}	
	//week5data = weekdata
	//http://blogs.msdn.com/jaiprakash/archive/2006/12/28/for-in-loop-in-jscript.aspx
	//for(week in weekdata)
	//Response.write(weekdata[week].name);
	
}
function getTarget(target, thisyear)
{
dbd_print("getTarget("+target+","+thisyear+")")
	var xmlDoc = new ActiveXObject("Msxml2.DOMDocument.3.0");
	xmlDoc.async = false;
	xmlDoc.loadXML(target);
	if (xmlDoc.parseError.errorCode != 0) {
	   var myErr = xmlDoc.parseError;
	   Response.write("You have error " + myErr.reason);
	} else {
		var t = 0;
			var l=xmlDoc.getElementsByTagName('target');
			prey = 0
			for (i=0;i<l.length;i++)
			{
				
				targety = parseFloat(l.item(i).getElementsByTagName("y").item(0).text)
				v = parseFloat(l.item(i).getElementsByTagName("v").item(0).text)
				if(thisyear)
				{
					if(thisyear == targety) t = v
				}else
				{
					if(targety > prey ) t = v
					prey = targety
				}
			}
			if(t > 0 ) t = numberformat(t,2)
			else
			t = ""
			return t;
	}
}


function getColor(label_color, v)
{
dbd_print("getColor("+label_color+","+v+")")
	var xmlDoc = new ActiveXObject("Msxml2.DOMDocument.3.0");
	xmlDoc.async = false;
	xmlDoc.loadXML(label_color);
	if (xmlDoc.parseError.errorCode != 0) {
	   var myErr = xmlDoc.parseError;
	   Response.write("You have error " + myErr.reason);
	} else {
		var color = "";
			var l=xmlDoc.getElementsByTagName('l');
			for (i=0;i<l.length;i++)
			{
				
				f = parseFloat(l.item(i).getElementsByTagName("f").item(0).text)
				t = parseFloat(l.item(i).getElementsByTagName("t").item(0).text)
				c = l.item(i).getElementsByTagName("c").item(0).text
				if(f && t)
				{
					if(f < t)
					{
						if(v > f && v <= t)
						{
							color = c;
						}
					}else
					{
						if(v > t && v <= f)
						{
							color = c;
						}
					}
				}
				else if(f)
				{
					if(v >f)
					{
						color = c;
					}
				}
				else if(t)
				{
					if (v<=t)
					{
						color = c;
					}
				}
					
			}
			return color;
	}
}

function getFilters(filter)
{
dbd_print("getFilters("+filter+")")
try{
	var filterSQL = "";
		var xmlDoc = new ActiveXObject("Msxml2.DOMDocument.3.0");
		xmlDoc.async = false;
		xmlDoc.loadXML(filter);
		if (xmlDoc.parseError.errorCode != 0) {
		   var myErr = xmlDoc.parseError;
		   Response.write("You have error " + myErr.reason);
		} else {
				var x=xmlDoc.getElementsByTagName('filter');
				for (i=0;i<x.length;i++)
				  {
					thisv = x.item(i).text 
					thisv = thisv.replace(/KS=/g,"KPNAME=");
					thisv = thisv.replace(/LG=/g, "Legend=");
					thisv = thisv.replace(/KSL/g , "KPNAME LIKE ");
					thisv = thisv.replace(/LGL/g , "Legend LIKE ");
					if(!/^#/.test(thisv))
					{
						filterSQL += ((filterSQL)? " OR " : "") +" ( "+ thisv + " ) "
					}
				  }
		}
		if(filterSQL.length > 0) filterSQL = " ( "+ filterSQL +" ) "
		return filterSQL
	}
	catch(e)
	{
	err_msg("getFilters Error","error msg: " +e.description 
	+"<HR>filter <textarea rows=10 cols=100>"+ filter +"</textarea><HR>"
	)	
	}
}


function GetDB()
{
	objFSO =  new ActiveXObject("Scripting.FileSystemObject")
		strPath = Server.MapPath(Request.ServerVariables("PATH_INFO"))
		strPath = strPath.substr(0, strPath.lastIndexOf("\\"))
		thisconfig = strPath+"\\config.xml"
	var xmlDoc = new ActiveXObject("Msxml2.DOMDocument.3.0");
	xmlDoc.async = false;
	xmlDoc.load(thisconfig);
	if (xmlDoc.parseError.errorCode != 0) {
	   var myErr = xmlDoc.parseError;
	   errmsg("You have error " + myErr.reason);
	} else {
		thisdb = xmlDoc.selectSingleNode("//db");
		strSQLServerName = ""+thisdb.getElementsByTagName("server").item(0).text;		//Holds the name of the SQL Server
		strSQLDBUserName = ""+thisdb.getElementsByTagName("username").item(0).text;		//Holds the user name (for SQL Server Authentication)
		strSQLDBPassword =	""+thisdb.getElementsByTagName("password").item(0).text;	//Holds the password (for SQL Server Authentication)
		strSQLDBName =	""+thisdb.getElementsByTagName("fskpi").item(0).text;	//Holds name of a database on the server
		strSQLPort = ""+thisdb.getElementsByTagName("port").item(0).text;
		netiqDBName = ""+thisdb.getElementsByTagName("qdb").item(0).text;
	}

}

//khi

function getmstatus(id)
{
	id = parseInt(id)
	switch(id)
	{
		case 4:
		case 6:
		case 268435462:
		case 268435460:
		case -1879048188:
			status = "Connected"
		break;
		case 268435524:
		case -1879048124:
		case 70:
			status = "<font color=red>DisConnected</font>"
		break;
		case 268451846:
		case -1879031804:
			status = "<font color=red>Maintenance</font>"
		break;			
		case 268451908:
			status = "<font color=red>DisConnected<BR/>Maintenance</font>"
		break;	
		default:
			status = id
		break;
	}
	return status;
}
function getjstatus(id)
{
	id = parseInt(id)
	switch(id)
	{
		case 16:
		case 16777232:
		case 17825808:
		case 22020112:
			status =  "Closed"
		break;
		case 32:
			status = "Pending"
		break;
		case 2:
			status = "Pending(Start)"
		break;
		case 520:
		case 1544:
			status = "Pending(Stop)"
		break;
		case 1:
			status = "Running"
			break;
		case 513:
		case 16777729:
			status = "Running(Active)";
			break;
		case 1537:
		case 4195841:
			status = "Running <font color=red>(Inactive)</font>"
			break;
		case 4:
		case 1048580:
		case 4194308:
		case 16777220:
		case 16809988:
		case 17825796:
		case 20971524:
		case 22020100:
			status = "<font color=red>Stopped</font>"
			break;
		default:
			status = id;
		break;
}
	
	return status;
}

//no use.

function getKPIAvg(xmlfilter,dfrom,dto)
{
dbd_print("getKPIAvg: "+ "<BR>xmlfilter"+xmlfilter +"<BR>dfrom:"+dfrom,"<BR>dto:"+dto )
	if(error) return;
	filterSQL = getFilters(xmlfilter) 
	dateSQL = "";
	if(dfrom.length > 0 || dto.length > 0)
	{
		if(dfrom.length > 0)
			dateSQL = "time >= '" + dfrom +"'"
		if(dto.length > 0 )
		{
			if(dateSQL.length > 0 )
			dateSQL = dateSQL +" AND " + " time <= '" + dto+"'";
			else
			dateSQL = " time <= '" + dto +"'"
		}
	}
	kpiSQL = " select sum(value)/sum(total) as Average from "+kpidata+"  \n";
	kpiSQL += " where dataid in \n";
	kpiSQL += " ( \n";
	kpiSQL += " select h.dataid from "+kpidh+" h , "+kpidata+" d  \n";
	kpiSQL += " where d.dataid = h.dataid  and \n";
	kpiSQL +=  filterSQL +"\n";

	kpiSQL += " group by h.dataid \n"  
	kpiSQL += " having sum(d.value)/sum(d.total) > 0 \n"  
	kpiSQL += " )  \n";
	if(dateSQL.length > 0 )
	kpiSQL += " AND ("+dateSQL+") ;\n"  
	if(year.length > 0)
	kpiSQL += "		and datepart(yy, [time]) ='"+year+"'\n";
	else
	kpiSQL += "	and [time] between '"+dyf+"' and '"+dyt+"' \n";

	thisrc = Server.CreateObject("ADODB.Recordset")
	thisrc.Open (kpiSQL, adoCon)
	if(!thisrc.EOF)
	{
		avg = 0+thisrc("Average")
	}
	else
	{
		avg = -1
	}
	var formula = ""
	if(data["kpidata"][kpiid] != null)
		formula = data["kpidata"][kpiid]["formula"] 
	else
		formula = "V";
		
	avg = eval(formula.replace("V",avg));
	
	debug_print( "getKPIAvg() kpiSQL: <textarea rows=10 cols=100>"+ kpiSQL +"</textarea>"  );

		thisrc.close();
	thisrc = null
	return avg
}

%>