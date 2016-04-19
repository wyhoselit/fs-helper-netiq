function popup(url,name,w,h)
{
//http://www.quirksmode.org/js/popup.html
	var option = "scrollbars = 1, height = "+h+", width = "+w+""
	w = window.open( url, '', option )
	if (window.focus) {w.focus()}
	return false

}

function FilterEventsByComputer(szComputer)
{
	form1.submitAction.value = "FilterEventsByComputer";
	form1.Computer.value = szComputer;
	form1.submit();
}

