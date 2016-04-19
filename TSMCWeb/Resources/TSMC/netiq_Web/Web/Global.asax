<%@ Application Language="C#" %>

<script RunAt="server">
    
    void Application_Start(object sender, EventArgs e)
    {
        // Code that runs on application startup
        log4net.Config.XmlConfigurator.Configure();
    }


    void Application_End(object sender, EventArgs e)
    {
        //  Code that runs on application shutdown

    }

    void Application_Error(object sender, EventArgs e)
    {
        // Code that runs when an unhandled error occurs
        if (Server.GetLastError() is HttpException)
        {
            Exception ex = Server.GetLastError().GetBaseException();
            string errorurl = Request.Url.ToString();

            string errorInfo = "發生異常的頁面:" + errorurl;
            errorInfo += "\r\n異常訊息:" + ex.Message.ToString() + ex.StackTrace.ToString();

            //寫入log文件

            errorInfo = "發生異常的頁面:" + errorurl;
            errorInfo += "<br><br>異常訊息:" + ex.Message.ToString() + ex.StackTrace.ToString();

            //Application["Error"] = errorInfo;
            System.Data.SqlClient.SqlConnection cnn = new System.Data.SqlClient.SqlConnection(ConfigurationManager.ConnectionStrings["Radar"].ToString());
            try
            {
                cnn.Open();
                System.Data.SqlClient.SqlCommand cmd = cnn.CreateCommand();
                cmd.CommandText = "insert into Platform_Log(Platform_Name,Platform_Error,Create_Time) values('" + ex.Source + "','" + errorInfo + "', "+DateTime.Now.ToString("yyyy-MM-dd")+")";
                cmd.ExecuteNonQuery();
                cmd.Dispose();
                Server.ClearError();
            }
            catch
            {
                Response.Redirect("Error.aspx");
            }
            finally
            {
                cnn.Close();
            }
        }
        Server.ClearError();

    }


    void Session_Start(object sender, EventArgs e)
    {
        // Code that runs when a new session is started

    }

    void Session_End(object sender, EventArgs e)
    {
        // Code that runs when a session ends. 
        // Note: The Session_End event is raised only when the sessionstate mode
        // is set to InProc in the Web.config file. If session mode is set to StateServer 
        // or SQLServer, the event is not raised.

    }
       
</script>

