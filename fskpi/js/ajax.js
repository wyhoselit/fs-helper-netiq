// JScript File
var xmlHttp
var timerID = 0;

function updateStatus()
{ 
xmlHttp=GetXmlHttpObject();
if (xmlHttp==null)
  {
  alert ("Your browser does not support AJAX!");
  return;
  } 
  
    //document.getElementById("refresh").innerHTML="Loading... at " + d;
   
	var g = f.g.value;
	var s = f.s.value;
    var url="a.asp?g=" +g;
	url = url + "&s=" +s;
    //url=url+"?q="+str;
    var d = new Date();
    url = url + "&t=" + d.getTime();
    
    xmlHttp.onreadystatechange=stateChanged;
    xmlHttp.open("GET",url,true);
    xmlHttp.send(null);
    
    setTimeout("updateStatus()",  15 *60* 1000);
    //document.getElementById("refresh").innerHTML="<a href='javascript:showStatus();'>Refresh</a>";
    
}

function stateChanged() 
{ 
    if (xmlHttp.readyState==4)
    { 
        var d = new Date();
        window.status = "Loading... at " + d;
        //alert(xmlHttp.responseText);
        document.getElementById("availability").innerHTML=xmlHttp.responseText;
       
    }
}

function GetXmlHttpObject()
{
    var xmlHttp=null;
    try
      {
      // Firefox, Opera 8.0+, Safari
      xmlHttp=new XMLHttpRequest();
      }
        catch (e)
          {
          // Internet Explorer
          try
            {
            xmlHttp=new ActiveXObject("Msxml2.XMLHTTP");
            }
          catch (e)
            {
            xmlHttp=new ActiveXObject("Microsoft.XMLHTTP");
            }
          }

    return xmlHttp;
}

