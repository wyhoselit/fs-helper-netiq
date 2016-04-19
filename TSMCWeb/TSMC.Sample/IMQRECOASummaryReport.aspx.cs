using System;
using System.Data;
using System.Configuration;
using System.Collections;
using System.Collections.Generic;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.Net;
using System.IO;
using System.Text;
using System.Data.SqlClient;
using log4net;
using tsmc.Radar.DataAccessLayer;
using tsmc.Radar.DBHelper;
using tsmc.Radar.KPIService;

public partial class IMQRECOASummaryReport : System.Web.UI.Page
{
    private static readonly ILog log = LogManager.GetLogger(System.Reflection.MethodBase.GetCurrentMethod().DeclaringType);
    KPIServiceHelper ksh = new KPIServiceHelper();
    KPISummaryHtmlHelper kshh = new KPISummaryHtmlHelper();
    string sSite = "";
    string sYear = System.DateTime.Now.ToString("yyyy");
    string sMonth = System.DateTime.Now.ToString("MM");
    string sDate = System.DateTime.Now.ToString("yyyy-MM-dd");
    string sDate_old = System.DateTime.Now.AddDays(-1).ToString("yyyy-MM-dd");
    string sNDate = System.DateTime.Now.ToString("yyyy-MM-dd");

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            if (Request.QueryString["radio"] == null)
            {
                rbnMonth.Checked = true;
                rbnWeek.Checked = false;
                rbnDay.Checked = false;
            }
            else
            {
                string radio = Request.QueryString["radio"];
                if (radio == "1")
                {
                    rbnMonth.Checked = false;
                    rbnWeek.Checked = false;
                    rbnDay.Checked = true;
                }
                else
                {
                    rbnMonth.Checked = false;
                    rbnWeek.Checked = true;
                    rbnDay.Checked = false;
                }
            }
            initControls();
            for (int i = 1; i <= 12; i++)
            {
                ddlMonth.Items.Add(i.ToString("00"));
            }
            for (int i = -3; i <= 0; i++)
            {
                ddlYear.Items.Add(System.DateTime.Now.AddYears(i).ToString("yyyy"));
            }

            ddlYear.Text = sYear;
            ddlMonth.Text = sMonth;
            sDate = sYear + sMonth;
            txtDate.Text = sNDate;
            ddlYear_SelectedIndexChanged(sender, e);

            if (Session["Site"] != null)
            {
                ddlSite.Text = Session["Site"].ToString();
                sSite = ddlSite.Text;
            }

            if (!string.IsNullOrEmpty(Request.QueryString["tab"]))
                TabContainer1.ActiveTabIndex = Convert.ToInt32(Request.QueryString["tab"]);


            //CDepartmentAccess departmentAccess = new CDepartmentAccess();
            //ddlSite.DataSource = departmentAccess.SelectDistinct("site_no", null);
            //ddlSite.DataSource = departmentAccess.SelectDistinct("site_no", null);
            //ddlSite.DataTextField = "site_no";
            //ddlSite.DataValueField = "site_no";
            //ddlSite.DataBind();

            initButtonAndSelects();

            if (Session["IsSendBack"] != null)
            {
                if (Session["IsSendBack"].ToString().Equals("1"))
                {
                    btnRefresh_Click(sender, e);
                    Session["IsSendBack"] = null;
                }
            }
            else
            {
                btnRefresh_Click(sender, e);
            }
            lblLoc.Text = "報表查詢>>IMQR ECOA Summary Report";
        }
        Session["SummaryTabIndex"] = TabContainer1.ActiveTabIndex;

    }


    protected void Create_KPI_Report()
    {
        DataView dv_Dept = new DataView();


        //讀取所有的部門

        dv_Dept = ksh.getAllDepartment(ddlYear.Text, ddlMonth.Text, ddlSite.Text).DefaultView;

        #region IMQR 報表

        if (rbnMonth.Checked)//月报
        {
            dv_Dept.RowFilter = "ReportType='I'";
            IMQRMonth.Controls.Clear();
            DataTable SCADMonthSystem = ksh.getIMQRMonthSystem(ddlYear.Text, ddlMonth.Text, ddlSite.Text);
            HtmlTable SCADMonthTable = kshh.getIMQRMonthHtmlTable(dv_Dept, SCADMonthSystem, ddlYear.Text, ddlMonth.Text, ddlSite.Text);
            IMQRMonth.Controls.Add(SCADMonthTable);
        }
        sDate = txtDate.Text.Trim().Length > 0 ? txtDate.Text.Trim() : System.DateTime.Now.ToString("yyyy-MM-dd");
        string sDate_old = txtDate.Text.Trim().Length > 0 ? System.DateTime.Parse(txtDate.Text.Trim()).AddDays(-1).ToString("yyyy-MM-dd") : System.DateTime.Now.AddDays(-1).ToString("yyyy-MM-dd");
        if (rbnDay.Checked)//日报
        {
            IMQRDay.Controls.Clear();
            HtmlTable SCADDayTable = kshh.getIMQRDayHtmlTable(sDate, sDate_old, ddlSite.Text);
            IMQRDay.Controls.Add(SCADDayTable);
        }

        if (rbnWeek.Checked)
        {
            IMQRWeekly.Controls.Clear();
            HtmlTable SCADWeeklyTable = kshh.getIMQRWeeklyHtmlTable(ddlWeek.Text, ddlYear.Text, ddlSite.Text);
            IMQRWeekly.Controls.Add(SCADWeeklyTable);
        }

        #endregion

    }


    protected void btnExportClick(object sender, EventArgs e)
    {

        int flag = TabContainer1.ActiveTabIndex;

        if (flag == 0)
        {
            if (IMQRMonth.Text.Contains("沒有資料"))
            {
                ClientScript.RegisterStartupScript(Page.GetType(), "", "<script defer>alert('無匯出資料');</script>");
                return;
            }
        }


        Response.Clear();
        Response.Buffer = true;
        Response.Charset = "big5";
        Response.AppendHeader("Content-Disposition", "attachment;filename=" + Guid.NewGuid().ToString() + ".xls");
        Response.ContentEncoding = System.Text.Encoding.GetEncoding("big5");
        Response.ContentType = "application/x-excel ";
        this.EnableViewState = false;

        System.IO.StringWriter objStringWriter = new System.IO.StringWriter();
        System.Web.UI.HtmlTextWriter objHtmlTextWriter = new System.Web.UI.HtmlTextWriter(objStringWriter);
        if (flag == 0)
        {
            this.IMQRMonth.RenderControl(objHtmlTextWriter);
        }

        string strWriter = objStringWriter.ToString();
        strWriter = strWriter.Replace("<table style='height: 20px; width: 100%;' border='0' cellpadding='0' cellspacing='0' rules='all'>",
            "<table style='height: 20px;  width: 100%;border-color:#000000;border-width:1px;' border='1' cellpadding='0' cellspacing='0' rules='all'>").Replace("</a></td>", "&nbsp;</a></td>");
        Response.Write(strWriter);

        Response.End();
    }

    protected void btnRefresh_Click(object sender, EventArgs e)
    {
        if (Session["IsSendBack"] != null)
        {
            if (Session["PageType"] == null)//月报
            {
                rbnMonth.Checked = true;
                rbnWeek.Checked = false;
                rbnDay.Checked = false;
                string date = Session["Date"].ToString();
                ddlMonth.SelectedValue = date.Substring(4, 2);
                ddlYear.SelectedValue = date.Substring(0, 4); ;
                ddlSite.SelectedValue = Session["SummarySite"].ToString();
                TabContainer1.ActiveTabIndex = Session["SummaryTabIndex"] == null ? short.Parse("0") : short.Parse(Session["SummaryTabIndex"].ToString());
            }
            else
            {
                if (Session["PageType"].ToString() == "1")//周报
                {
                    rbnMonth.Checked = false;
                    rbnWeek.Checked = true;
                    rbnDay.Checked = false;
                    string date = Session["Date"].ToString();
                    ddlYear.SelectedValue = date.Substring(0, 4);
                    //ddlWeekYear_SelectedIndexChanged(sender, e);
                    ddlSite.SelectedValue = Session["SummarySite"].ToString();
                    TabContainer1.ActiveTabIndex = Session["SummaryTabIndex"] == null ? short.Parse("0") : short.Parse(Session["SummaryTabIndex"].ToString());
                }
                else
                {
                    rbnMonth.Checked = false;
                    rbnWeek.Checked = false;
                    rbnDay.Checked = true;
                    string date = Session["Date"].ToString();
                    ddlSite.SelectedValue = Session["SummarySite"].ToString();
                    txtDate.Text = date.Substring(0, 4) + "-" + date.Substring(4, 2) + "-" + date.Substring(6, 2);
                    TabContainer1.ActiveTabIndex = Session["SummaryTabIndex"] == null ? short.Parse("0") : short.Parse(Session["SummaryTabIndex"].ToString());
                }
            }
        }

        sMonth = ddlMonth.Text;
        sYear = ddlYear.Text;

        sSite = ddlSite.Text;
        sDate = sYear + sMonth;
        Session["SummaryYear"] = sYear;
        Session["SummaryMonth"] = sMonth;
        Session["SummarySite"] = sSite;
        initControls();
        ddlYear_SelectedIndexChanged(sender, e);
        Create_KPI_Report();

        lblLoc.Text = "報表查詢>>IMQR ECOA Summary Report";
    }

    private void initButtonAndSelects()
    {
        Common.InitDropDownListSite(Session["isAdmin"], Session["User_Site"], ddlSite, Session["isSiteAdmin"], true, this, false, Session["userDept"] == null ? "" : Session["userDept"].ToString());

        if (ddlSite.Items.Count == 0)
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "", "<script>window.location.href='NoPermission.htm';</script>");
            return;
        }
        if (Session["amc_site"] != null) ddlSite.SelectedValue = Session["amc_site"].ToString();
        if (Session["amc_date"] != null)
        {
            txtDate.Text = Session["amc_date"].ToString();
            sDate = Convert.ToDateTime(txtDate.Text).ToString("yyyy-MM-dd");
            sDate_old = Convert.ToDateTime(txtDate.Text).AddDays(-1).ToString("yyyy-MM-dd");
        }
    }

    protected void TabContainer1_ActiveTabChanged(object sender, EventArgs e)
    {
        Session["SummaryTabIndex"] = TabContainer1.ActiveTabIndex.ToString();

        Create_KPI_Report();
        lblLoc.Text = "報表查詢>>" + TabContainer1.ActiveTab.HeaderText;
    }
    private void initControls()
    {
        if (rbnMonth.Checked)
        {
            tdYear.Visible = true;
            tdYearTxt.Visible = true;
            trMonth.Visible = true;
            trMonthTxt.Visible = true;
            trWeek.Visible = false;
            trWeekTxt.Visible = false;
            trText.Visible = false;
            trTextTxt.Visible = false;
            IMQRMonth.Visible = true;
            IMQRWeekly.Visible = false;
            IMQRDay.Visible = false;
        }
        else if (rbnWeek.Checked)
        {
            tdYear.Visible = true;
            tdYearTxt.Visible = true;
            trMonth.Visible = false;
            trMonthTxt.Visible = false;
            trWeek.Visible = true;
            trWeekTxt.Visible = true;
            trText.Visible = false;
            trTextTxt.Visible = false;
            IMQRWeekly.Visible = true;
            IMQRDay.Visible = false;
            IMQRMonth.Visible = false;

        }
        else if (rbnDay.Checked)
        {
            tdYear.Visible = false;
            tdYearTxt.Visible = false;
            trMonth.Visible = false;
            trMonthTxt.Visible = false;
            trWeek.Visible = false;
            trWeekTxt.Visible = false;
            trText.Visible = true;
            trTextTxt.Visible = true;
            IMQRDay.Visible = true;
            IMQRWeekly.Visible = false;
            IMQRMonth.Visible = false;
        }
    }

    protected void RadioButton_CheckedChanged(object sender, EventArgs e)
    {
        initControls();
        ddlYear_SelectedIndexChanged(sender, e);
        Create_KPI_Report();
    }

    protected void ddlYear_SelectedIndexChanged(object sender, EventArgs e)
    {
        string currentWeek = ksh.getCurrentWeekNo();
        DataTable weeks = ksh.getWeekNoOfCurrentYear(ddlYear.Text);
        ddlWeek.Items.Clear();
        foreach (DataRow each in weeks.Rows)
        {
            ddlWeek.Items.Add(new ListItem(each["weekno"].ToString()));
        }
        if (ddlWeek.Items.FindByText(currentWeek) != null)
        {
            ddlWeek.Text = currentWeek;
        }
        else
        {
            ddlWeek.SelectedIndex = ddlWeek.Items.Count - 1;
        }
        if (IsPostBack)
        {
            Create_KPI_Report();
        }
    }
}
