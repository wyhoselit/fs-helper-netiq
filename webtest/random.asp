<html>
<meta http-equiv="Content-Type" content="text/html;charset=UTF-8">
<meta charset="UTF-8">
<%
text = "有關鍵字, 無關鍵字, 找不到關鍵字"

wordArray = split(text, ",")
max=3
min = 0
Randomize
rand = Int((max-min+1)*Rnd+min)

thisword = wordArray(rand)

response.write("rand: "& rand & "=> return " & thisword	)


%>

</html>