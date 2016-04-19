using System;
using System.Data;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Xml.Linq;
using System.Data.SqlClient;

/// <summary>
///Common 的摘要说明
/// </summary>
public class Common
{
    public Common()
    {
    }

    public static void InitPageEditPermision(object sessionAdmin, Control btnView, Control btnEdit, Control btnDel)
    {
        if (sessionAdmin != null)
        {
            bool isAdmin = bool.Parse(sessionAdmin.ToString());
            if (isAdmin)
            {
                btnView.Visible = false;
                btnEdit.Visible = true;
                btnDel.Visible = true;
            }
            else
            {
                btnView.Visible = true;
                btnEdit.Visible = false;
                btnDel.Visible = false;
            }
        }
        else
        {
            btnView.Visible = true;
            btnEdit.Visible = false;
            btnDel.Visible = false;
        }
    }
    public static void InitChildControls(ControlCollection controls)
    {
        foreach (Control ctrl in controls)
        {
            if (ctrl is TextBox)
            {
                TextBox txt = ctrl as TextBox;
                txt.Enabled = false;
            }
            if (ctrl is DropDownList)
            {
                DropDownList ddl = ctrl as DropDownList;
                ddl.Enabled = false;
            }
            if (ctrl is CheckBox)
            {
                CheckBox chk = ctrl as CheckBox;
                chk.Enabled = false;
            }
            if (ctrl is CheckBoxList)
            {
                CheckBoxList ckl = ctrl as CheckBoxList;
                ckl.Enabled = false;
            }
        }
    }


    public static void InitEditFormPermision(Page page, object sessionAdmin, System.Web.UI.HtmlControls.HtmlButton btnOK)
    {
        if (sessionAdmin != null)
        {
            bool isAdmin = bool.Parse(sessionAdmin.ToString());
            if (isAdmin)
            {
                return;
            }
            else
            {
                btnOK.Visible = false;
            }
        }
        else
        {
            btnOK.Visible = false;
        }

        foreach (Control control in page.Controls[0].Controls)
        {
            if (control is HtmlForm)
            {
                foreach (Control con in control.Controls)
                {
                    if (con is ContentPlaceHolder)
                    {
                        foreach (Control ctrl in con.Controls)
                        {
                            if (ctrl is TextBox)
                            {
                                TextBox txt = ctrl as TextBox;
                                txt.Enabled = false;
                            }
                            if (ctrl is DropDownList)
                            {
                                DropDownList ddl = ctrl as DropDownList;
                                ddl.Enabled = false;
                            }
                            if (ctrl is CheckBox)
                            {
                                CheckBox chk = ctrl as CheckBox;
                                chk.Enabled = false;
                            }
                            if (ctrl is CheckBoxList)
                            {
                                CheckBoxList ckl = ctrl as CheckBoxList;
                                ckl.Enabled = false;
                            }
                        }
                    }
                }
            }
        }
    }

    public static void InitEditFormPermision(Page page, object sessionAdmin, ImageButton btnOK)
    {
        if (sessionAdmin != null)
        {
            bool isAdmin = bool.Parse(sessionAdmin.ToString());
            if (isAdmin)
            {
                return;
            }
            else
            {
                btnOK.Visible = false;
            }
        }
        else
        {
            btnOK.Visible = false;
        }

        foreach (Control control in page.Controls[0].Controls)
        {
            if (control is HtmlForm)
            {
                foreach (Control con in control.Controls)
                {
                    if (con is ContentPlaceHolder)
                    {
                        foreach (Control ctrl in con.Controls)
                        {
                            if (ctrl is TextBox)
                            {
                                TextBox txt = ctrl as TextBox;
                                txt.Enabled = false;
                            }
                            if (ctrl is DropDownList)
                            {
                                DropDownList ddl = ctrl as DropDownList;
                                ddl.Enabled = false;
                            }
                            if (ctrl is CheckBox)
                            {
                                CheckBox chk = ctrl as CheckBox;
                                chk.Enabled = false;
                            }
                            if (ctrl is CheckBoxList)
                            {
                                CheckBoxList ckl = ctrl as CheckBoxList;
                                ckl.Enabled = false;
                            }
                        }
                    }
                }
            }
        }
    }

    public static void InitDropDownListSite(object isAdmin, object User_Site, DropDownList ddlSite, ImageButton imgButtonControl, Label lblText, HtmlButton btnControl)
    {
        if (isAdmin != null)
        {
            bool boolAdmin = bool.Parse(isAdmin.ToString());
            if (User_Site != null)
            {
                string site = User_Site.ToString();
                //if (ddlSite != null)
                //    ddlSite.SelectedValue = site;
                if (ddlSite != null)
                {
                    ddlSite.Items.Clear();
                    ddlSite.Items.Add(new ListItem(site));
                }
                if (boolAdmin)
                {
                }
                else
                {
                    ////ddlSite.SelectedValue = "12P4/P5";
                    //if (ddlSite != null)
                    //    ddlSite.Enabled = false;
                    if (imgButtonControl != null)
                    {
                        imgButtonControl.Enabled = false;
                    }
                    if (btnControl != null)
                    {
                        btnControl.Visible = false;
                    }
                }
            }
            else
            {
                //ddlSite.SelectedValue = "12P4/P5";
                //if (ddlSite != null)
                //    ddlSite.Enabled = false;
                if (ddlSite != null)
                {
                    ddlSite.Items.Clear();
                }
                if (imgButtonControl != null)
                {
                    imgButtonControl.Enabled = false;
                }
                if (btnControl != null)
                {
                    btnControl.Visible = false;
                }
            }

        }
        else
        {
            if (lblText != null)
            {
                lblText.Text = "程式出現錯誤，請聯絡管理員(蕭文豐)!";
            }
            //if (User_Site != null)
            //{
            //    string site = User_Site.ToString();
            //    ddlSite.SelectedValue = site;
            //}
            //else
            //{
            //    //ddlSite.SelectedValue = "12P4/P5";
            //    ddlSite.Enabled = false;
            //}
        }
    }

    public static void InitDropDownListSite(object isAdmin, object User_Site, DropDownList ddlSite, ImageButton imgButtonControl, Label lblText, HtmlButton btnControl, object isSiteAdmin)
    {
        if (isAdmin != null)
        {
            bool boolAdmin = bool.Parse(isAdmin.ToString());
            if (User_Site != null)
            {
                string site = User_Site.ToString();
                //if (ddlSite != null)
                //    ddlSite.SelectedValue = site;
                if (ddlSite != null && !boolAdmin)
                {
                    ddlSite.Items.Clear();
                    bool siteAdmin = isSiteAdmin == null ? false : bool.Parse(isSiteAdmin.ToString());
                    if (siteAdmin)
                    {
                        string sqlStr = "select distinct allowviewsite_no from SiteGroup inner join site on site.Site=sitegroup.site_no where sitegroup.site_no='" + site + "' and enabled=1 and  sitegroup.allowviewsite_no<>'" + site + "'";
                        DataTable dt = new DataTable();
                        using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["Radar"].ToString()))
                        {

                            using (SqlDataAdapter adapter = new SqlDataAdapter(sqlStr, conn))
                            {
                                try
                                {
                                    adapter.Fill(dt);
                                }
                                catch (Exception ex)
                                {

                                }
                            }
                        }
                        foreach (DataRow each in dt.Rows)
                        {
                            ddlSite.Items.Add(new ListItem(each["allowviewsite_no"].ToString()));
                        }
                    }

                    ddlSite.Items.Add(new ListItem(site));
                }
                if (boolAdmin)
                {
                }
                else
                {
                    ////ddlSite.SelectedValue = "12P4/P5";
                    //if (ddlSite != null)
                    //    ddlSite.Enabled = false;
                    if (imgButtonControl != null)
                    {
                        imgButtonControl.Enabled = false;
                    }
                    if (btnControl != null)
                    {
                        btnControl.Visible = false;
                    }
                }
            }
            else
            {
                //ddlSite.SelectedValue = "12P4/P5";
                //if (ddlSite != null)
                //    ddlSite.Enabled = false;
                if (ddlSite != null)
                {
                    ddlSite.Items.Clear();
                }
                if (imgButtonControl != null)
                {
                    imgButtonControl.Enabled = false;
                }
                if (btnControl != null)
                {
                    btnControl.Visible = false;
                }
            }

        }
        else
        {
            if (lblText != null)
            {
                lblText.Text = "程式出現錯誤，請聯絡管理員(蕭文豐)!";
            }
            //if (User_Site != null)
            //{
            //    string site = User_Site.ToString();
            //    ddlSite.SelectedValue = site;
            //}
            //else
            //{
            //    //ddlSite.SelectedValue = "12P4/P5";
            //    ddlSite.Enabled = false;
            //}
        }
    }




    public static void InitDropDownListSite(object isAdmin, object User_Site, DropDownList ddlSite, object isSiteAdmin, bool isReport, System.Web.UI.Page httpPage, bool isPermission)
    {
        if (User_Site == null) return;
        string site = User_Site.ToString();
        string sqlStr = "select distinct site_no from sitedeptgroup where enabled=1";
        if (isAdmin != null && bool.Parse(isAdmin.ToString()))//如果是管理員
        {
        }
        else
        {
            sqlStr = "select distinct site_no from sitedeptgroup";
        }
  
        DataTable dt = new DataTable();
        using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["Radar"].ToString()))
        {

            using (SqlDataAdapter adapter = new SqlDataAdapter(sqlStr, conn))
            {
                try
                {
                    adapter.Fill(dt);
                }
                catch (Exception ex)
                {

                }
            }
        }

        if (isAdmin != null && bool.Parse(isAdmin.ToString()) )//如果是管理員
        {
            if (ddlSite != null)
            {
                ddlSite.Items.Clear();

                foreach (DataRow each in dt.Rows)
                {
                    ddlSite.Items.Add(new ListItem(each["site_no"].ToString()));
                }
                ddlSite.SelectedValue = site;
            }
        }
        else
        {
            //if (isSiteAdmin != null && bool.Parse(isSiteAdmin.ToString()))//如果是部門管理員
            //{
                if (isReport)//如果是報表
                {
                    if (ddlSite != null)
                    {
                        ddlSite.Items.Clear();

                        foreach (DataRow each in dt.Rows)
                        {
                            ddlSite.Items.Add(new ListItem(each["site_no"].ToString()));
                        }
                        ddlSite.SelectedValue = site;
                    }
                }
                else//否則的話，無權限
                {
                    if (!isPermission)//如果不是權限設定
                    {
                        if (ddlSite != null)
                        {
                            ddlSite.Items.Clear();
                            ddlSite.Items.Add(new ListItem(site));
                        }
                    }
                    else//否則的話，無權限
                    {
                        httpPage.ClientScript.RegisterStartupScript(httpPage.GetType(), "", "<script>window.location.href='NoPermission.htm';</script>");
                        return;
                    }
                }
            //}
            //else
            //{
            //    if (ddlSite != null)
            //    {
            //        ddlSite.Items.Clear();
            //    }
            //    httpPage.ClientScript.RegisterStartupScript(httpPage.GetType(), "", "<script>window.location.href='NoPermission.htm';</script>");
            //    return;
            //}
        }
    }


    public static void InitDropDownListSite(object isAdmin, object User_Site, DropDownList ddlSite, object isSiteAdmin, bool isReport, System.Web.UI.Page httpPage, bool isPermission, string userDept)
    {
        if (User_Site == null) return;
        string site = User_Site.ToString();
        string sqlStr = "select distinct site_no from sitedeptgroup where enabled=1";

        if (isAdmin != null && bool.Parse(isAdmin.ToString()))//如果是管理員
        {
            sqlStr = "select distinct site_no from sitedeptgroup";
        }
        else
        {
            sqlStr += " and dept_no='" + userDept + "'";
        }

        sqlStr += " order by site_no";
        DataTable dt = new DataTable();
        using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["Radar"].ToString()))
        {

            using (SqlDataAdapter adapter = new SqlDataAdapter(sqlStr, conn))
            {
                try
                {
                    adapter.Fill(dt);
                }
                catch (Exception ex)
                {

                }
            }
        }

        if (isAdmin != null && bool.Parse(isAdmin.ToString()))//如果是管理員
        {
            if (ddlSite != null)
            {
                ddlSite.Items.Clear();

                foreach (DataRow each in dt.Rows)
                {
                    ddlSite.Items.Add(new ListItem(each["site_no"].ToString()));
                }
                if (ddlSite.Items.FindByValue(site) != null)
                {
                    ddlSite.SelectedValue = site;
                }
                else
                {
                    ddlSite.Items.Clear();
                }

            }
        }
        else
        {
            //if (isSiteAdmin != null && bool.Parse(isSiteAdmin.ToString()))//如果是部門管理員
            //{
                if (isReport)//如果是報表
                {
                    if (ddlSite != null)
                    {
                        ddlSite.Items.Clear();

                        foreach (DataRow each in dt.Rows)
                        {
                            ddlSite.Items.Add(new ListItem(each["site_no"].ToString()));
                        }
                        if (ddlSite.Items.FindByValue(site) != null)
                        {
                            ddlSite.SelectedValue = site;
                        }
                        else
                        {
                            ddlSite.Items.Clear();
                        }

                    }
                }
                else//否則的話，無權限
                {
                    if (!isPermission)//如果不是權限設定
                    {
                        if (ddlSite != null)
                        {
                            ddlSite.Items.Clear();
                            //ddlSite.Items.Add(new ListItem(site));
                            foreach (DataRow each in dt.Rows)
                            {
                                ddlSite.Items.Add(new ListItem(each["site_no"].ToString()));
                            }
                            if (ddlSite.Items.FindByValue(site) != null)
                            {
                                ddlSite.SelectedValue = site;
                            }
                            else
                            {
                                ddlSite.Items.Clear();
                            }

                        }
                    }
                    else//否則的話，無權限
                    {
                        httpPage.ClientScript.RegisterStartupScript(httpPage.GetType(), "", "<script>window.location.href='NoPermission.htm';</script>");
                        return;
                    }
                }
            //}
            //else
            //{
                //if (ddlSite != null)
                //{
                //    ddlSite.Items.Clear();
                //}
                //httpPage.ClientScript.RegisterStartupScript(httpPage.GetType(), "", "<script>window.location.href='NoPermission.htm';</script>");
                //return;
            //}
        }
    }



    public static void InitDropDownListDept(string site, bool isSiteAdmin, DropDownList ddlDept, string userDept)
    {
        if (ddlDept == null)
        {

        }
        else
        {
            if (isSiteAdmin)
            {
            }
            else
            {
                ddlDept.Items.Clear();
                ddlDept.Items.Add(new ListItem("", ""));
                string sqlStr = "select distinct department.dept_no,department.deptcode from SiteDeptGroup inner join department on sitedeptgroup.allowviewdept_no=department.dept_no where department.deptcode is not null and department.site_no='" + site + "' and sitedeptgroup.allowviewdept_no<>'" + site + "' and enabled=1";
                DataTable dt = new DataTable();
                using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["Radar"].ToString()))
                {
                    using (SqlDataAdapter adapter = new SqlDataAdapter(sqlStr, conn))
                    {
                        try
                        {
                            adapter.Fill(dt);
                        }
                        catch (Exception ex)
                        {

                        }
                    }
                }
                foreach (DataRow each in dt.Rows)
                {
                    ddlDept.Items.Add(new ListItem(each["deptcode"].ToString(), each["dept_no"].ToString()));
                }
            }
            string sql = "select distinct dept_no,deptcode from department where dept_no='" + userDept + "'";
            DataTable table = new DataTable();
            using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["Radar"].ToString()))
            {
                using (SqlDataAdapter adapter = new SqlDataAdapter(sql, conn))
                {
                    try
                    {
                        adapter.Fill(table);
                    }
                    catch (Exception ex)
                    {

                    }
                }
            }
            ddlDept.Items.Add(new ListItem(table.Rows[0]["deptcode"].ToString(), table.Rows[0]["dept_no"].ToString()));

        }
    }


    public static string CheckUserControlPurview(string employeeNo)
    {
        string hasPurview = "1";
        string sqlStr = "select isAdmin,dept_no,site_no from Department where dept_no in(select dept_no from Employee where sys_no='" + employeeNo + "')";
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
                            //Session["isAdmin"] = isAdmin.Length > 0 ? isAdmin : "false";
                            //Session["userDept"] = dt.Rows[0]["dept_no"].ToString();
                            //Session["Site"] = dt.Rows[0]["site_no"].ToString();
                            //Session["User_Site"] = dt.Rows[0]["site_no"].ToString();
                            if (dt.Rows[0]["site_no"].ToString().Trim().Length < 1 || dt.Rows[0]["site_no"].ToString().ToUpper().Equals("NULL"))
                            {
                                //Session["isAdmin"] = "false";
                                //this.Page.ClientScript.RegisterStartupScript(Page.GetType(), "", "<script>NoPermission();</script>");
                                //Session["RedirectPage"] = null;
                                hasPurview = "0";
                            }
                            //else if (Session["RedirectPage"] != null)
                            //{
                            ////    string url = Session["RedirectPage"].ToString();
                            ////    this.Page.ClientScript.RegisterStartupScript(Page.GetType(), "", "<script>document.getElementById('Iframe1').src ='" + url + "';</script>");
                            ////    Session["RedirectPage"] = null;
                            //    hasPurview = true;
                            //}
                        }
                        else
                        {
                            //this.Page.ClientScript.RegisterStartupScript(Page.GetType(), "", "<script>NoPermission();</script>");
                            hasPurview = "0";
                        }
                    }
                }
            }
        }
        catch (Exception ex)
        {
            //this.Page.ClientScript.RegisterStartupScript(Page.GetType(), "", "<script>NoPermission();</script>");
            hasPurview = "0";
        }
        return hasPurview;
    }
}
