<!--#include file="global_util.asp" -->
<!--#include file="util.get.asp" -->
<!--#include file="util.print.asp" -->

<%
function Grouplist()
{
dbd_print("Get GroupList")
	if(error) return;
		if(data["glist"]== null) data["glist"] = new Array();		
	rc = Server.CreateObject("ADODB.Recordset")
		sql = "SELECT g.[group_id] ";
	    sql += "  ,g.[group_name] ";
		sql += "  FROM [group_setting] g \n";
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




function err_msg(title, msg)
{
		Response.write("<table width=70% align=center>");
		Response.write("<tr><th>"+title+"</th></tr>");
		Response.write("<tr><td class=catHeader><font color=red>"+msg + "</td></tr>");
		Response.write("</table>");
		Response.End();
	error = 1;
}



function xmlReplace(xml,label,legend)
{
try{
dbd_print("xmlReplace("+xml+","+label+","+legend+")")
//Response.write(xml + "<HR>");
	var xmlDoc = new ActiveXObject("Msxml2.DOMDocument.3.0");
	xmlDoc.async = false;
	xmlDoc.loadXML(xml);
	if (xmlDoc.parseError.errorCode != 0) {
	   var myErr = xmlDoc.parseError;
	   debug_print(xml +"<HR>"+label +"<HR>"+legend +"<HR>");
	   err_msg("You have error " + myErr.reason);
	} else {
			var x=xmlDoc.getElementsByTagName(label);
//Response.write(x.length + "<HR>");
			for (i=0;i<x.length;i++)
			  {
				thisf = x.item(i).getElementsByTagName("f").item(0).text
				search = eval("/" + thisf + "/g");
			
				thisr = x.item(i).getElementsByTagName("r").item(0).text
				replace = eval("\"" + thisr + "\"");
dbd_print("search:"+search +"<HR>" +"thisr:"+thisr +"<HR>"+"legend:" +legend+"<HR>")
				legend = legend.replace(search, thisr);
			  }
	}
	return legend
	}
	catch(e)
	{	
		
		err_msg( "xmlReplace Error","err msg:"+e.description
				+"<HR>xml <textarea rows=10 cols=100>"+ xml +"</textarea><HR>"
				+"label:" + label+"<HR>"
				+"legend:"+ legend)
	}
}

function debug_print(msg)
{
if(debug)
	Response.write("<span class=grey> " + msg + "</span><HR>");
}
function dbd_print(msg)
{
if(debugdetail)
	Response.write("<span class=gensmall> " + msg + "</span><HR>");
}

function saveG()
{
	try{
	

	name = (""+Request.Form("name")).replace(/'/g,"''")
	if(""+Request.Form("view")!= "undefined")
	view = parseInt(Request.Form("view"))
	else
	view =0
	
	if(""+Request.Form("unit")!= "undefined")
	unit = ""+Request.Form("unit")
	else
	unit ="%"	
	
	if(""+Request.Form("gweight")!= "undefined")
	gweight = ""+Request.Form("gweight")
	else
	gweight ="1"	
	
	clist = (""+Request.Form("clist")).split(";;")
	ktlist = (""+Request.Form("ktlist")).split(";;")
	kpilist = (""+Request.Form("kpilist")).split(";;")
	var klist = new Array()
	for(i=0; i < kpilist.length; i++)
	{
		v = kpilist[i].replace(/,/,"','")
		klist[klist.length] = "'" + v + "'"
		
	}
//	Response.write(klist);
	var cxml = "<w>";
	var ktxml = "<targets>";

		for (i= 0; i< clist.length; i++)
		{
			thisv = clist[i];
			v = thisv.split(",")
			cxml += "<l><f>"+v[0]+"</f><t>"+v[1]+"</t><c>"+v[2]+"</c></l>\n"
		}
		cxml += "</w>"
		
		for (i= 0; i< ktlist.length; i++)
		{
			thisv = ktlist[i];
			v = thisv.split(",")
			ktxml += "<target><y>"+v[0]+"</y><v>"+v[1]+"</v></target>\n"
		}
		ktxml += "</targets>"
		var q = ""
		if(gid=='newg')
		{
			//insert
			q = "insert into [group_setting] \n"
				+" ( [group_name] \n"
	    		+"  ,[group_view] \n"
	    		+"  ,[group_label_color] \n"
	    		+"  ,[group_target] \n"
				+"  ,[group_unit] \n"
				+"  ,[group_weight] \n"
				+"  ) values ( \n"
				+" '"+name+"' \n"
				+" ,'"+view+"' \n"
				+" ,'"+cxml+"' \n"
				+" ,'"+ktxml+"' \n"
				+" ,'"+unit+"' \n"
				+" ,'"+gweight+"' \n"
				+" ); \n"
			adoCon.Execute(q)
			q = "select @@identity as gid ";
			rc = Server.CreateObject("ADODB.Recordset")
			rc.Open(q, adoCon)
			var thisg = ""
						if(!rc.EOF)
			{
			thisgid = ""+rc("gid")
			}
			gid = thisgid
			//http://blog.sqlauthority.com/2007/06/08/sql-server-insert-multiple-records-using-one-insert-statement-use-of-union-all/
			var ksql =""
			for(i=0; i < klist.length ; i++){
				if(ksql.length > 0 )
				ksql += " UNION ALL \n"
				ksql += "select "+ thisgid +","+klist[i] + "\n" 
			}
			Response.write(ksql);
			//rc.Close();
		}
		else
		{
			//update
			q = "update [group_setting] set \n"
				+" [group_name] = '"+name+"' \n"
	    		+"  ,[group_view] = '"+view+"' \n"
	    		+"  ,[group_label_color] = '"+cxml+"' \n"
	    		+"  ,[group_target] = '"+ktxml+"' \n"
	    		+"  ,[group_unit] = '"+unit+"' \n"
	    		+"  ,[group_weight] = '"+gweight+"' \n"
				+" where group_id = "+gid+"\n"
			adoCon.Execute(q);
			var ksql =""
			for(i=0; i < klist.length ; i++){
				if(ksql.length > 0 )
				ksql += " UNION ALL \n"
				ksql += "select "+gid +","+klist[i] + "\n" 
			}
			
		}
	//rebuild relation
	var qgk="";
	qgk += " DECLARE @GK table( \n";
	qgk += " [gid] [int], \n";
	qgk += " [kid] [int], \n";
	qgk += " [w] [float] \n";
	qgk += " ); \n";
	qgk += " insert into @GK (gid,kid,w) \n" + ksql +";"
	qgk += " delete from group_kpi where group_id IN (select gid from @GK) and  cast(group_id as varchar(10))+'@'+cast(kpi_id as varchar(10)) NOT IN (select cast(gid as varchar(10))+'@'+cast(kid as varchar(10)) from @GK) ;\n"
	qgk += " update gk SET \n";
	qgk += " gk.weighting = t.w \n";
	qgk += " from group_kpi gk \n";
	qgk += " join @GK t \n";
	qgk += " on t.gid = gk.group_id and t.kid = gk.kpi_id ;\n";
	qgk += " insert into group_kpi (group_id, kpi_id, weighting) \n "
	qgk += " (select gid, kid, w from @GK where cast(gid as varchar(10))+'@'+cast(kid as varchar(10)) NOT IN (select cast(group_id as varchar(10))+'@'+cast(kpi_id as varchar(10)) from group_kpi ));\n";
	Response.write("<textarea rows=10 cols=100>"
					+qgk
					+"</textarea>");
	//	err_msg( "xmlReplace Error","err msg:"+e.description
	//			+"<HR>qgk <textarea rows=10 cols=100>"+ qgk +"</textarea><HR>"
	//			)		
	adoCon.Execute(qgk);
	return true;
 }
 catch(e)
 {

	err_msg("Group Modify Error",e.description + "<HR>" +adoCon.state + "<HR>q <BR>" 
	+"<HR>q <textarea rows=10 cols=100>"+ q +"</textarea><HR>"
	+"<HR>qgk <textarea rows=10 cols=100>"+ qgk +"</textarea><HR>"
	)
	return false;
 }
}




function savekpi()
{
	try{

	name = (""+Request.Form("name")).replace(/'/g,"''")
	title = (""+Request.Form("title")).replace(/'/g,"''")
	dfrom = Request.Form("dfrom")
	dto = Request.Form("dto")
	formula = Request.Form("formula")
	if(formula.length == 0 ) formula = "V";

	unit = Request.Form("unit")
	
	top = parseInt(Request.Form("top"))
	if(""+Request.Form("viewAvg")!= "undefined")
	viewAvg = parseInt(Request.Form("viewAvg"))
	else
	viewAvg =0
	if(""+Request.Form("viewSample")!= "undefined")
	viewSample = parseInt(Request.Form("viewSample"))
	else
	viewSample = 0
	if(""+Request.Form("viewEvent")!= "undefined")
	viewEvent = parseInt(Request.Form("viewEvent"))
	else
	viewEvent = 0
	if(""+Request.Form("viewUptimes")!= "undefined" )
		viewuptimes = parseInt(Request.Form("viewUptimes"))
	else
		viewuptimes = 0

	clist = (""+Request.Form("clist")).split(";;")
	llist = (""+Request.Form("llist")).split(";;")
	mlist = (""+Request.Form("mlist")).split(";;")
	//Response.write(unescape(Request.Form("flist")))
	thisflist = unescape(""+Request.Form("flist"));
	flist = thisflist.split(";;")
	//Response.write(flist);
	//Response.end();
	var cxml = "<w>";
	var lxml = "<labels>";
	var mxml = "<machines>";
	var fxml = "<filters>";

		for (i= 0; i< clist.length; i++)
		{
			thisv = clist[i];
			v = thisv.split(",")
			cxml += "<l><f>"+v[0]+"</f><t>"+v[1]+"</t><c>"+v[2]+"</c></l>\n"
		}
		cxml += "</w>"
		
		for (i= 0; i< llist.length; i++)
		{
			thisv = llist[i];
			v = thisv.split("],[")
			lxml += "<label><f>"+v[0].replace(/^\[/,"")+"</f><r>"+v[1].replace(/\]$/,"").replace(/'/g,"''")+"</r></label>\n"
		}
		lxml += "</labels>"
		
		for (i= 0; i< mlist.length; i++)
		{
			thisv = mlist[i];
			v = thisv.split("],[")
			mxml += "<machine><f>"+v[0].replace(/^\[/,"")+"</f><r>"+v[1].replace(/\]$/,"").replace(/'/g,"''")+"</r></machine>\n"
		}
		mxml += "</machines>"
		
		for (i= 0; i< flist.length; i++)
		{
			thisv = flist[i];
			fxml += "<filter>"+thisv.replace(/'/g,"''")+"</filter>"
		}
		fxml += "</filters>"

		if(kpiid=='newkpi')
		{
			//insert
			q = "insert into [Kpi_setting] \n"
				+" ( [kpi_name] \n"
	    		+"  ,[kpi_title] \n"
	    		+"  ,[kpi_date_from] \n"
	    		+"  ,[kpi_date_to] \n"
	    		+"  ,[kpi_topx] \n"
				+"  ,[kpi_formula] \n"
				+"  ,[kpi_unit] \n"
	    		+"  ,[kpi_label_color] \n"
	    		+"  ,[kpi_legend_replace] \n"
	    		+"  ,[kpi_view_avg] \n"
	    		+"  ,[kpi_view_sample] \n"
	    		+"  ,[kpi_view_event] \n"
	    		+"  ,[kpi_view_sysuptime] \n"
	    		+"  ,[kpi_filter] \n"
	    		+"  ,[kpi_getmachine] \n"
				+"  ) values ( \n"
				+" '"+name+"', \n"
				+" '"+title+"', \n"
				+" '"+dfrom+"', \n"
				+" '"+dto+"', \n"
				+" '"+top+"', \n"
				+" '"+formula+"', \n"
				+" '"+unit+"', \n"
				+" '"+cxml+"', \n"
				+" '"+lxml+"', \n"
				+" '"+viewAvg+"', \n"
				+" '"+viewSample+"', \n"
				+" '"+viewEvent+"', \n"
				+" '"+ viewuptimes +"', \n"
				+" '"+fxml+"', \n"
				+" '"+mxml+"' \n"
				+" ) "
		adoCon.Execute(q);
		q = "select @@identity as id ";
		rc = Server.CreateObject("ADODB.Recordset")
		rc.Open(q, adoCon)
		if(!rc.EOF)
		{
		kpiid = ""+rc("id")
		}
				
		}
		else
		{
			//update
			q = "update [Kpi_setting] set \n"
				+" [kpi_name] = '"+name+"' \n"
	    		+"  ,[kpi_title] = '"+title+"' \n"
	    		+"  ,[kpi_date_from] = '"+dfrom+"' \n"
	    		+"  ,[kpi_date_to] = '"+dto+"' \n"
	    		+"  ,[kpi_topx] = '"+top+"' \n"
				+"  ,[kpi_formula] = '"+formula+"' \n"
				+"  ,[kpi_unit] = '"+unit+"' \n"
	    		+"  ,[kpi_label_color] = '"+cxml+"' \n"
	    		+"  ,[kpi_legend_replace] = '"+lxml+"' \n"
	    		+"  ,[kpi_view_avg] = '"+viewAvg+"' \n"
	    		+"  ,[kpi_view_sample] = '"+viewSample+"' \n"
	    		+"  ,[kpi_view_event] = '"+viewEvent+"' \n"
	    		+"  ,[kpi_view_sysuptime] = '"+ viewuptimes +"' \n"
	    		+"  ,[kpi_filter] = '"+fxml+"' \n"
	    		+"  ,[kpi_getmachine] = '"+mxml+"' \n"
				+" where kpi_id = "+kpiid+"\n"
	adoCon.Execute(q);

		}
		

			
	return true;
 }
 catch(e)
 {

	err_msg("KPI Modify Error",e.description+ "<HR>" +adoCon.state + "<HR>" +q  )
	return false;
 }
}



	

%>

