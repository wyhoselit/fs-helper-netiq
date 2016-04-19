<%


var strSQLServerName		//Holds the name of the SQL Server
var strSQLDBUserName		//Holds the user name (for SQL Server Authentication)
var strSQLDBPassword		//Holds the password (for SQL Server Authentication)
var strSQLDBName		//Holds name of a database on the server
var strSQLPort
var netiqDBName
 GetDB();

if(strSQLDBUserName.length > 0)
	strCon = "Provider=SQLOLEDB;Server=" + strSQLServerName + ","+strSQLPort+";User ID=" + strSQLDBUserName + ";Password=" + strSQLDBPassword + ";Database=" + strSQLDBName + ";"
else
	strCon= "Data Source=" + strSQLServerName + ","+strSQLPort+"; Provider=SQLOLEDB; Initial Catalog="+strSQLDBName+";Integrated Security=SSPI;"

	//strCon = "Provider=SQLOLEDB;Server=" + strSQLServerName + ";User ID=" + strSQLDBUserName + ";Password=" + strSQLDBPassword + ";Database=" + strSQLDBName + ";"

//Create database connection
//Create a connection odject
adoCon = Server.CreateObject("ADODB.Connection")


//Set the connection string to the database
adoCon.connectionstring = strCon
adoCon.ConnectionTimeout = 0
//Set an active connection to the Connection object
adoCon.Open

adoCon.CommandTimeout = 0 

%>