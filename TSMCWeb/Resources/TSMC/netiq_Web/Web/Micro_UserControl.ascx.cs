using System;
using System.Collections;
using System.Configuration;
using System.Data;
//using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Net;
using System.IO;
using System.Text;
using System.Data.SqlClient;
using log4net;

public partial class Micro_UserControl : System.Web.UI.UserControl
{
    private static readonly ILog log = LogManager.GetLogger(System.Reflection.MethodBase.GetCurrentMethod().DeclaringType);

    SqlConnection cnn = new SqlConnection(ConfigurationManager.ConnectionStrings["Radar"].ToString());
    string sType_Name = "", sDept = "", sSection = "", sDate = "", sSite = "", sRule_name = "";
    string[] Type_D;
    string sSql_Add = "";
    int Data_Count = 15;

    protected void Page_Load(object sender, EventArgs e)
    {
        try
        {
            //if (Session["Date"] == null)
            //{
            //    Response.Write("<script language=JavaScript>alert('超出登入時間，請由首頁重新進入!!');window.location.href='Default.aspx';</script>");
            //}
            //else
            //{
            sDate = Session["Date"].ToString();
            Create_KPI_Data();
            //}
        }
        catch (Exception ex)
        {
            log.Error(ex.ToString());
            Response.Write("<script language=JavaScript>alert('超出登入時間，請由首頁重新進入!!');window.parent.location.href='Default.aspx';</script>");
        }
    }


    protected void Create_KPI_Data()
    {
        DataSet ds = new DataSet();
        //sDate = "2011-05-03";
        //sDate = "2011-03-18";
        //sDate_old = "2011-03-18";
        string[] sType_D, Rule_D;
        try
        {
            sType_D = sType_Name.Split(';');

            cnn.Open();
            string sqltext = " ", ToolID = "";
            SqlDataAdapter da = new SqlDataAdapter(sqltext, cnn);
            Rule_D = Session["Rule"].ToString().Split(';');
            if (Session["ToolID"] != null && Session["ToolID"].ToString() != "")
            {
                ToolID = Session["ToolID"].ToString();

            }

            if (Rule_D != null && Rule_D[0].Length > 1)
            {
                if (Rule_D[0] == "AMC")
                {

                    //接下來顯示異常細項資料
                    sqltext = "select b.sectcode,d.DataNo,a.DataSource,d.alert,d.ooc,d.SamplingPoint,d.ChartNo,d.SampleTime,e.AlarmNo,e.AlarmDescription,dd.docoriname,dd.DocName,OWAPFile.FileName,a.ToolID,d.LogValue,C.UCL,e.Memo"
                            + " from MonthSum a "
                            + " JOIN Department B ON(a.Department =B.dept_no )"
                            + " join ControlChart C on(a.ChartNo =C.ChartNo )"
                            + " join ChartData D on(C.ChartNo=D.ChartNo AND CONVERT(char(6),D.SampleTime, 112) ='" + Session["Date"] + "' and a.ToolID =d.ToolID )"
                            + " left join ToolList  f on(a.ToolID =f.ToolID  and a.site=f.ownersite)  "
                            + " LEFT JOIN AlarmLog E ON(D.DataNo =E.DataNo)"
                            + " left join OWAPFile on(e.OWAPFileNo=OWAPFile.fileno) "
                            + " left join docDetail dd on(dd.alarmno=E.alarmno)"
                            + " where a.MonthId ='" + Session["Date"] + "'  and a.site='" + Session["Site"] + "' "
                            + " AND A.ChartNo ='" + Session["ChartNo"] + "' ";
                    if (ToolID.Length > 0)
                    {
                        sqltext += " AND A.TOOLID ='" + ToolID + "' ";
                    }

                    //sqltext += " and  a.MainType+' '+ a.SubType = '" + Rule_D[1] + "' ";
                }
                else//mQr
                {
                    if (Session["PageType"] == null)
                    {
                        //接下來顯示異常細項資料
                        sqltext = "select b.sectcode,d.DataNo,a.DataSource,d.alert,d.ooc,d.SamplingPoint,d.ChartNo,d.SampleTime,e.AlarmNo,e.AlarmDescription,dd.docoriname,dd.DocName,OWAPFile.FileName,a.ToolID,d.LogValue,C.UCL,e.Memo"
                                + " from MonthSum a "
                                + " JOIN Department B ON(a.Department =B.dept_no )"
                                + " join ControlChart C on(a.ChartNo =C.ChartNo )"
                                + " join ChartData D on(C.ChartNo=D.ChartNo AND CONVERT(char(6),D.SampleTime, 112) ='" + Session["Date"] + "' and a.ToolID =d.ToolID)"
                                + " LEFT JOIN AlarmLog E ON(D.DataNo =E.DataNo)" + " left join OWAPFile on(e.OWAPFileNo=OWAPFile.fileno) "
                                + " left join docDetail dd on(dd.alarmno=E.alarmno)"
                                + " where a.MonthId ='" + Session["Date"] + "'  and a.site='" + Session["Site"] + "' "
                                + " AND A.ChartNo ='" + Session["ChartNo"] + "' ";
                        if (ToolID.Length > 0)
                        {
                            sqltext += " AND A.TOOLID ='" + ToolID + "' ";
                        }

                        sqltext += " AND a.ReportType = 'Q'";
                        sqltext += "and a.system='" + Rule_D[1] + "'";
                        //+" AND a.DataSource = 'Q' and a.system='" + Session["Rule"] + "'";
                    }
                    else
                    {
                        string PageType = Session["PageType"].ToString();
                        if (PageType == "1")
                        {
                            sqltext = "select b.sectcode,d.DataNo,a.DataSource,d.alert,d.ooc,d.SamplingPoint,d.ChartNo,d.SampleTime,e.AlarmNo,e.AlarmDescription,dd.docoriname,dd.DocName,OWAPFile.FileName,a.ToolID,d.LogValue,C.UCL,e.Memo"
                                 + " from WeekSum a "
                                 + " JOIN Department B ON(a.Department =B.dept_no )"
                                 + " join ControlChart C on(a.ChartNo =C.ChartNo )"
                                 + " join ChartData D on(C.ChartNo=D.ChartNo AND CONVERT(char(6),D.SampleTime, 112) ='" + Session["Date"] + "' and a.ToolID =d.ToolID)"
                                 + " LEFT JOIN AlarmLog E ON(D.DataNo =E.DataNo)" + " left join OWAPFile on(e.OWAPFileNo=OWAPFile.fileno) "
                                 + " left join docDetail dd on(dd.alarmno=E.alarmno)"
                                 + " where a.WeekId ='" + Session["Date"] + "'  and a.site='" + Session["Site"] + "' "
                                 + " AND A.ChartNo ='" + Session["ChartNo"] + "' ";
                            if (ToolID.Length > 0)
                            {
                                sqltext += " AND A.TOOLID ='" + ToolID + "' ";
                            }

                            sqltext += " AND a.ReportType = 'Q'";
                            sqltext += "and a.system='" + Rule_D[1] + "'";
                        }
                        else
                        {
                            sqltext = "select b.sectcode,d.DataNo,a.DataSource,d.alert,d.ooc,d.SamplingPoint,d.ChartNo,d.SampleTime,e.AlarmNo,e.AlarmDescription,dd.docoriname,dd.DocName,OWAPFile.FileName,a.ToolID,d.LogValue,C.UCL,e.Memo"
                                 + " from DaySum a "
                                 + " JOIN Department B ON(a.Department =B.dept_no )"
                                 + " join ControlChart C on(a.ChartNo =C.ChartNo )"
                                 + " join ChartData D on(C.ChartNo=D.ChartNo AND CONVERT(char(8),D.SampleTime, 112) ='" + Session["Date"] + "' and a.ToolID =d.ToolID)"
                                 + " LEFT JOIN AlarmLog E ON(D.DataNo =E.DataNo)" + " left join OWAPFile on(e.OWAPFileNo=OWAPFile.fileno) "
                                 + " left join docDetail dd on(dd.alarmno=E.alarmno)"
                                 + " where a.DayId ='" + Session["Date"] + "'  and a.site='" + Session["Site"] + "' "
                                 + " AND A.ChartNo ='" + Session["ChartNo"] + "' ";
                            if (ToolID.Length > 0)
                            {
                                sqltext += " AND A.TOOLID ='" + ToolID + "' ";
                            }

                            sqltext += " AND a.ReportType = 'Q'";
                            sqltext += "and a.system='" + Rule_D[1] + "'";
                        }
                    }

                }
            }
            else//SCAD
            {
                if (Session["PageType"] == null)
                {
                    //接下來顯示異常細項資料
                    sqltext = "select b.sectcode,d.DataNo,a.DataSource,d.alert,d.ooc,d.SamplingPoint,d.ChartNo,d.SampleTime,e.AlarmNo,e.AlarmDescription,dd.docoriname,dd.DocName,OWAPFile.FileName,a.ToolID,d.LogValue,C.UCL,e.Memo"
                            + " from MonthSum a "
                            + " JOIN Department B ON(a.Department =B.dept_no )"
                            + " join ControlChart C on(a.ChartNo =C.ChartNo )"
                            + " join ChartData D on(C.ChartNo=D.ChartNo AND CONVERT(char(6),D.SampleTime, 112) ='" + Session["Date"] + "' and a.ToolID =d.ToolID)"
                            + " LEFT JOIN AlarmLog E ON(D.DataNo =E.DataNo)" + " left join OWAPFile on(e.OWAPFileNo=OWAPFile.fileno) "
                            + " left join docDetail dd on(dd.alarmno=E.alarmno)"
                            + " where a.MonthId ='" + Session["Date"] + "' and a.Department is not null and a.Department <>''  and a.site='" + Session["Site"] + "' "
                            + " AND A.ChartNo ='" + Session["ChartNo"] + "' ";
                    if (ToolID.Length > 0)
                    {
                        sqltext += " AND A.TOOLID ='" + ToolID + "' ";
                    }

                    sqltext += " AND a.ReportType='S' ";
                    sqltext += "and a.system='" + Rule_D[1] + "'";
                    //+" AND a.DataSource = 'L'" + ((Session["isOk"] == null || Session["isOk"].ToString() == "1") ? " AND a.MainType<>'Tool FI'" : "") + " and a.system='" + Session["Rule"] + "'";
                }
                else
                {
                    string PageType = Session["PageType"].ToString();
                    if (PageType == "1")
                    {
                        sqltext = "select b.sectcode,d.DataNo,a.DataSource,d.alert,d.ooc,d.SamplingPoint,d.ChartNo,d.SampleTime,e.AlarmNo,e.AlarmDescription,dd.docoriname,dd.DocName,OWAPFile.FileName,a.ToolID,d.LogValue,C.UCL,e.Memo"
                           + " from WeekSum a "
                           + " JOIN Department B ON(a.Department =B.dept_no )"
                           + " join ControlChart C on(a.ChartNo =C.ChartNo )"
                           + " join ChartData D on(C.ChartNo=D.ChartNo AND d.WeekId ='" + Session["Date"] + "' and a.ToolID =d.ToolID)"
                           + " LEFT JOIN AlarmLog E ON(D.DataNo =E.DataNo)" + " left join OWAPFile on(e.OWAPFileNo=OWAPFile.fileno) "
                           + " left join docDetail dd on(dd.alarmno=E.alarmno)"
                           + " where a.WeekId ='" + Session["Date"] + "' and a.Department is not null and a.Department <>''  and a.site='" + Session["Site"] + "' "
                           + " AND A.ChartNo ='" + Session["ChartNo"] + "' ";
                        if (ToolID.Length > 0)
                        {
                            sqltext += " AND A.TOOLID ='" + ToolID + "' ";
                        }

                        sqltext += " AND a.ReportType='S' ";
                        sqltext += "and a.system='" + Rule_D[1] + "'";
                    }
                    else
                    {
                        sqltext = "select b.sectcode,d.DataNo,a.DataSource,d.alert,d.ooc,d.SamplingPoint,d.ChartNo,d.SampleTime,e.AlarmNo,e.AlarmDescription,dd.docoriname,dd.DocName,OWAPFile.FileName,a.ToolID,d.LogValue,C.UCL,e.Memo"
                           + " from DaySum a "
                           + " JOIN Department B ON(a.Department =B.dept_no )"
                           + " join ControlChart C on(a.ChartNo =C.ChartNo )"
                           + " join ChartData D on(C.ChartNo=D.ChartNo AND  CONVERT(char(8),D.SampleTime, 112) ='" + Session["Date"] + "' and a.ToolID =d.ToolID)"
                           + " LEFT JOIN AlarmLog E ON(D.DataNo =E.DataNo)" + " left join OWAPFile on(e.OWAPFileNo=OWAPFile.fileno) "
                           + " left join docDetail dd on(dd.alarmno=E.alarmno)"
                           + " where a.DayId ='" + Session["Date"] + "' and a.Department is not null and a.Department <>'' and a.site='" + Session["Site"] + "' "
                           + " AND A.ChartNo ='" + Session["ChartNo"] + "' ";
                        if (ToolID.Length > 0)
                        {
                            sqltext += " AND A.TOOLID ='" + ToolID + "' ";
                        }

                        sqltext += " AND a.ReportType='S' ";
                        sqltext += "and a.system='" + Rule_D[1] + "'";
                    }
                }

            }
            da = new SqlDataAdapter(sqltext, cnn);
            //Label2.Text = sqltext;
            da.Fill(ds, "tags");
            System.Data.DataView dv = new DataView();
            dv.Table = ds.Tables["tags"];
            //列出全部資料
            dv.RowFilter = "";
            RowData_Insert(dv, "Normal");
        }
        catch (Exception ex)
        {
            log.Error(ex.ToString());
            Response.Write("<script language=JavaScript>alert('超出登入時間，請由首頁重新進入!!');window.parent.location.href='Default.aspx';</script>");
        }
        finally
        {
            ds.Clear();
            ds.Dispose();
            cnn.Close();
            cnn.Dispose();
        }
    }
    protected void RowData_Insert(DataView dv, string sType)
    {
        bool isAdmin = bool.Parse(Session["isAdmin"].ToString());
        int RowIndex = 0;
        int cosRow = 0;
        string sChartNo = "";
        string Font_1 = "", Font_2 = "", sAlert = "", sUCL = "";
        string sEditMemo = "", sEditMemo_1 = "";

        Label1.Text = Label1.Text + "<table border='1px' cellspacing='0' bordercolor=#E1E1E1 style=' height: 20px;background-color: white;color:Black;  width: 800px;'  cellpadding='1' cellspacing='0' frame='border' rules='all'>";

        //Label1.Text = Label1.Text + "<tr><td align=center style='width:30px'></td>";
        Label1.Text = Label1.Text + "<tr class='gridhead'>";
        Label1.Text = Label1.Text + "<td align=center>NO</td>";
        Label1.Text = Label1.Text + "<td align=center>OWAP 流程</td>";
        Label1.Text = Label1.Text + "<td align=center>課別</td>";
        Label1.Text = Label1.Text + "<td align=center>Time</td>";
        Label1.Text = Label1.Text + "<td align=center>ToolID</td>";
        Label1.Text = Label1.Text + "<td align=center>Val</td>";
        Label1.Text = Label1.Text + "<td align=center>Alert</td>";
        //Label1.Text = Label1.Text + "<td align=center>UCL</td>";
        Label1.Text = Label1.Text + "<td align=center>Description</td>";
        Label1.Text = Label1.Text + "<td align=center>Memo</td>";
        Label1.Text = Label1.Text + "<td align=center>附件</td>";
        Label1.Text = Label1.Text + "</tr>";

        if (dv.Count > 0)
        {

            for (int i = 0; i < dv.Count; i++)
            {
                Label1.Text = Label1.Text + "<tr >";
                //string bgcolor = "";
                //if (dv.Table.Rows[i]["alert"].ToString().ToLower().Equals("true"))//alert
                //{
                //    bgcolor = " background-color:Yellow";
                //}
                //else if (dv.Table.Rows[i]["ooc"].ToString().ToLower().Equals("true"))//ooc
                //{
                //    bgcolor = " background-color:Red";
                //}

                //Label1.Text = Label1.Text + "<td style='" + bgcolor + "'></td>";

                cosRow = cosRow + 1;
                if (sType == "OOC" || sType == "Alert" || dv[i]["AlarmDescription"].ToString() != "")
                {
                    Font_1 = "<font color=red>";
                    Font_2 = "</font>";

                }
                else
                {
                    Font_1 = "";
                    Font_2 = "";
                }
                string fileMemo = string.Empty;
                if (sType == "OOC" || sType == "Alert" || dv[i]["AlarmDescription"].ToString() != "")
                {
                    Font_1 = "<font color=red>";
                    Font_2 = "</font>";
                    //if (!isAdmin)
                    //{
                    //    sEditMemo = "<br>編輯";
                    //}
                    //else
                    //{
                    sEditMemo = "<br><A HREF=\"#\" onClick=\"window.open('Micro_EditMemo.aspx?NO=" + dv[i]["AlarmNo"] + "&Date=" + sDate + "&Type=" + Session["Type"].ToString() + "&Rule=" + Session["Rule"].ToString() + "&Dept=" + (Session["Dept"] == null ? "" : Session["Dept"].ToString()) + "', 'Joseph', config='height=270,width=400, top=300,left= 300')\">編輯</A> ";
                    //}
                    //sEditMemo = "<br><A HREF=\"#\" onClick=\"window.open('http://fep-ap01/MCRadar/AMC_EditMemo.aspx?NO=" + dv[i]["AlarmNo"] + "&Date=" + sDate + "&Type=" + sType_Name + "&Rule=" + sRule_name + "&Dept=" + sDept + "', 'Joseph', config='height=310,width=220, top=300,left= 300')\">編輯</A> ";
                    sEditMemo_1 = sEditMemo;
                    //fileMemo = "<a href='DocFolder\\" + dv[i]["docoriname"] + "' target=\"_blank\">" + dv[i]["docname"] + "</a>";
                    fileMemo = "<a href='DownLoadFile.aspx?filename=" + dv[i]["docoriname"] + "' target=\"_blank\">" + dv[i]["docname"] + "</a>";
                }
                else
                {
                    Font_1 = "";
                    Font_2 = "";
                    sEditMemo = "";
                    fileMemo = "";
                }

                //Label1.Text = Label1.Text + "<tr ><td align=center>" + Font_1 + cosRow + Font_2 + "</td>";
                Label1.Text = Label1.Text + "<td align=center height='30'>" + Font_1 + cosRow + Font_2 + "</td>";
                //Label1.Text = Label1.Text + "<td align=center height='30'>" + Font_1 + "<a href='OWAP/" + dv[i]["filename"] + "' target='_blank'>" + dv[i]["filename"] + "</a>" + Font_2 + "</td>";

                Label1.Text = Label1.Text + "<td align=center height='30'>" + Font_1 + "<a href='DownLoadFile.aspx?isOwap=1&filename=" + dv[i]["filename"] + "' target='_blank'>" + dv[i]["filename"] + "</a>" + Font_2 + "</td>";
                //Label1.Text = Label1.Text + "<td align=center height='30'>" + Font_1 + "<a href='DocFolder/" + dv[i]["filename"] + "' target='_blank'>" + dv[i]["filename"] + "</a>" + Font_2 + "</td>";
                Label1.Text = Label1.Text + "<td align=center>" + Font_1 + dv[i]["sectcode"] + Font_2 + "</td>";
                Label1.Text = Label1.Text + "<td align=center>" + Font_1 + Convert.ToDateTime(dv[i]["SampleTime"]).ToString("yyyy-MM-dd hh:mm") + Font_2 + "</td>";
                Label1.Text = Label1.Text + "<td align=center>" + Font_1 + dv[i]["ToolID"] + Font_2 + "</td>";

                if (dv[i]["LogValue"].ToString() != "")
                {

                    string paras = dv[i]["ChartNo"].ToString();
                    Label1.Text = Label1.Text + "<td align=center>" + Font_1 + "<a style='color:Blue;text-decoration:underline;cursor:pointer' cn='" + paras + "' ds='" + dv[i]["DataSource"].ToString() + "' sd='" + sDate + "' td='" + dv[i]["ToolID"].ToString() + "' dn='" + dv[i]["DataNo"].ToString() + "' onclick='RePage($(this));'>" + dv[i]["LogValue"] + "</a>" + Font_2 + "</td>";

                }
                else
                {
                    Label1.Text = Label1.Text + "<td align=center></td>";
                }
                sAlert = "";
                sUCL = "";
                if (dv[i]["UCL"].ToString() != "0" & dv[i]["UCL"].ToString() != "")
                {
                    sUCL = dv[i]["UCL"].ToString();
                    sAlert = (Convert.ToDouble(sUCL) * 0.8).ToString();
                }

                if (sAlert != "")
                {
                    Label1.Text = Label1.Text + "<td align=center>" + Font_1 + sAlert + Font_2 + "</td>";
                }
                else
                {
                    Label1.Text = Label1.Text + "<td align=center></td>";
                }


                //if (sUCL != "")
                //{
                //    Label1.Text = Label1.Text + "<td align=center>" + Font_1 + sUCL + Font_2 + "</td>";
                //}
                //else
                //{
                //    Label1.Text = Label1.Text + "<td align=center></td>";
                //}



                Label1.Text = Label1.Text + "<td align=center>" + Font_1 + dv[i]["AlarmDescription"] + Font_2 + "</td>";
                Label1.Text = Label1.Text + "<td align=center width=125px  style='word-wrap: break-word;word-break:break-all;'>" + Font_1 + dv[i]["Memo"] + Font_2 + sEditMemo + "</td>";
                Label1.Text = Label1.Text + "<td align=center width=125px  style='word-wrap: break-word;word-break:break-all;'>" + fileMemo + "</td>";
                Label1.Text = Label1.Text + "</tr>";

            }
        }
        else
        {
            Label1.Text = Label1.Text + "<tr><td align=center colspan  =" + Data_Count + " >NO Data</td></tr>";
        }
        Label1.Text = Label1.Text + "</table><br><br>";
    }
}
