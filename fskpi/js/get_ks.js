//http://www.thescripts.com/forum/thread149165.html
if (typeof(km_scripts) == 'undefined') var km_scripts = new Object();
km_myclass_import('js/common.js');

function km_myclass_import(jsFile) {
if (km_scripts[jsFile] != null) return;
var scriptElt = document.createElement('script');
scriptElt.type = 'text/javascript';
scriptElt.src = jsFile;
document.getElementsByTagName('head')[0].appendChild(scriptElt);
km_scripts[jsFile] = jsFile; // or whatever value your prefer
}

var xmlHttp
var GxmlHttp
var gidxmlHttp
var GdataxmlHttp
var kdataxmlHttp
var dsxmlHttp
var dgxml
var maxrow = 0



function addKPIselect()
{
	kpiobj = setting.kpiid
	for (i = kpiobj.options.length-1; i >=0; i--)
	{
		if(kpiobj.options[i].selected) 
		{
			if(kpiobj.options[i].value != 'newkpi')
			addKPI(kpiobj.options[i].value, kpiobj.options[i].text,0)
		}
	}
}
function deleterow(rowid)
{
	
	try{
		thisid = ""+document.getElementById('KPIList').rows[rowid].id
		//alert(thisid)
		thisw = eval("setting.weight_"+thisid)
		thisw.value = 0;
		thisw = null;
		document.getElementById('KPIList').deleteRow(rowid);

		checkweight()
	}
	catch(e)
	{
		alert(e)
	}
}
function DAllkpi()
{
	var lastrow = document.getElementById('KPIList').rows.length;
		
	if(lastrow )
	{
			for(var i=lastrow-1; i> 0 ; i--)
			{
				thisid = ""+document.getElementById('KPIList').rows[i].id
				thisw = eval("setting.weight_"+thisid)
				thisw.value = 0;
				thisw = null;
				document.getElementById('KPIList').deleteRow(i);
			}
	}
	checkweight()
	setting.deleteallkpi.disabled = true
}
function addKPI(kpiid, kname,weight)
{
	
	var lastrow = document.getElementById('KPIList').rows.length;
	var x=document.getElementById('KPIList').insertRow(lastrow)
	x.id = lastrow+"_"+kpiid
	var c0=x.insertCell(0)
	var c1=x.insertCell(1)
	var c2=x.insertCell(2)
	c0.innerHTML='<input type=hidden name="kpiid_'+lastrow+"_"+kpiid+'" value="'+kpiid+'"><span class=gensmall>' + kname +'</span>'
	c1.innerHTML='<input type=text name="weight_'+lastrow+"_"+kpiid+'" value='+weight+' size=5 onKeyup=checkweight() />'
//http://java.poac.ac.cn/codeopen/jiaocheng/java2s/Code/JavaScript/HTML/Deletingtablerows.htm
	c2.innerHTML='<input type="button" value="X" onClick="deleterow(this.parentNode.parentNode.rowIndex)">'

	c0.align = "Left"; 
	c1.align = "right";
	c2.align = "center";
	setting.deleteallkpi.disabled = false
	maxrow = (lastrow > maxrow) ? lastrow : maxrow;
	
checkweight()
}

function checkweight()
{
		lastrow =  document.getElementById('KPIList').rows.length
		var totalw = 0;
		if(lastrow)
		{
				for(var i=lastrow -1 ; i> 0 ; i--)
				{
					
					thisid = ""+document.getElementById('KPIList').rows[i].id
					wobj = eval("setting.weight_"+thisid);
					var weight = isNaN(parseFloat( wobj.value )) ? 0 :parseFloat( wobj.value );
					totalw += weight
				}
		}
		setting.wtotal.value = totalw
		if(totalw == 100)
		{
			setting.Submit.disabled = false;
			return false;
		}
		else
		{
			setting.Submit.disabled = true;
			return true;
		}

}		
function deleteg(gid,gname)
{
	if (gid== '' || gid== 'newg') 
	{
		alert("No GROUP specified?");
		return;
	}
	if(confirm("This will delete Group - "+gname+" ["+gid+"]?")  )
	{
		dgxml = GetXmlHttpObject();
	 if (dgxml==null)
	  {
	  alert ("Your browser does not support AJAX!");
	  return;
	  }
		var url = "dg.asp?gid="+gid;
		url += "&gname=" + gname
		url = url+"&sid=" + Math.random();
		dgxml.onreadystatechange=updatedg;
		dgxml.open("GET",url,true);
		dgxml.send(null);
	}
	
}
function updatedg() 
{ 
	if (dgxml.readyState==4)
	{
		getG();
		alert(dgxml.responseText);
		
	}
}

function deletekpi(kpiid,kname)
{
	if (kpiid== '' || kpiid == 'newkpi') 
	{
		alert("No KPI specified.");
		return;
	}
	if(confirm("This will delete KPI - "+kname+" ["+kpiid+"]?")  )
	{
		dgxml = GetXmlHttpObject();
	 if (dgxml==null)
	  {
	  alert ("Your browser does not support AJAX!");
	  return;
	  }
		var url = "dkpi.asp?k="+kpiid;
		url += "&kname=" + kname
		url = url+"&sid=" + Math.random();
		dgxml.onreadystatechange=updatedkpi;
		dgxml.open("GET",url,true);
		dgxml.send(null);
	}
	
}

function updatedkpi() 
{ 
	if (dgxml.readyState==4)
	{
		getKPI();
		alert(dgxml.responseText);
		
	}
}
function popupkpi(v)
{
	var url = "khi.asp?k=" +v
	
	window.open(url);
}
function popupG(v)
{
	var url = "kpi.asp?g=" +v
	
	window.open(url);
}

function checkGForm(){
	if(formerror = checkweight())
	{
		alert("Weight must equal to 100.")
	}
	var clist = Array();
	var s = setting.labelcolor;
	for (i=0; i < s.options.length ; i++)
	{
			clist[clist.length] = s.options[i].value;
	}
	setting.clist.value = clist.join(";;");

	var ktlist = Array();
	var s = setting.kpi_target;
	for (i=0; i < s.options.length ; i++)
	{
			ktlist[ktlist.length] = s.options[i].value;
	}
	setting.ktlist.value = ktlist.join(";;");


	var kpilist = Array();
	var lastrow = document.getElementById('KPIList').rows.length;
		
	if(lastrow )
	{
			for(var i=lastrow-1; i> 0 ; i--)
			{
				thisid = ""+document.getElementById('KPIList').rows[i].id
				thisw = eval("setting.weight_"+thisid)
				thiskpi = eval("setting.kpiid_"+thisid)
				thisv = thiskpi.value +","+thisw.value
				kpilist[kpilist.length] = thisv;
			}
	}
	setting.kpilist.value = kpilist.join(";;");
	
	if(formerror) return false;
	else return true;		
}
function checkForm(){

	var formerror = false;

	var clist = Array();
	var s = setting.labelcolor;
	for (i=0; i < s.options.length ; i++)
	{
			clist[clist.length] = s.options[i].value;
	}
	setting.clist.value = clist.join(";;");
	if(setting.top.value.length ==0) setting.top.value = 0
	var llist = Array();
	var s = setting.labels;
	for (i=0; i < s.options.length ; i++)
	{
			llist[llist.length] = s.options[i].value;
	}
	setting.llist.value = llist.join(";;");
	
	var mlist = Array();
	var s = setting.server;
	for (i=0; i < s.options.length ; i++)
	{
			mlist[mlist.length] = s.options[i].value;
	}
	setting.mlist.value = mlist.join(";;");
	
	var flist = Array();
	var s = setting.filters;
	for (i=0; i < s.options.length ; i++)
	{
			flist[flist.length] = escape(s.options[i].value);
	}
	setting.flist.value = flist.join(";;");
	//alert(setting.flist.value)
	if(formerror) return false;
	else return true;

}
function editserver(value)
{
	if(value)
	{
		thisc = value.split("],[")
		setting.servers.value = thisc[0].replace(/^\[/,"")
		setting.serverr.value = thisc[1].replace(/\]$/,"")
	
		var sf = setting.server;
		
		for (i = sf.options.length-1; i >=0; i--)
		{
			if(sf.options[i].selected) sf.options[i] = null;
		}
	}
}

function addserver()
{
	fs = setting.servers.value
	fr = setting.serverr.value
	var s =0;
	if(fr.length > 0)
	{
		var f = setting.server;
		s = f.options.length
		thisvalue = '['+fs+'],['+fr+']'
		
				f.options[s] = new Option( thisvalue);
				f.options[s].value  =thisvalue
	}
	else
	{
		alert("Please fill server string");
		setting.serverf.focus();
	}

}	

function editlabels(value)
{
	if(value)
	{
		thisc = value.split("],[")
		setting.labelss.value = thisc[0].replace(/^\[/,"")
		setting.labelsr.value = thisc[1].replace(/\]$/,"")
	
		var sf = setting.labels;
		
		for (i = sf.options.length-1; i >=0; i--)
		{
			if(sf.options[i].selected) sf.options[i] = null;
		}
	}
}

function addlabels()
{
	fs = setting.labelss.value
	fr = setting.labelsr.value
	var s =0;
	if(fs.length > 0 || fs.length > 0)
	{
		var f = setting.labels;
		s = f.options.length
		thisvalue = '['+fs+'],['+fr+']'
		
				f.options[s] = new Option( thisvalue);
				f.options[s].value  =thisvalue
	}
	else
	{
		alert("Please fill search string.");
		setting.labelss.focus();
	}

}	
function kt_add()
{
	var lc = setting.kpi_target;
	s = lc.options.length
	y = setting.kt_year.value
	v = setting.kt_value.value
	if(y.length > 0 && v.length > 0)
	thisvalue = y +","+v
	
			lc.options[s] = new Option( thisvalue);
			lc.options[s].value  =thisvalue

}	

function kt_edit(value)
{
	if(value)
	{
		thisc = value.split(",")
		setting.kt_year.value = thisc[0]
		setting.kt_value.value = thisc[1]
		
		var sf = setting.kpi_target;
		
		for (i = sf.options.length-1; i >=0; i--)
		{
			if(sf.options[i].selected) sf.options[i] = null;
		}
	}
}
function addcolor()
{
	var err = checkfromto()
	if(err)
	{
		var lc = setting.labelcolor;
		s = lc.options.length
		cf = setting.colorfrom.value
		ct = setting.colorto.value
		color = setting.samplecolor.value
		
		thisvalue = cf +","+ct+","+color
		
				lc.options[s] = new Option( thisvalue);
				lc.options[s].value  =thisvalue
	}

}	
function coloredit(value)
{
	if(value)
	{
		thisc = value.split(",")
		setting.colorfrom.value = thisc[0]
		setting.colorto.value = thisc[1]
		setting.samplecolor.value = thisc[2]
		maskedHex(setting.samplecolor)
		
		var sf = setting.labelcolor;
		
		for (i = sf.options.length-1; i >=0; i--)
		{
			if(sf.options[i].selected) sf.options[i] = null;
		}
	}
}
function checkfromto()
{
	cf = parseInt(setting.colorfrom.value)
	ct = parseInt(setting.colorto.value)
	if(ct)
	{
		if(ct < cf)
		{
			alert("TO value must greater than FROM value.")
			setting.colorto.focus()
			//setting.addcolorbt.disabled = true
			return false
		}
	}
	//setting.addcolorbt.disabled = false
	return true
}


function d()
{
	var sf = setting.filters;
	
	for (i = sf.options.length-1; i >=0; i--)
	{
		if(sf.options[i].selected) sf.options[i] = null;
	}
}

function setnot(v)
{
	var sf = setting.filters;
	
	for (i = sf.options.length-1; i >=0; i--)
	{
			var thisvalue = sf.options[i].value;

		if(sf.options[i].selected && !/#/.test(this.value)) 
		{
			switch(v)
			{
				case 'n':
					if(!/NOT/.test(thisvalue))
					{
						//thisvalue = thisvalue.replace(/^(.*:)/,"$1NOT ")
						sf.options[i].value = "NOT " + thisvalue;
						sf.options[i].text = "NOT " +sf.options[i].text;
					}
				break;
				case 'y':
					if(/NOT/.test(thisvalue))
					{
						thisvalue = thisvalue.replace(/^NOT /, "");
						sf.options[i].value = thisvalue;
						sf.options[i].text = sf.options[i].text.replace(/^NOT /, '');
					}
				break;
			
			}
		}
	}
}



function mark()
{
	var sf = setting.filters;
	
	for (i = sf.options.length-1; i >=0; i--)
	{
		if(sf.options[i].selected) 
		{
			var thisvalue = sf.options[i].value;
			if(!/#/.test(thisvalue))
			{
				//thisvalue = thisvalue.replace(/ks:/,"ks:#");
				//thisvalue = thisvalue.replace(/ds:/,"ds:#");
				//thisvalue = thisvalue.replace(/kslike:/,"kslike:#");
				//thisvalue = thisvalue.replace(/dslike:/,"dslike:#");
				sf.options[i].value = "#" + thisvalue;
				sf.options[i].text = "#" + sf.options[i].text;
				
			}
		}
	}
}

function unmark()
{
	var sf = setting.filters;
	
	for (i = sf.options.length-1; i >=0; i--)
	{
		if(sf.options[i].selected) 
		{
			var thisvalue = sf.options[i].value;
			//if(!/#/.test(thisvalue))
			//{
				//thisvalue = thisvalue.replace(/ks:#/,"ks:");
				//thisvalue = thisvalue.replace(/ds:#/,"ds:");
				//thisvalue = thisvalue.replace(/kslike:#/,"kslike:");
				//thisvalue = thisvalue.replace(/dslike:#/,"dslike:");
				sf.options[i].value = thisvalue.replace(/^#/,"");
				sf.options[i].text = sf.options[i].text.replace(/^#/,"");
				
			//}
		}
	}
}

function addds(){
	add('ds')
}
function addks(){
	add('ks');
}

function addall(type)
{
	if(type== 'ks')
	{
		var ks = setting.ks;
		for (i=0; i < ks.options.length ; i++)
		{
			ks.options[i].selected = true;
		}
		add(type);
	}
	if(type=='ds')
	{
		var ds = setting.ds;
		for (i=0; i < ds.options.length ; i++)
		{
			ds.options[i].selected = true;
		}
		add(type);
	}
}
function add(type)
{
		var sf = setting.filters;

	if(type == 'ks')
	{
		var ks = setting.ks;
		s = sf.options.length
		for (i=0; i < ks.options.length ; i++)
		{
			if( ks.options[i].selected)
			{
				thisvalue = "KS='"+ks.options[i].value+"'"
				sf.options[s] = new Option( thisvalue);
				sf.options[s].value  =thisvalue
				s++
				setting.labelss.value = setting.ds.options[0].value
				setting.servers.value = setting.ds.options[0].value
			}
		}
	}
	else if( type == 'ds')
	{
		var ds = setting.ds;
		var ks = setting.ks;
		thisks = ks.value
		s = sf.options.length
		var thisvalue = "";
		for (i=0; i < ds.options.length ; i++)
		{
			if( ds.options[i].selected)
			{
				thisvalue += ((thisvalue)? ' OR ': '') + "LG='" + ds.options[i].value +"'"
				//sf.options[s] = new Option(ds.options[i].value);
				//sf.options[s].value  = "ds:" +  ds.options[i].value
				//s++
				setting.labelss.value = ds.options[i].value
				setting.servers.value = ds.options[i].value
			}
		}
//		alert(thisvalue)
		if(thisvalue)
		{
		thisvalue = "KS='" + thisks + "' AND ( "+ thisvalue + " ) " 
		sf.options[s] = new Option(thisvalue);
		sf.options[s].value  = thisvalue
		s++
		}		
//		alert (thisvalue)
	}

}
function clearlist()
{
		sf = setting.filters;
		for (i = sf.options.length-1; i >=0; i--)
		{
			sf.options[i] = null
		}
}
function like(type)
{
		var sf = setting.filters;

	if(type == 'ks')
	{
		var ks = setting.ks;
		s = sf.options.length
		for (i=0; i < ks.options.length ; i++)
		{
			if( ks.options[i].selected)
			{
				
				if(l = prompt('KS filter using Wildcard, %,_,[],[^] ',ks.options[i].value)) 
				{
					thisvalue = "KSL '"+l+"'"
					sf.options[s] = new Option( thisvalue);
					sf.options[s].value  = thisvalue
					s++
					setting.labelss.value = setting.ds.options[0].value
					setting.servers.value = setting.ds.options[0].value
				}
			}
		}
	}
	else if( type == 'ds')
	{
		var ds = setting.ds;
		s = sf.options.length
		var thisks = setting.ks.value
		var thisvalue = "";
		if(l = prompt('KS filter using Wildcard, %,_,[],[^] ',thisks)) 
		{
			thisks = "KSL '"+l+"'"
		}
				
		for (i=0; i < ds.options.length ; i++)
		{
			if( ds.options[i].selected)
			{
				if(l = prompt('Legend filter using Wildcard,%,_,[],[^] ',ds.options[i].value)) 
				{
					thisvalue += ((thisvalue)? ' OR ': '') + "LGL '" + l +"'"
					setting.labelss.value = ds.options[i].value
					setting.servers.value = ds.options[i].value


				}
			}
		}
		if(thisvalue)
		{
		thisvalue = thisks +" AND (  "+ thisvalue +" )" 
		sf.options[s] = new Option( thisvalue);
		sf.options[s].value  =  thisvalue
		s++
		}
	}
}

function addg()
{
var newg = ''
g = setting.g;
g.value = "";
	if(newg = prompt('Input New groupName',''))
	{
		if(/[\\\/:\*\?\<\>\|"]/.test(newg))
		{
			alert("Sorry, Don't use these char[\/:*?\"<>] ");
			addg();
			return;
		}
		for(i = 0 ; i< setting.g.options.length; i++)
		{
			thisvalue = ""+g.options[i].value;
			
			if(newg== thisvalue)
			{
				alert("[" +newg + "] alerady exist. Please give other name.")
				
				addg();
				
				return;
			}
		}
	
					var x = g.options.length-1;
				g.options[x] = new Option(newg);
				g.options[x].value = newg;
				g.value = newg
				x++;
				  g.options[x] = new Option("New Group...");
				  g.options[x].value = "newg"
	}
}

function setdefaultkpi()
{
	kpi = setting.kpiid
	s = kpi.options.length
	for(i=0;i<s;i++)
	{
		thisv = kpi.options[i].value;
		//alert( thisv+"="+ kpiid)
		if(thisv == kpiid){
			kpi.selectedIndex = i
			getKPIdata(thisv)
		}
	}
	
}

function getKPIdata(kpiid)
{ 
	if(kpiid == '' ) return;
	if(kpiid == 'newkpi') 
	{	
//		addg();
		return;
	}
	setting.popkpi.disabled = false;
	setting.dkpi.disabled = false;
	kdataxmlHttp=GetXmlHttpObject();
	if (kdataxmlHttp==null)
	  {
	  alert ("Your browser does not support AJAX!");
	  return;
	  }
	var url="getkpi.asp";
	url = url + "?kpiid="+kpiid;
	url=url+"&sid="+Math.random();
	kdataxmlHttp.onreadystatechange=updateKPIdata;
	kdataxmlHttp.open("GET",url,true);
	kdataxmlHttp.send(null);
}

function updateKPIdata() 
{ 
	if (kdataxmlHttp.readyState==4)
	{
	try{
		var xmlDoc=kdataxmlHttp.responseXML.documentElement;

		if(xmlDoc != null)
		{
			if(xmlDoc.getElementsByTagName('name').item(0) !== null )
			setting.name.value =  getInnerText(xmlDoc.getElementsByTagName('name').item(0));
			else
			setting.name.value = "";
			
			if(xmlDoc.getElementsByTagName("title").item(0) !== null )
			setting.title.value =  getInnerText(xmlDoc.getElementsByTagName("title").item(0));
			else
			setting.title.value = "";
			
			
			if(xmlDoc.getElementsByTagName("datefrom").item(0) !== null ){
			setting.dfrom.value = getInnerText(xmlDoc.getElementsByTagName("datefrom").item(0));
			//alert("++" + xmlDoc.getElementsByTagName("datefrom").item(0).firstChild.nodeValue)
			}else
			setting.dfrom.value = "";
			if(xmlDoc.getElementsByTagName("dateto").item(0) !== null )
			setting.dto.value = getInnerText(xmlDoc.getElementsByTagName("dateto").item(0));
			else
			setting.dto.value = "";
			
			if(xmlDoc.getElementsByTagName("topx").item(0) !== null )
			setting.top.value = getInnerText(xmlDoc.getElementsByTagName("topx").item(0));
			else
			setting.top.value = "";
			
			if(xmlDoc.getElementsByTagName("formula").item(0) !== null )
			setting.formula.value = getInnerText(xmlDoc.getElementsByTagName("formula").item(0));
			else
			setting.formula.value = "V";

			if(xmlDoc.getElementsByTagName("unit").item(0) !== null )
			setting.unit.value = getInnerText(xmlDoc.getElementsByTagName("unit").item(0));
			else
			setting.unit.value = "%";
			
			var  viewAvg, viewSample,viewEvent,viewUptimes;

			  if(xmlDoc.getElementsByTagName("view_avg").item(0) !== null)
			  viewAvg = getInnerText(xmlDoc.getElementsByTagName("view_avg").item(0))
			  if(xmlDoc.getElementsByTagName("view_sample").item(0) !== null)
			  viewSample = getInnerText(xmlDoc.getElementsByTagName("view_sample").item(0))
			  if(xmlDoc.getElementsByTagName("view_event").item(0) !== null)
			  viewEvent = getInnerText(xmlDoc.getElementsByTagName("view_event").item(0))
			  if(xmlDoc.getElementsByTagName("view_sysuptime").item(0) !== null)
			  viewUptimes = getInnerText(xmlDoc.getElementsByTagName("view_sysuptime").item(0))
			  

			  setting.viewAvg.checked = true;
			  setting.viewSample.checked = true;
			  setting.viewEvent.checked = true;
			  setting.viewUptimes.checked = true;

			if(viewAvg == "0")
				setting.viewAvg.checked = false
			if(viewSample == "0")
				setting.viewSample.checked = false
			if(viewEvent == "0")
				setting.viewEvent.checked = false
			if(viewUptimes == "0")
				setting.viewUptimes.checked = false
				
			w = xmlDoc.selectSingleNode("//w");
			slc = setting.labelcolor;
			for (i = slc.options.length-1; i >=0; i--)
			{
				slc.options[i] = null
			}
			s = slc.options.length
			if(w != null)
			{
				var x=w.getElementsByTagName('l');
				for (i=0;i<x.length;i++)
				  {
					f = getInnerText(x.item(i).getElementsByTagName("f").item(0)) 
					t = getInnerText(x.item(i).getElementsByTagName("t").item(0)) 
					c = getInnerText(x.item(i).getElementsByTagName("c").item(0)) 
					thisv = f+","+t+","+c
					slc.options[s] = new Option( thisv );
					slc.options[s].value  = thisv 
					s++;
				  }
			}
			
	  		labels = xmlDoc.selectSingleNode("//labels");
			sl = setting.labels 
			for (i = sl.options.length-1; i >=0; i--)
			{
				sl.options[i] = null
			}
			sls = sl.options.length
			
			if(labels != null)
			{
				var x=labels.getElementsByTagName('label');
				for (i=0;i<x.length;i++)
				  {
					f = getInnerText(x.item(i).getElementsByTagName("f").item(0))
					r = getInnerText(x.item(i).getElementsByTagName("r").item(0))
					thisvalue = '['+f+'],['+r+']'
					sl.options[sls] = new Option(thisvalue);
					sl.options[sls].value  = thisvalue
					sls++;
				  }
			}
	  		machines = xmlDoc.selectSingleNode("//machines");
			sl = setting.server
			for (i = sl.options.length-1; i >=0; i--)
			{
				sl.options[i] = null
			}
			sls = sl.options.length
			
			if(machines != null)
			{
				var x=machines.getElementsByTagName('machine');
				for (i=0;i<x.length;i++)
				  {
					f = getInnerText(x.item(i).getElementsByTagName("f").item(0))
					r = getInnerText(x.item(i).getElementsByTagName("r").item(0))
					thisvalue = '['+f+'],['+r+']'
					sl.options[sls] = new Option(thisvalue);
					sl.options[sls].value  = thisvalue
					sls++;
				  }
			}
	  		filters = xmlDoc.selectSingleNode("//filters");
			sl = setting.filters
			for (i = sl.options.length-1; i >=0; i--)
			{
				sl.options[i] = null
			}
			sls = sl.options.length
			
			if(filters != null)
			{
				var x=filters.getElementsByTagName('filter');
				for (i=0;i<x.length;i++)
				  {
					f = getInnerText(x.item(i))
					thisvalue = f
					sl.options[sls] = new Option(thisvalue);
					sl.options[sls].value  = thisvalue
					sls++;
				  }
			}
		}
		
	}
	catch(e)
	{
		alert(e)
	}
	}
}


function getGdata(gid)
{ 
	if(gid == '' || gid == 'newg') 
	{	
//		addg();
	setting.popG.disabled = true;
	setting.dg.disabled = true;
		return;
	}
	setting.popG.disabled = false;
	setting.dg.disabled = false;
	GdataxmlHttp=GetXmlHttpObject();
	if (GdataxmlHttp==null)
	  {
	  alert ("Your browser does not support AJAX!");
	  return;
	  }
	var url="getg.asp";
	url = url + "?gid="+gid;
	url=url+"&sid="+Math.random();
	GdataxmlHttp.onreadystatechange=updateGdata;
	GdataxmlHttp.open("GET",url,true);
	GdataxmlHttp.send(null);
}

function updateGdata() 
{ 
	if (GdataxmlHttp.readyState==4)
	{
	try{
		var xmlDoc=GdataxmlHttp.responseXML.documentElement;

		if(xmlDoc != null)
		{
			if(xmlDoc.getElementsByTagName('gname').item(0) !== null )
			setting.name.value =  getInnerText(xmlDoc.getElementsByTagName('gname').item(0));
			else
			setting.name.value = "";

			if(xmlDoc.getElementsByTagName('gunit').item(0) !== null )
			setting.unit.value =  getInnerText(xmlDoc.getElementsByTagName('gunit').item(0));
			else
			setting.unit.value = "%";
			
			if(xmlDoc.getElementsByTagName('gweight').item(0) !== null )
			setting.gweight.value =  getInnerText(xmlDoc.getElementsByTagName('gweight').item(0));
			else
			setting.gweight.value = "1";
			
			var  view;

			  if(xmlDoc.getElementsByTagName("gview").item(0) !== null)
			  view = getInnerText(xmlDoc.getElementsByTagName("gview").item(0))
			  
			  setting.view.checked = true;
			  
			if(view == "0")
				setting.view.checked = false
				
			w = xmlDoc.selectSingleNode("//w");
			slc = setting.labelcolor;
			for (i = slc.options.length-1; i >=0; i--)
			{
				slc.options[i] = null
			}
			s = slc.options.length
			if(w != null)
			{
				var x=w.getElementsByTagName('l');
				for (i=0;i<x.length;i++)
				  {
					f = getInnerText(x.item(i).getElementsByTagName("f").item(0)) 
					t = getInnerText(x.item(i).getElementsByTagName("t").item(0)) 
					c = getInnerText(x.item(i).getElementsByTagName("c").item(0)) 
					thisv = f+","+t+","+c
					slc.options[s] = new Option( thisv );
					slc.options[s].value  = thisv 
					s++;
				  }
			}
			targets = xmlDoc.selectSingleNode("//targets");
			st = setting.kpi_target;
			for (i = st.options.length-1; i >=0; i--)
			{
				st.options[i] = null
			}
			s = st.options.length
			if(targets != null)
			{
				var x=targets.getElementsByTagName('target');
				for (i=0;i<x.length;i++)
				  {
					y = getInnerText(x.item(i).getElementsByTagName("y").item(0)) 
					v = getInnerText(x.item(i).getElementsByTagName("v").item(0)) 
					thisv = y+","+v
					st.options[s] = new Option( thisv );
					st.options[s].value  = thisv 
					s++;
				  }
			}
			
			var lastrow = document.getElementById('KPIList').rows.length;
			
		if(lastrow )
		{
				for(var i=lastrow-1; i> 0 ; i--)
				{
						document.getElementById('KPIList').deleteRow(i);
				}
		}
		
			var x=xmlDoc.getElementsByTagName('kpilist');
			for (i=0;i<x.length;i++)
			{
				id = getInnerText(x.item(i).getElementsByTagName("kpiid").item(0)) 
				name = getInnerText(x.item(i).getElementsByTagName("kpiname").item(0)) 
				weight = getInnerText(x.item(i).getElementsByTagName("weight").item(0)) 
				addKPI(id, name,weight)
			}
			checkweight();
	}
		
	}
	catch(e)
	{
		alert(e)
	}
	}
}

function getG()
{ 
gidxmlHttp=GetXmlHttpObject();
if (gidxmlHttp==null)
  {
  alert ("Your browser does not support AJAX!");
  return;
  }
var url="getg.asp";
url=url+"?sid="+Math.random();
gidxmlHttp.onreadystatechange=updateG;
gidxmlHttp.open("GET",url,true);
gidxmlHttp.send(null);
}

function updateG() 
{ 
//alert("call")
	if (gidxmlHttp.readyState==4)
	{

	var xmlDoc=gidxmlHttp.responseXML.documentElement;

	if(xmlDoc != null)
	{
		var x=xmlDoc.getElementsByTagName('name');

		var gidobj = setting.gid;
		for (i = gidobj.options.length-1; i >=1; i--)
		{
			gidobj.options[i] = null
		}
		
		var s = gidobj.options.length;
		//alert(x.length +" >>> "+g.length);
		for (i=0;i<x.length;i++)
		  {
		  //alert(i);

		  //alert(x[i].getAttribute("id"))
				gidobj.options[s] = new Option(x[i].childNodes[0].nodeValue);
				gidobj.options[s].value = x[i].getAttribute("id");
		  s++;
		  }
		
		 // gid.options[s] = new Option("New Group...");
		  //gid.options[s].value = "newg"
		}
		
		if(gid){
		getGdata(gid)
		gidobj.value = gid
		}
	}
}


function getKPI()
{ 
GxmlHttp=GetXmlHttpObject();
if (GxmlHttp==null)
  {
  alert ("Your browser does not support AJAX!");
  return;
  }
var url="getkpi.asp";
url=url+"?sid="+Math.random();
GxmlHttp.onreadystatechange=updateKPI;
GxmlHttp.open("GET",url,true);
GxmlHttp.send(null);
}

function updateKPI() 
{ 
//alert("call")
	if (GxmlHttp.readyState==4)
	{

	var xmlDoc=GxmlHttp.responseXML.documentElement;

	if(xmlDoc != null)
	{
		var x=xmlDoc.getElementsByTagName('name');

		var kpiidobj = setting.kpiid;
		for (i = kpiidobj.options.length-1; i >=1; i--)
		{
			kpiidobj.options[i] = null
		}
		
		var s = kpiidobj.options.length;
		//alert(x.length +" >>> "+g.length);
		for (i=0;i<x.length;i++)
		  {
		  //alert(i);

		  //alert(x[i].getAttribute("id"))
				kpiidobj.options[s] = new Option(x[i].childNodes[0].nodeValue);
				kpiidobj.options[s].value = x[i].getAttribute("id");
		  s++;
		  }
		
		 // kpiid.options[s] = new Option("New KPI...");
		 // kpiid.options[s].value = "newkpi"
		}
		if(kpiid)
		{
		kpiidobj.value = kpiid
		getKPIdata(kpiid)
		}
	}
}


function getKS()
{ 
xmlHttp=GetXmlHttpObject();
if (xmlHttp==null)
  {
  alert ("Your browser does not support AJAX!");
  return;
  }
var url="getks.asp";
url=url+"?sid="+Math.random();
xmlHttp.onreadystatechange=updateKS;
xmlHttp.open("GET",url,true);
xmlHttp.send(null);
}

function updateKS() 
{ 
	if (xmlHttp.readyState==4)
	{
		var xmlDoc=xmlHttp.responseXML.documentElement;
		var x=xmlDoc.getElementsByTagName('name');
		var ks = setting.ks;
		var s = ks.options.length;

		for (i=0;i<x.length;i++)
		  {

				ks.options[s] = new Option(x[i].childNodes[0].nodeValue);
				ks.options[s].value = x[i].childNodes[0].nodeValue;
				s++;
				
		  }

	setdefaultkpi()
	}
}



function getDS(value)
{ 


dsxmlHttp=GetXmlHttpObject();
if (dsxmlHttp==null)
  {
  alert ("Your browser does not support AJAX!");
  return;
  }

if(value =="")
{
	ks = setting.ks;

	for (i= 0; i< ks.options.length ; i++){
		if(ks.options[i].selected){
		value = ks.options[i].value;
		i = ks.options.length;
		}
	}

}

var url="getds.asp";
url = url+ "?ks="+escape(value)
url=url+"&sid="+Math.random();

setting.ks.disabled = true;
dsxmlHttp.onreadystatechange=updateDS;
dsxmlHttp.open("GET",url,true);
dsxmlHttp.send(null);
}

function updateDS() 
{ 
	if (dsxmlHttp.readyState==4)
	{
		var xmlDoc=dsxmlHttp.responseXML.documentElement;
	if (xmlDoc ==null) {
	   alert("You have error " + xmlDoc.xml);
	} else {
		var x=xmlDoc.getElementsByTagName('name');
		var ds= setting.ds;
		//cleanall
		for (i = ds.options.length-1 ; i >= 1; i--) {
			ds.options[i] = null;
		}
		for (i=0;i<x.length;i++)
		  {
				ds.options[i] = new Option(x[i].childNodes[0].nodeValue);
				ds.options[i].value = x[i].childNodes[0].nodeValue;
		  }
		}
	setting.ks.disabled = false;
		  
	}
}

//http://www.thescripts.com/forum/thread153551.html
function GetXmlHttpObject()
{
var txmlHttp=null;
try
  {
  // Firefox, Opera 8.0+, Safari
  txmlHttp=new XMLHttpRequest();
  }
catch (e)
  {
  // Internet Explorer
  try
    {
    txmlHttp=new ActiveXObject("Msxml2.XMLHTTP");
    }
  catch (e)
    {
    txmlHttp=new ActiveXObject("Microsoft.XMLHTTP");
    }
  }
return txmlHttp;
}


