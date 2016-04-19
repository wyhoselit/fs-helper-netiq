using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using log4net;
using System.Configuration;
using System.Data;

public partial class _Default : System.Web.UI.Page
{
    private static readonly ILog log = LogManager.GetLogger(System.Reflection.MethodBase.GetCurrentMethod().DeclaringType);
 
    protected void Page_Load(object sender, EventArgs e)
    {
        string[] ntName = this.Page.User.Identity.Name.Split('\\');

        //string employeeNo = ntName[ntName.Length - 1];
        string employeeNo = "WFHSIAO";
        //string employeeNo = "WBKUO";
        //string employeeNo = "E030299";
        Session.Add("LoginByDefault", "1");

        //string sqlStr = "select isAdmin,dept_no,site_no from Department where dept_no in(select dept_no from Employee where sys_no='" + employeeNo + "')";
        string sqlStr = "select distinct emp.isAdmin,emp.employee_no,emp.isSiteAdmin,emp.dept_no,dep.site_no from Employee emp left join Department dep on(emp.dept_no=dep.dept_no) where sys_no='" + employeeNo + "'";
        try
        {
            using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["Radar"].ToString()))
            {
                using (SqlCommand cmd = conn.CreateCommand())
                {
                    cmd.CommandText = sqlStr;
                    cmd.CommandType = CommandType.Text;
                    using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        if (conn.State != System.Data.ConnectionState.Open)
                            conn.Open();
                        sda.Fill(dt);
                        sda.Dispose();
                        if (dt.Rows.Count > 0)
                        {
                            string isAdmin = dt.Rows[0]["isAdmin"].ToString();
                            Session["isAdmin"] = isAdmin.Length > 0 ? isAdmin : "false";
                            string isSiteAdmin = dt.Rows[0]["isSiteAdmin"].ToString();
                            Session["isSiteAdmin"] = isSiteAdmin.Length > 0 ? isSiteAdmin : "false";
                            Session["userDept"] = dt.Rows[0]["dept_no"].ToString();
                            Session["Site"] = dt.Rows[0]["site_no"].ToString();
                            Session["User_Site"] = dt.Rows[0]["site_no"].ToString();
                            Session["User_NO"] = dt.Rows[0]["employee_no"].ToString();
                            if (dt.Rows[0]["site_no"].ToString().Trim().Length < 1 || dt.Rows[0]["site_no"].ToString().ToUpper().Equals("NULL"))
                            {
                                Session["isAdmin"] = "false";
                                Session["isSiteAdmin"] = "false";
                                //ClientScript.RegisterStartupScript(Page.GetType(), "", "<script>NoPermission();</script>");
                                Session["RedirectPage"] = null;
                                return;
                            }
                            if (Session["RedirectPage"] != null)
                            {
                                string url = Session["RedirectPage"].ToString();
                                ClientScript.RegisterStartupScript(Page.GetType(), "", "<script>document.getElementById('Iframe1').src ='" + url + "';</script>");
                                Session["RedirectPage"] = null;
                            }
                        }
                        else
                        {
                            ClientScript.RegisterStartupScript(Page.GetType(), "", "<script>NoPermission();</script>");
                        }
                    }
                }
            }
        }
        catch (Exception ex)
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "", "<script>NoPermission();</script>");
        }
    }

}
