using System;
using System.Collections;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Xml.Linq;
using System.Data.SqlClient;
using System.IO ;
public partial class Error : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Application["Error"] != null)
        {
            if (Application["Error"].ToString().Length != 0)
            {
                //Session["ServerError"] = "";
                SqlConnection cnn = new SqlConnection("Data Source=fep-ap01;Initial Catalog=SystemControl;Persist Security Info=True;User ID=sa;Password=1");
                try
                {
                    string sqltext = " insert into Platform_Log(Platform_Name,Platform_Error,Create_Time) values('MCRadar','" + Application["Error"].ToString().Replace("\\", "\\\\").Replace("'", "''") + "',getdate())";
                    SqlCommand cmd = new SqlCommand();
                    cnn.Open();
                    cmd = new SqlCommand(sqltext, cnn);
                    cmd.ExecuteNonQuery();
                }
                catch (Exception ex)
                {
                    StreamWriter sw = new StreamWriter(File.Open(System.AppDomain.CurrentDomain.BaseDirectory.ToString() + "\\Error.txt", FileMode.Append));
                    sw.WriteLine(System.DateTime.Now.ToString("yyyy/MM/dd HH:mm:ss") + " \r\n" + ex.ToString() + " \r\n" + Application["Error"].ToString());
                    sw.Close();

                }
                finally
                {
                    Application["Error"] = null;
                    if (cnn.State == System.Data.ConnectionState.Open)
                    {
                        cnn.Close();
                        cnn.Dispose();
                    }
                }
            }
        }
    }
}
