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
using log4net;
using System.IO;
using NPOI.HSSF.UserModel;
using NPOI.HPSF;
using NPOI.POIFS.FileSystem;
using NPOI.HSSF.Util;
using tsmc.Radar.DataAccessLayer;


public partial class IMQRMicro_Summary_Data_Details : System.Web.UI.Page
{
    private static readonly ILog log = LogManager.GetLogger(System.Reflection.MethodBase.GetCurrentMethod().DeclaringType);

    SqlConnection cnn = new SqlConnection(ConfigurationManager.ConnectionStrings["Radar"].ToString());
    string sType_Name = "", sDept = "", sSection = "", sDate = "", sSite = "", sRule_name = "", sSystem = "";
    string Temp_Str = "";
    string[] Type_D, Rule_D;
    string sSql_Add = "";
    protected void Page_Load(object sender, EventArgs e)
    {
        //try
        //{

        if (!Page.IsPostBack)
        {
            string PageType = Request.QueryString["pType"];
            Session["PageType"] = PageType;

            lblLoc.Text = "報表查詢>>IMQR Offline Summary KPI>>明細";
            if (Request.QueryString["fromsys"] == null)
            {
                if (Request.QueryString["Date"] != null)
                {
                    Session.Add("S_CN", "Micro_Summary_Data.aspx");
                    Session.Add("S_DS", Request.QueryString["Dept"]);
                    Session.Add("S_SD", Request.QueryString["Date"].ToString());
                    Session.Add("S_TD", Request.QueryString["Rule"]);
                    Session.Add("S_DN", Request.QueryString["Site"]);
                    Session.Add("S_Type", Request.QueryString["Type"]);
                    Session.Add("S_BD", Request.QueryString["BeginTime"]);
                }
                Response.Write("<script language=JavaScript>window.location.href = 'Redirect.htm';</script>");
                //return;
            }
            Session["show"] = false;
            Session["myGridViewNum"] = -1;
            if (Request.QueryString["Type"] == null)
            {
                Response.Write("<script language=JavaScript>alert('無型別資料，請由首頁進入!!');window.parent.location.href='Default.aspx';</script>");
            }
            else
            {

                Session["Type"] = Request.QueryString["Type"];
                //Session["Type"] = "Dept;All";
                Type_D = Session["Type"].ToString().Split(';');
                Session["Dept"] = Request.QueryString["Dept"];
                //Session["Dept"] ="00F01100";
                Session["Date"] = Request.QueryString["Date"];
                //Session["Date"] = "201108";
                Session["Rule"] = Request.QueryString["Rule"];
                //Session["Rule"] = "FOUP";
                Rule_D = Session["Rule"].ToString().Split(';');
                Session["Site"] = Request.QueryString["Site"];
                //Session["Site"] ="12P4/P5";

                //AMC
                if (Rule_D != null && Rule_D[0].Length > 1)
                {
                    if (Rule_D[0] == "AMC")
                    {
                        sSql_Add = "select cc.UCL,cc.USL,cc.LCL,cc.LSL,a.site,a.ChartNO,a.System,a.MainType +'/'+a.SubType as Category,B.dept_desc as Dept"
                                   + " ,ToolList.Section  AS SECT,a.ToolID,a.MonitorItem as compound,a.samplingpoint,a.samplecount,alertcount,ooccount"
                                   + " from MonthSum a "
                                    + " left join ControlChart cc on (cc.chartno=a.chartno)"
                                    + " left join toollist on a.toolid= toollist.toolid"
                                   + " left join Department b on(a.Department =b.dept_no )"
                                   + " LEFT JOIN Department D ON(a.SECTION =D.dept_no )"
                                   + " left join ToolList  c on(a.ToolID =c.ToolID  and a.site=c.ownersite) "
                                   + " where a.MonthId ='" + Session["Date"] + "'  and a.site='" + Session["Site"] + "' "
                            //+ " and c.Technology +' '+ MainType+' '+SubType = '" + Rule_D[1] + "' ";
                        + " and a.ReportType='A' ";

                        if (Type_D[0] == "Dept")
                        {
                            sSql_Add = sSql_Add + " and B.dept_no ='" + Session["Dept"] + "'";
                        }
                        if (Type_D[1] == "Alert")
                        {
                            sSql_Add = sSql_Add + " and alertcount > 0";
                        }
                        lblLoc.Text = "報表查詢>>AMC Offline Summary KPI>>月報明細";
                    }
                    else//MQR
                    {
                        if (Rule_D[0] == "IMQR")
                        {
                            if (!string.IsNullOrEmpty(PageType))
                            {
                                if (PageType == "1")//周报
                                {
                                    if (Request.QueryString["isAll"] == null)
                                    {
                                        sSql_Add = "select Vender.Description SubType,Material.Description as MaterialDesc,a.MainType,cc.UCL,cc.USL,cc.LCL,cc.LSL,a.site,a.ChartNO,a.System,a.MainType +'/'+a.SubType as Category,B.dept_desc as Dept,"
                                            + " a.section AS SECT,"
                                        + "a.ToolID,a.MonitorItem as compound,a.samplingpoint,a.samplecount,alertcount,ooccount"
                                           + " from WeekSum a "
                                            + " left join ControlChart cc on (cc.chartno=a.chartno)"
                                            //+ " left join toollist on a.toolid= toollist.toolid"
                                           + " left JOIN Department B ON(a.Department =B.dept_no )"
                                           + " LEFT JOIN Department C ON(a.SECTION =C.dept_no )"
                                           + " left join Vender on a.SubType=Vender.VenderCode"
                                           + " left join Material on a.MainType=Material.MaterialCode"
                                           
                                           //+ " where a.WeekId ='" + Session["Date"] + "'  and a.site='" + Session["Site"] + "' "
                                           + " where a.WeekId ='" + Session["Date"] + "'  and a.site='" + Session["SummarySite"] + "' "
                                            //+ " AND a.DataSource = 'L' AND a.MainType<>'Tool FI' and a.system='" + Session["Rule"] + "' ";
                                             + " AND a.ReportType = 'I' and a.system='" + Rule_D[1] + "' ";
                                    }
                                    else
                                    {
                                        sSql_Add = "select Vender.Description SubType,Material.Description as MaterialDesc,a.MainType,cc.UCL,cc.USL,cc.LCL,cc.LSL,a.site,a.ChartNO,a.System,a.MainType +'/'+a.SubType as Category,B.dept_desc as Dept,"
                                            + " a.section AS SECT,"
                                        + "a.ToolID,a.MonitorItem as compound,a.samplingpoint,a.samplecount,alertcount,ooccount"
                                           + " from WeekSum a "
                                            + " left join ControlChart cc on (cc.chartno=a.chartno)"
                                            //+ " left join toollist on a.toolid= toollist.toolid"
                                           + " left JOIN Department B ON(a.Department =B.dept_no )"
                                           + " LEFT JOIN Department C ON(a.SECTION =C.dept_no )"
                                           + " left join Vender on a.SubType=Vender.VenderCode"
                                           + " left join Material on a.MainType=Material.MaterialCode"
                                           //+ " where a.WeekId ='" + Session["Date"] + "'  and a.site='" + Session["Site"] + "' "
                                           + " where a.WeekId ='" + Session["Date"] + "'  and a.site='" + Session["SummarySite"] + "' "
                                            //+ " AND a.DataSource = 'L' AND a.MainType<>'Tool FI' and a.system='" + Session["Rule"] + "' ";
                                             + " AND a.ReportType = 'I'";
                                    }
                                    if (Type_D[0] == "Dept")
                                    {
                                        if (Request.QueryString["isAll"] != "1")
                                        {
                                            sSql_Add = sSql_Add + " and B.dept_no ='" + Session["Dept"] + "'";
                                        }
                                    }
                                    if (Type_D[1] == "Alert")
                                    {
                                        sSql_Add = sSql_Add + " and alertcount > 0";
                                    }
                                    lblLoc.Text = "報表查詢>>IMQR ECOA Summary Report>>週報明細";
                                }
                                else
                                {
                                    if (Request.QueryString["isAll"] == null)
                                    {
                                        sSql_Add = "select  Vender.Description SubType,Material.Description as MaterialDesc,a.MainType,cc.UCL,cc.USL,cc.LCL,cc.LSL,a.site,a.ChartNO,a.System,a.MainType +'/'+a.SubType as Category,B.dept_desc as Dept,"
                                            + " a.section AS SECT,"
                                        + "a.ToolID,a.MonitorItem as compound,a.samplingpoint,a.samplecount,alertcount,ooccount"
                                           + " from DaySum a "
                                            + " left join ControlChart cc on (cc.chartno=a.chartno)"
                                            //+ " left join toollist on a.toolid= toollist.toolid"
                                           + " left JOIN Department B ON(a.Department =B.dept_no )"
                                           + " left join Vender on a.SubType=Vender.VenderCode"
                                           + " left join Material on a.MainType=Material.MaterialCode"
                                           + " LEFT JOIN Department C ON(a.SECTION =C.dept_no )"
                                           //+ " where a.DayId ='" + Session["Date"] + "'  and a.site='" + Session["Site"] + "' "
                                           + " where a.DayId ='" + Session["Date"] + "'  and a.site='" + Session["SummarySite"] + "' "
                                            //+ " AND a.DataSource = 'L' AND a.MainType<>'Tool FI' and a.system='" + Session["Rule"] + "' ";
                                             + " AND a.ReportType = 'I' and a.system='" + Rule_D[1] + "' ";
                                    }
                                    else
                                    {
                                        sSql_Add = "select  Vender.Description SubType,Material.Description as MaterialDesc,a.MainType,cc.UCL,cc.USL,cc.LCL,cc.LSL,a.site,a.ChartNO,a.System,a.MainType +'/'+a.SubType as Category,B.dept_desc as Dept,"
                                            + " a.section AS SECT,"
                                        + "a.ToolID,a.MonitorItem as compound,a.samplingpoint,a.samplecount,alertcount,ooccount"
                                           + " from DaySum a "
                                            + " left join ControlChart cc on (cc.chartno=a.chartno)"
                                            //+ " left join toollist on a.toolid= toollist.toolid"
                                           + " left JOIN Department B ON(a.Department =B.dept_no )"
                                           + " left join Vender on a.SubType=Vender.VenderCode"
                                           + " left join Material on a.MainType=Material.MaterialCode"
                                           + " LEFT JOIN Department C ON(a.SECTION =C.dept_no )"
                                          // + " where a.DayId ='" + Session["Date"] + "'  and a.site='" + Session["Site"] + "' "
                                           + " where a.DayId ='" + Session["Date"] + "'  and a.site='" + Session["SummarySite"] + "' "
                                            //+ " AND a.DataSource = 'L' AND a.MainType<>'Tool FI' and a.system='" + Session["Rule"] + "' ";
                                             + " AND a.ReportType = 'I'";
                                    }
                                    if (Type_D[0] == "Dept")
                                    {
                                        if (Request.QueryString["isAll"] != "1")
                                        {
                                            sSql_Add = sSql_Add + " and B.dept_no ='" + Session["Dept"] + "'";
                                        }
                                    }
                                    if (Type_D[1] == "Alert")
                                    {
                                        sSql_Add = sSql_Add + " and alertcount > 0";
                                    }
                                    lblLoc.Text = "報表查詢>>IMQR ECOA Summary Report>>日報明細";
                                }
                            }
                            else
                            {

                                if (Request.QueryString["isAll"] == null)
                                {
                                    sSql_Add = "select Vender.Description SubType,Material.Description as MaterialDesc,a.MainType,cc.UCL,cc.USL,cc.LCL,cc.LSL,a.site,a.ChartNO,"
                                       + " a.System,a.MainType +'/'+a.SubType as Category,B.dept_desc as Dept ,"
                                        + " a.section AS SECT,"
                                       + " a.ToolID,a.MonitorItem as compound,"
                                       + " a.samplingpoint,a.samplecount,alertcount,ooccount from MonthSum a"
                                       + " left join ControlChart cc on (cc.chartno=a.chartno)"
                                        //+" left join toollist on a.toolid= toollist.toolid"
                                       + " left JOIN Department B ON(a.Department =B.dept_no )"
                                       + " left join Material on a.MainType=Material.MaterialCode"
                                       + " left join Vender on a.SubType=Vender.VenderCode"
                                       + " LEFT JOIN Department C ON(a.SECTION =C.dept_no )"
                                       //+ " where a.MonthId ='" + Session["Date"] + "'  and a.site='" + Session["Site"] + "' AND a.ReportType= 'I' and"
                                       + " where a.MonthId ='" + Session["Date"] + "'  and a.site='" + Session["SummarySite"] + "' AND a.ReportType= 'I' and"
                                       + " a.system='" + Rule_D[1] + "'";
                                }
                                else
                                {
                                    sSql_Add = "select Vender.Description SubType,Material.Description as MaterialDesc,a.MainType,cc.UCL,cc.USL,cc.LCL,cc.LSL,a.site,a.ChartNO,"
                                       + " a.System,a.MainType +'/'+a.SubType as Category,B.dept_desc as Dept ,"
                                        + " a.section AS SECT,"
                                       + " a.ToolID,a.MonitorItem as compound,"
                                       + " a.samplingpoint,a.samplecount,alertcount,ooccount from MonthSum a"
                                       + " left join ControlChart cc on (cc.chartno=a.chartno)"
                                        //+" left join toollist on a.toolid= toollist.toolid"
                                       + " left JOIN Department B ON(a.Department =B.dept_no )"
                                       + " left join Material on a.MainType=Material.MaterialCode"
                                       + " left join Vender on a.SubType=Vender.VenderCode"
                                       + " LEFT JOIN Department C ON(a.SECTION =C.dept_no )"
                                       //+ " where a.MonthId ='" + Session["Date"] + "'  and a.site='" + Session["Site"] + "' AND a.ReportType= 'I' ";
                                        + " where a.MonthId ='" + Session["Date"] + "'  and a.site='" + Session["SummarySite"] + "' AND a.ReportType= 'I' ";
                                }

                                if (Type_D[0] == "Dept")
                                {
                                    if (Request.QueryString["isAll"] != "1")
                                    {
                                        sSql_Add = sSql_Add + " and B.dept_no ='" + Session["Dept"] + "'";
                                    }
                                }
                                if (Type_D[1] == "Alert")
                                {
                                    sSql_Add = sSql_Add + " and alertcount > 0";
                                }
                                lblLoc.Text = "報表查詢>>IMQR ECOA Summary Report>>月報明細";
                            }

                        }
                        else
                        {
                            if (!string.IsNullOrEmpty(PageType))
                            {
                                if (PageType == "1")//周报
                                {
                                    sSql_Add = "select cc.UCL,cc.USL,cc.LCL,cc.LSL,a.site,ToolList.Section  AS SECT,a.ChartNO,a.System,a.MainType +'/'+a.SubType as Category,dept_desc as Dept"
                                    + " ,a.ToolID,a.MonitorItem as compound,a.samplingpoint,a.samplecount,alertcount,ooccount"
                                    + " from  WeekSum a "
                                     + " left join ControlChart cc on (cc.chartno=a.chartno)"
                                     + " left join toollist on a.toolid= toollist.toolid"
                                    + " left JOIN Department B ON(a.Department =B.dept_no )"
                                    + " where a.WeekId ='" + Session["Date"] + "'  and a.site='" + Session["Site"] + "' "
                                        //+ " AND a.DataSource = 'Q' AND a.system='" + Rule_D[1] + "' ";
                                    + " AND a.ReportType = 'Q' AND a.system='" + Rule_D[1] + "' ";
                                    //if (Type_D[0] == "Dept")
                                    //{
                                    //    sSql_Add = sSql_Add + " and B.dept_no ='" + Session["Dept"] + "'";
                                    //}
                                    if (Type_D[1] == "Alert")
                                    {
                                        sSql_Add = sSql_Add + " and alertcount > 0";
                                    }
                                    lblLoc.Text = "報表查詢>>MQR Offline Summary KPI>>週報明細";
                                }
                                else//日报
                                {
                                    sSql_Add = "select a.site,ToolList.Section  AS SECT,a.ChartNO,a.System,a.MainType +'/'+a.SubType as Category,dept_desc as Dept"
                                    + " ,a.ToolID,a.MonitorItem as compound,a.samplingpoint,a.samplecount,alertcount,ooccount"
                                    + " from  DaySum a "
                                    + " left JOIN Department B ON(a.Department =B.dept_no )"
                                    + " left join toollist on a.toolid= toollist.toolid"
                                    + " where a.DayId ='" + Session["Date"] + "'  and a.site='" + Session["Site"] + "' "
                                        //+ " AND a.DataSource = 'Q' AND a.system='" + Rule_D[1] + "' ";
                                    + " AND a.ReportType = 'Q' AND a.system='" + Rule_D[1] + "' ";
                                    //if (Type_D[0] == "Dept")
                                    //{
                                    //    sSql_Add = sSql_Add + " and B.dept_no ='" + Session["Dept"] + "'";
                                    //}
                                    if (Type_D[1] == "Alert")
                                    {
                                        sSql_Add = sSql_Add + " and alertcount > 0";
                                    }
                                    lblLoc.Text = "報表查詢>>MQR Offline Summary KPI>>日報明細";
                                }
                            }
                            else
                            {
                                sSql_Add = "select cc.UCL,cc.USL,cc.LCL,cc.LSL,a.site,ToolList.Section  AS SECT,a.ChartNO,a.System,a.MainType +'/'+a.SubType as Category,dept_desc as Dept"
                                    + " ,a.ToolID,a.MonitorItem as compound,a.samplingpoint,a.samplecount,alertcount,ooccount"
                                    + " from MonthSum a "
                                     + " left join ControlChart cc on (cc.chartno=a.chartno)"
                                     + " left join toollist on a.toolid= toollist.toolid"
                                    + " left JOIN Department B ON(a.Department =B.dept_no )"
                                    + " where a.MonthId ='" + Session["Date"] + "'  and a.site='" + Session["Site"] + "' "
                                    //+ " AND a.DataSource = 'Q' AND a.system='" + Rule_D[1] + "' ";
                                    + " AND a.ReportType = 'Q' AND a.system='" + Rule_D[1] + "' ";
                                if (Type_D[0] == "Dept")
                                {
                                    sSql_Add = sSql_Add + " and B.dept_no ='" + Session["Dept"] + "'";
                                }
                                if (Type_D[1] == "Alert")
                                {
                                    sSql_Add = sSql_Add + " and alertcount > 0";
                                }



                                lblLoc.Text = "報表查詢>>MQR Offline Summary KPI>>月報明細";
                            }
                        }
                    }
                    Session["SCADSqlStr"] = sSql_Add;
                }
                else//SCAD
                {

                    if (!string.IsNullOrEmpty(PageType))
                    {
                        if (PageType == "1")//周报
                        {
                            sSql_Add = "select cc.UCL,cc.USL,cc.LCL,cc.LSL,a.site,a.ChartNO,a.System,a.MainType +'/'+a.SubType as Category,B.dept_desc as Dept"
                               + " ,ToolList.Section  AS SECT,a.ToolID,a.MonitorItem as compound,a.samplingpoint,a.samplecount,alertcount,ooccount"
                               + " from WeekSum a "
                                + " left join ControlChart cc on (cc.chartno=a.chartno)"
                                + " left join toollist on a.toolid= toollist.toolid"
                               + " left JOIN Department B ON(a.Department =B.dept_no )"
                               + " LEFT JOIN Department C ON(a.SECTION =C.dept_no )"
                               + " where a.WeekId ='" + Session["Date"] + "'  and a.site='" + Session["Site"] + "' "
                                //+ " AND a.DataSource = 'L' AND a.MainType<>'Tool FI' and a.system='" + Session["Rule"] + "' ";
                                 + " AND a.ReportType='S' and a.system='" + Session["Dept"] + "' ";

                            //if (Type_D[0] == "Dept")
                            //{
                            //    sSql_Add = sSql_Add + " and B.dept_no ='" + Session["Dept"] + "'";
                            //}
                            if (Type_D[1] == "Alert")
                            {
                                sSql_Add = sSql_Add + " and alertcount > 0";
                            }
                            lblLoc.Text = "報表查詢>>IMQR Offline Summary KPI>>週報明細";
                        }
                        else
                        {
                            sSql_Add = "select cc.UCL,cc.USL,cc.LCL,cc.LSL,a.site,a.ChartNO,a.System,a.MainType +'/'+a.SubType as Category,B.dept_desc as Dept"
                               + " ,ToolList.Section  AS SECT,a.ToolID,a.MonitorItem as compound,a.samplingpoint,a.samplecount,alertcount,ooccount"
                               + " from DaySum a "
                                + " left join ControlChart cc on (cc.chartno=a.chartno)"
                                + " left join toollist on a.toolid= toollist.toolid"
                               + " left JOIN Department B ON(a.Department =B.dept_no )"
                               + " LEFT JOIN Department C ON(a.SECTION =C.dept_no )"
                               + " where a.DayId ='" + Session["Date"] + "'  and a.site='" + Session["Site"] + "' "
                                //+ " AND a.DataSource = 'L' AND a.MainType<>'Tool FI' and a.system='" + Session["Rule"] + "' ";
                                 + " AND a.ReportType='S' and a.system='" + Session["Dept"] + "' ";

                            //if (Type_D[0] == "Dept")
                            //{
                            //    sSql_Add = sSql_Add + " and B.dept_no ='" + Session["Dept"] + "'";
                            //}
                            if (Type_D[1] == "Alert")
                            {
                                sSql_Add = sSql_Add + " and alertcount > 0";
                            }
                            lblLoc.Text = "報表查詢>>IMQR Offline Summary KPI>>日報明細";
                        }
                    }
                    else
                    {
                        sSql_Add = "select cc.UCL,cc.USL,cc.LCL,cc.LSL,a.site,a.ChartNO,a.System,a.MainType +'/'+a.SubType as Category,B.dept_desc as Dept"
                                + " ,toollist.section  AS SECT,a.ToolID,a.MonitorItem as compound,a.samplingpoint,a.samplecount,alertcount,ooccount"
                                + " from MonthSum a "
                                 + " left join ControlChart cc on (cc.chartno=a.chartno)"
                                 + " left join toollist on a.toolid= toollist.toolid"
                                + " left JOIN Department B ON(a.Department =B.dept_no )"
                                + " LEFT JOIN Department C ON(a.SECTION =C.dept_no )"
                                + " where a.MonthId ='" + Session["Date"] + "'  and a.site='" + Session["Site"] + "' "
                            //+ " AND a.DataSource = 'L' AND a.MainType<>'Tool FI' and a.system='" + Session["Rule"] + "' ";
                                  + " AND a.ReportType='S' and a.system='" + Rule_D[1] + "' ";

                        if (Type_D[0] == "Dept")
                        {
                            sSql_Add = sSql_Add + " and B.dept_no ='" + Session["Dept"] + "'";
                        }
                        if (Type_D[1] == "Alert")
                        {
                            sSql_Add = sSql_Add + " and alertcount > 0";
                        }
                        lblLoc.Text = "報表查詢>>IMQR Offline Summary KPI>>月報明細";
                    }
                    Session["SCADSqlStr"] = sSql_Add;
                }
                //DeBug用
                Label1.Text = sSql_Add;
                Label1.Visible = false;
                MyBind();   //==一定要加這一行！==
            }
            initButtonAndSelects();
        }
        else
        {
            if (Session["SCADSqlStr"] == null)
            {
                Response.Write("<script language=JavaScript>alert('超出登入時間，請由首頁重新進入!!');window.parent.location.href='Default.aspx';</script>");
            }
        }
        //}
        //catch (Exception ex)
        //{
        //    log.Error(ex.ToString());
        //}
    }
    private DataTable GetDataTable(string sqlStr)
    {
        DataTable rtnDt = new DataTable();
        using (SqlDataAdapter adapter = new SqlDataAdapter(sqlStr.ToString(), cnn))
        {
            try
            {
                adapter.Fill(rtnDt);
            }
            catch (Exception ex)
            {
                rtnDt = new DataTable();
            }
            finally
            {
                adapter.Dispose();
            }
        }
        return rtnDt;
    }

    private string getColValue(string sqlStr)
    {
        string rtnValue = "";
        object o = null;
        try
        {
            cnn.Open();
            SqlCommand cmd = cnn.CreateCommand();
            cmd.CommandText = sqlStr;
            o = cmd.ExecuteScalar();
            cmd.Dispose();
            rtnValue = o == null ? "" : o.ToString();
        }
        catch (Exception ex1)
        {

        }
        finally
        {
            cnn.Close();
        }
        return rtnValue;
    }

    protected void MyBind()
    {
        if (Session["SCADSqlStr"] == null)
        {
            Response.Write("<script language=JavaScript>alert('超出登入時間，請由首頁重新進入!!');window.parent.location.href='Default.aspx';</script>");
        }
        else
        {
            string sql = Session["SCADSqlStr"].ToString();
            DataTable dt = GetDataTable(Session["SCADSqlStr"].ToString());
            GridView1.DataSource = dt;
            GridView1.DataBind();
            srcCount.Text = "筆數：" + dt.Rows.Count.ToString();
            //SqlDataSource1.SelectCommand = Session["SCADSqlStr"].ToString();
            //SqlDataSource1.SelectCommand = Label1.Text;
        }
    }

    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {
        lblLoc.Text = "報表查詢>>IMQR Offline Summary KPI>>明細";
        try
        {
            if (Session["myGridViewNum"] != null && int.Parse(Session["myGridViewNum"].ToString()) == GridView1.SelectedIndex)
            {
                Session["show"] = false;
            }
            else
            {
                Session["show"] = true;
            }
            //==使用者一點選，就會把點選的「那一列」數字，存起來!   存在Session[]裡面
            Session["myGridViewNum"] = Convert.ToInt32(GridView1.SelectedIndex.ToString());

            MyBind();   //==一定要加這一行！==
        }
        catch (Exception ex)
        {
            log.Error(ex.ToString());
        }
    }

    protected void GridView1_Sorting(object sender, GridViewSortEventArgs e)
    {
        try
        {
            //==排序(Sorting)的時候，將所有狀態都恢復原狀！==
            Session["myGridViewNum"] = -1;
            MyBind();   //==一定要加這一行！==
            GridView1.SelectedIndex = -1;

            //GridView1.DataBind();
        }
        catch (Exception ex)
        {
            log.Error(ex.ToString());
        }
    }

    protected void GridView1_PreRender(object sender, EventArgs e)
    {
        try
        {
            for (int i = 0; i < GridView1.Rows.Count; i++)
            {
                //GridView1.Rows[i].Cells[9] 是 alertcount 
                if (GridView1.Rows[i].Cells[10].Text.Trim() != "0")//ooc
                {
                    for (int j = 0; j < GridView1.Rows[i].Cells.Count; j++)
                    {
                        GridView1.Rows[i].Cells[j].BackColor = System.Drawing.Color.Red;
                        GridView1.Rows[i].Cells[j].ForeColor = System.Drawing.Color.White;
                        //GridView1.Rows[i].Cells[j].Font.Size = 12;
                    }
                }
                else if (GridView1.Rows[i].Cells[9].Text.Trim() != "0") //alert
                {
                    for (int j = 0; j < GridView1.Rows[i].Cells.Count; j++)
                    {
                        GridView1.Rows[i].Cells[j].BackColor = System.Drawing.Color.Yellow;
                        GridView1.Rows[i].Cells[j].ForeColor = System.Drawing.Color.Blue;
                    }
                }
                else
                {
                    for (int j = 0; j < GridView1.Rows[i].Cells.Count; j++)
                    {
                        GridView1.Rows[i].Cells[j].BackColor = System.Drawing.Color.White;
                        GridView1.Rows[i].Cells[j].ForeColor = System.Drawing.Color.Black;
                    }
                }

            }
        }
        catch (Exception ex)
        {
            log.Error(ex.ToString());
        }
    }

    #region ExcelExport
    HSSFWorkbook hssfworkbook;
    public void WriteToFile(string filename)
    {
        //Write the stream data of workbook to the root directory
        FileStream file = new FileStream(filename, FileMode.Create);
        hssfworkbook.Write(file);
        file.Close();
    }

    public void InitializeWorkbook()
    {
        hssfworkbook = new HSSFWorkbook();

        //Create a entry of DocumentSummaryInformation
        DocumentSummaryInformation dsi = PropertySetFactory.CreateDocumentSummaryInformation();
        //dsi.Company = "NPOI Team";
        hssfworkbook.DocumentSummaryInformation = dsi;

        //Create a entry of SummaryInformation
        SummaryInformation si = PropertySetFactory.CreateSummaryInformation();
        //si.Subject = "NPOI SDK Example";
        hssfworkbook.SummaryInformation = si;
    }
    #endregion

    protected void btnExport_Click(object sender, EventArgs e)
    {
        //lblLoc.Text = "報表查詢>>IMQR Offline Summary KPI>>匯出";

        if (GridView1.Rows.Count == 0)
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "", "<script defer>alert('無匯出資料');</script>");
            return;
        }

        if (Session["SCADSqlStr"] == null)
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "", "<script defer>alert('無匯出資料');</script>");
            return;
        }
        else
        {
            string filename = Guid.NewGuid().ToString() + ".xls";
            InitializeWorkbook();
            HSSFSheet sheet = hssfworkbook.CreateSheet();
            string sql = "select site,System,MainType,MaterialDesc,Sect,Dept +'/'+ sect,Compound,char(UCL)+'/'+ char(USL),SubType,SampleCount,AlertCount,ooccount from (" + Session["SCADSqlStr"].ToString() + ")t";
            CommonDataHelper cdh = new CommonDataHelper();
            #region 表头
            HSSFRow headRow = sheet.CreateRow(0);
            headRow.CreateCell(0).SetCellValue("Site");
            headRow.CreateCell(1).SetCellValue("System");
            headRow.CreateCell(2).SetCellValue("料號");
            headRow.CreateCell(3).SetCellValue("料名");
            headRow.CreateCell(4).SetCellValue("Section");
            headRow.CreateCell(5).SetCellValue("部門/課別");
            headRow.CreateCell(6).SetCellValue("Compound");
            headRow.CreateCell(7).SetCellValue("UCL/LCL");
            headRow.CreateCell(8).SetCellValue("供應商");
            headRow.CreateCell(9).SetCellValue("USL/LSL");
            headRow.CreateCell(10).SetCellValue("Sampling");
            headRow.CreateCell(11).SetCellValue("Alert");
            headRow.CreateCell(12).SetCellValue("OOC");
            for (int headindex = 0; headindex < 13; headindex++)
            {
                HSSFCellStyle cellStyle = hssfworkbook.CreateCellStyle();
                cellStyle.FillForegroundColor = NPOI.HSSF.Util.HSSFColor.GREY_50_PERCENT.index;
                cellStyle.FillPattern = CellFillPattern.SOLID_FOREGROUND;
                //cellStyle.WrapText = false;
                HSSFFont cellfont = hssfworkbook.CreateFont();
                cellfont.FontHeightInPoints = 10;
                //cellfont.Boldweight = 700;
                cellfont.Boldweight = HSSFFont.BOLDWEIGHT_BOLD;
                cellfont.Color = HSSFColor.WHITE.index;
                cellStyle.SetFont(cellfont);

                headRow.GetCell(headindex).CellStyle = cellStyle;
            }
            headRow.Dispose();
            #endregion
            DataTable dt = cdh.SelectData(sql);
            int rowindex = 1;
            foreach (DataRow dr in dt.Rows)
            {
                HSSFRow dataRow = sheet.CreateRow(rowindex);

                for (int column = 0; column < dt.Columns.Count; column++)
                {
                    HSSFCell newCell = dataRow.CreateCell(column);
                    newCell.SetCellValue(dr[column].ToString());

                    HSSFCellStyle cellStyle = hssfworkbook.CreateCellStyle();

                    if (!dr["ooccount"].ToString().Trim().Equals("0"))//ooc
                    {
                        //cellStyle.FillBackgroundColor = HSSFColor.RED.index;
                        //cellStyle.FillForegroundColor = HSSFColor.WHITE.index;
                        cellStyle.FillForegroundColor = NPOI.HSSF.Util.HSSFColor.RED.index;
                        cellStyle.FillPattern = CellFillPattern.SOLID_FOREGROUND;
                        HSSFFont cellfont = hssfworkbook.CreateFont();
                        cellfont.Color = HSSFColor.WHITE.index;
                        cellStyle.SetFont(cellfont);
                        //GridView1.Rows[i].Cells[j].BackColor = System.Drawing.Color.Red;
                        //GridView1.Rows[i].Cells[j].ForeColor = System.Drawing.Color.White;
                    }
                    else if (!dr["alertcount"].ToString().Trim().Equals("0"))//alert
                    {
                        cellStyle.FillForegroundColor = NPOI.HSSF.Util.HSSFColor.YELLOW.index;
                        cellStyle.FillPattern = CellFillPattern.SOLID_FOREGROUND;
                        HSSFFont cellfont = hssfworkbook.CreateFont();
                        cellfont.Color = HSSFColor.BLUE.index;
                        cellStyle.SetFont(cellfont);
                    }


                    //cellStyle.FillBackgroundColor = NPOI.HSSF.Util.HSSFColor.WHITE.index;
                    dataRow.GetCell(column).CellStyle = cellStyle;
                    //cellStyle.FillForegroundColor
                }
                rowindex++;
            }
            //WriteToFile(filename);
            using (MemoryStream ms = new MemoryStream())
            {
                hssfworkbook.Write(ms);
                ms.Flush();
                ms.Position = 0;
                sheet.Dispose();

                Response.Clear();
                Response.Buffer = true;
                Response.Charset = "utf-8";
                Response.AppendHeader("Content-Disposition", "attachment;filename=" + Guid.NewGuid().ToString() + ".xls");
                Response.ContentEncoding = System.Text.Encoding.GetEncoding("utf-8");
                Response.ContentType = "application/x-excel ";
                Response.BinaryWrite(ms.GetBuffer());
                Response.End();
            }
        }



    }
    public override void VerifyRenderingInServerForm(Control control)
    {
        //base.VerifyRenderingInServerForm(control);
    }

    private void initButtonAndSelects()
    {

        //if (Session["isAdmin"] != null)
        //{
        //    bool isAdmin = bool.Parse(Session["isAdmin"].ToString());
        //    string userDept = Session["userDept"].ToString();
        //    if (isAdmin)
        //    {
        //    }
        //    else
        //    {
        //    }
        //}
        //else
        //{
        //    Label1.Text = "程式出現錯誤，請聯絡管理員(蕭文豐)!";
        //}
    }

    protected void btnCancel_Click(object sender, EventArgs e)
    {
        try
        {
            Session.Add("IsSendBack", "1");
            Server.Transfer("IMQRECOASummaryReport.aspx?tab=0&fromsys=1");
        }
        catch (Exception ex)
        {
            if (!(ex is System.Threading.ThreadAbortException))
                log.Error(ex.ToString());
        }
    }
    protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            DataTable dt = GridView1.DataSource as DataTable;
            if (dt.Rows.Count > 0)
            {
                DataRow row = dt.Rows[e.Row.RowIndex];
                string ucl = row["UCL"].ToString();
                string usl = row["USL"].ToString();
                string lcl = row["LCL"].ToString();
                string lsl = row["LSL"].ToString();
                string dept = row["dept"].ToString();
                string sect = row["sect"].ToString();
                //e.Row.Cells[6].Text = dept + "/" + sect;
                //e.Row.Cells[10].Text = ucl + "/" + usl;
                //e.Row.Cells[11].Text = lcl + "/" + lsl;
                e.Row.Cells[6].Text = ucl + "/" + lcl;
            }
        }
    }
}
