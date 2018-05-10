cmdstdout = "在上限 5 個躍點上" & vbCrlf & _
"追蹤 hinet-hp.cdn.hinet.net [210.71.222.142] 的路由:" & vbCrlf & _
 vbCrlf & _
"  1     1 ms    <1 ms    <1 ms  172.16.88.254" & vbCrlf & _
"  2     3 ms     3 ms     2 ms  10.99.99.95" & vbCrlf & _
" 10     *        *        *     Request timed out" & vbCrlf & _
"  1    <1 ms     1 ms    <1 ms  172.16.89.254"& vbCrlf & _
"  2  172.16.89.254  reports: Destination host unreachable."& vbCrlf & _
"在上限 5 個躍點上追蹤 172.16.88.10 的路由"& vbCrlf & _
"  1  172.16.88.155  報表: 目的地主機無法連線。"& vbCrlf & _
"  1    <1 ms     1 ms    <1 ms  172.16.89.254"& vbCrlf & _
" 10     *        *        *     Request timed out" & vbCrlf & _
vbCrlf & _
"追蹤完成"

Wscript.Echo "cmdstdout:" & cmdstdout

PrintResult(cmdstdout)


Function PrintResult(cmdstdout)

	Dim lines 
	Set objRegEx = CreateObject("VBScript.RegExp")

	avail = 0
	
	'https://www.tutorialspoint.com/vbscript/vbscript_reg_expressions.htm
	objRegEx.Global = True
	objRegEx.IgnoreCase = True
	' objRegEx.Pattern = "\s+(\d+).*+(\d+)\s(\w+)\s+.*+\s+(.*)"
	objRegEx.Pattern = "\s+(\d+)\s+((\*)|((\w+)\s(\w+)))\s+((\*)|(\w+\s\w+))\s+((\*)|(\w+\s\w+))\s+(.*)"

	Set objRegExF2 = CreateObject("VBScript.RegExp")
	objRegExF2.Global = True
	objRegExF2.IgnoreCase = True
	objRegExF2.Pattern = "\s+(\d+)\s+([^\\ ]*)\s+(.*)"

	
		lines = split(cmdstdout, vbCrlf)
		For Each line In lines
		line = replace(line,"<","")
		
		if(objRegEx.Test(line)) Then
			
			Wscript.Echo "line match:" & line
			hop = objRegEx.Replace _
						(line,"$1")
				Wscript.Echo "Result $1:" & hop
			
			responsetime = objRegEx.Replace _
						(line,"$5")
				Wscript.Echo "Result $5:" & responsetime
			if(Len(responsetime) >0 ) then		
				if(CInt(responsetime) > 0 ) Then 
					avail = 100
				End if
			else
				avail = 0
			End If
			responseunit = objRegEx.Replace _
						(line,"$6")
				Wscript.Echo "Result $6:" & responseunit
			other = objRegEx.Replace _
					(line,"$7")
			Wscript.Echo "Result $7:" & other
			other = objRegEx.Replace _
					(line,"$12")
			Wscript.Echo "Result $12:" & other
			other = objRegEx.Replace _
					(line,"$13")
			Wscript.Echo "Result $13:" & other
		
		else
			
			if(objRegExF2.Test(line)) Then
				avail = 0
				
				Wscript.Echo "line not match:" & line
				other = objRegExF2.Replace _
					(line,"$1")
				Wscript.Echo "Result $1:" & other
				other = objRegExF2.Replace _
						(line,"$2")
				Wscript.Echo "Result $2:" & other
				other = objRegExF2.Replace _
						(line,"$3")
				Wscript.Echo "Result $3:" & other
				
			end if
				
			'Wscript.Echo "line not match:" & line
		end if
			Wscript.Echo "Avail: " & avail
		
		Next
		
		
			Wscript.Echo "Avail: " & avail
			
End Function



Wscript.quit


'https://technet.microsoft.com/zh-tw/library/2008.05.heyscriptingguy.aspx

Set objRegEx = CreateObject("VBScript.RegExp")

objRegEx.Global = True
objRegEx.Pattern = "(\d{3})-(\d{3})-(\d{4})"

strSearchString = "555-123-4567"
Wscript.Echo "strSearchString: "& strSearchString
strNewString = objRegEx.Replace _
(strSearchString,"($1) 333-$3")

Wscript.Echo "Result:" & strNewString


strNewString = objRegEx.Replace _
(strSearchString,"$1")
Wscript.Echo "Result $1:" & strNewString




