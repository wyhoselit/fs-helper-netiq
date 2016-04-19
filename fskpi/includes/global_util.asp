<%




  function   URIutf8(wide)   {  
      var   c,   s;  
      var   enc   =   "";  
      var   i   =   0;  
      while(i<wide.length)   {  
          c=   wide.charCodeAt(i++);  
          //   handle   UTF-16   surrogates  
          if   (c>=0xDC00   &&   c<0xE000)   continue;  
          if   (c>=0xD800   &&   c<0xDC00)   {  
              if   (i>=wide.length)   continue;  
              s=   wide.charCodeAt(i++);  
              if   (s<0xDC00   ||   c>=0xDE00)   continue;  
              c=   ((c-0xD800)<<10)+(s-0xDC00)+0x10000;  
          }  
          //   output   value  
          if   (c<0x80)   enc   +=   String.fromCharCode(c);  
          else   if   (c<0x800)   enc   +=   String.fromCharCode(0xC0+(c>>6),0x80+(c&0x3F));  
          else   if   (c<0x10000)   enc   +=   String.fromCharCode(0xE0+(c>>12),0x80+(c>>6&0x3F),0x80+(c&0x3F));  
          else   enc   +=   String.fromCharCode(0xF0+(c>>18),0x80+(c>>12&0x3F),0x80+(c>>6&0x3F),0x80+(c&0x3F));  
      }  
      return   enc;  
  }  
   
  var   hexchars   =   "0123456789ABCDEF";  
   
  function   toHex(n)   {  
      return   hexchars.charAt(n>>4)+hexchars.charAt(n   &   0xF);  
  }  
   
  var   okURIchars   =   "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789_-";  
   
  function   encodeURIComponentNew(s)   {  
      var   s   =   URIutf8(s);  
      var   c;  
      var   enc   =   "";  
      for   (var   i=   0;   i<s.length;   i++)   {  
          if   (okURIchars.indexOf(s.charAt(i))==-1)  
              enc   +=   "%"+toHex(s.charCodeAt(i));  
          else  
              enc   +=   s.charAt(i);  
      }  
      return   enc;  
  }  
  
function   utf8(wide)   {  
      var   c;  
	  var enc2 ="";
      var   i   =   0;  
      while(i<wide.length)   {  
          c=   wide.charCodeAt(i++);
		  enc2 += String.fromCharCode(38);
		  enc2 += String.fromCharCode(35)
		  enc2 += String.fromCharCode(120)
		  enc2 += c.toString(16)
		  enc2 += String.fromCharCode(59);
	}
	return enc2
}

var gsMonthNames = new Array(
'Jan',
'Feb',
'Mar',
'Apr',
'May',
'Jun',
'Jul',
'Aug',
'Sep',
'Oct',
'Nov',
'Dec'
);

var gsWeekNames = new Array(
'',
'Sun',
'Mon',
'Tue',
'Wed',
'Thu',
'Fri',
'Sat'
);

/*
Array.prototype.inArray = function (value) {
	var i;
	for (i=0; i < this.length; i++) {
		if (this[i] === value) {
			return true;
		}
	}
	return false;
};
Array.prototype.in_array_minus = function(search_term) {
  var i = this.length - 1;
  if (i >= 0) {
	 do {
		if (this[i] === search_term) {
		   return true;
		}
	 } while (i--);
  }
  return false;
}

*/

Date.prototype.getWeek = function (dowOffset) {
//http://www.meanfreepath.com/support/getting_iso_week.html
/*getWeek() was developed by Nick Baicoianu at MeanFreePath: http://www.meanfreepath.com */

dowOffset = typeof(dowOffset) == 'int' ? dowOffset : 0; //default dowOffset to zero
var newYear = new Date(this.getFullYear(),0,1);
var day = newYear.getDay() - dowOffset; //the day of week the year begins on
day = (day >= 0 ? day : day + 7);
var daynum = Math.floor((this.getTime() - newYear.getTime() -
(this.getTimezoneOffset()-newYear.getTimezoneOffset())*60000)/86400000) + 1;
var weeknum;
//if the year starts before the middle of a week
if(day < 4) {
weeknum = Math.floor((daynum+day-1)/7) + 1;
if(weeknum > 52) {
nYear = new Date(this.getFullYear() + 1,0,1);
nday = nYear.getDay() - dowOffset;
nday = nday >= 0 ? nday : nday + 7;
/*if the next year starts before the middle of
the week, it is week #1 of that year*/
weeknum = nday < 4 ? 1 : 53;
}
}
else {
weeknum = Math.floor((daynum+day-1)/7);
}
return weeknum;
};

//Date.prototype.getWeek = function() {
//http://javascript.about.com/library/blweekyear.htm
//var onejan = new Date(this.getFullYear(),0,1);
//return Math.ceil((((this - onejan) / 86400000) + onejan.getDay())/7);

//}

// Zero-Fill
String.prototype.zf = function(l) { return '0'.string(l - this.length) + this; }

// VB-like string
String.prototype.string = function(l) { var s = '', i = 0; while (i++ < l) { s += this; } return s; }

Number.prototype.zf = function(l) { return this.toString().zf(l); }

// the date format prototype
http://www.codeproject.com/KB/scripting/dateformat.aspx
Date.prototype.format = function(f)
{
    if (!this.valueOf())
        return ' ';

    var d = this;

    return f.replace(/(yyyy|mmmm|mmm|mm|dddd|ddd|dd|hhh|hh|nn|ss|a\/p)/gi,
        function($1)
        {
            switch ($1.toLowerCase())
            {
            case 'yyyy': return d.getFullYear();
            case 'mmmm': return gsMonthNames[d.getMonth()];
            case 'mmm':  return gsMonthNames[d.getMonth()].substr(0, 3);
            case 'mm':   return (d.getMonth() + 1).zf(2);
            case 'dddd': return gsDayNames[d.getDay()];
            case 'ddd':  return gsDayNames[d.getDay()].substr(0, 3);
            case 'dd':   return d.getDate().zf(2);
			case 'hhh':  return d.getHours().zf(2);
            case 'hh':   return ((h = d.getHours() % 12) ? h : 12).zf(2);
            case 'nn':   return d.getMinutes().zf(2);
            case 'ss':   return d.getSeconds().zf(2);
            case 'a/p':  return d.getHours() < 12 ? 'a' : 'p';
            }
        }
    );
}

function datediff(s,e)
{
	var one_hour=1000*60*60 ;
	
	return (s.getTime() - e.getTime())/one_hour; 
}

function numberformat(num,dec)
{
//http://www.programmingtalk.com/archive/index.php/t-2987.html
//http://phrogz.net/JS/Classes/ExtendingJavaScriptObjectsAndClasses.html#example3
	mul=Math.pow(10,dec);
	num=num*mul;
	num=Math.round(num);
	num = num/mul;
	var numstr=String(num);
	if(numstr.indexOf(".") == -1)
	{
	numstr = numstr + ".";
	for(nfi=0;nfi<dec;nfi++) numstr = numstr + "0";
	}
	decpl = numstr.length - numstr.indexOf(".");
	decpl = decpl - 1;
	if (decpl < dec)
	{
	for(nfi=decpl;nfi<dec;nfi++) numstr = numstr + "0";
	}
	return (numstr);

}

//http://www.chenjiliang.com/Article/View.aspx?ArticleID=2566&TypeID=31
 String.prototype.left=function(n){
     return this.slice(0,n-this.slice(0,n).replace(/[\x00-\xff]/g,"").length)
 };
 String.prototype.right=function(n){
     return this.slice(this.slice(-n).replace(/[\x00-\xff]/g,"").length-n)
 };
 
function paging_drop_menu(url, all_topics, start, topics_per_page,hidden){
		var l_nextpage='Next';
		var l_prevpage='Previous';
		var l_go = 'Go';
        var t= "<FORM ACTION=\""+url+"\" METHOD=\"POST\"> ";
t += "<TABLE BORDER=0 CELLPADDING=1 CELLSPACING=0 VALIGN=TOP >";
t += "    <tr>     <td> ";

url += (/\?/.test(url)) ? '&': '?';

var count = 1;
next = start + topics_per_page;
last_page = start - topics_per_page;
if(all_topics > topics_per_page)      //Upper Links
{
        t +=  "<font class=\"genmed\">Result Page: </font><font size=-1>\n ";
   if( start > 0) {
      t += "<a href=\""+url +"p="+last_page+"\" class=nav>"+l_prevpage+"</a> ";
   }


        t += "<SELECT onchange=\"submit()\" NAME=\"p\">";
   for( x = 0;  x <  all_topics; x++)  //Pager
   {
      if(0 == ( x % topics_per_page))
      {
                s = '';
                if(x == start) s = " SELECTED ";
                view_s = x+1;
                view_e = x+topics_per_page;
                if( view_e> all_topics)  view_e = all_topics;
                t += "<option value='"+x+"' "+s+">";
                t += view_s +" - " +view_e;
                t += "</option>\n";
      }
   }
t += "</SELECT><NOSCRIPT>";
t += hidden
t +="<INPUT TYPE=SUBMIT NAME=submit VALUE="+l_go+"> </NOSCRIPT>";

   if (next < all_topics) //Next page
   {
        t += " | <a href='"+ url +"p="+ next + "' class=nav>"+l_nextpage+"</a>";
   }
}
next = 0;

t += "</td></tr></table></FORM>";
return t;
}//print

%>