using System;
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
using System.Web.UI.DataVisualization.Charting;

public partial class Micro_TagData : System.Web.UI.Page
{
    SqlConnection cnn = new SqlConnection(ConfigurationManager.ConnectionStrings["Radar"].ToString());
    string sChartNO = "", sChartType = "", sDate = "", sDate_to = "", sToolID = "", sDataNo = "";
    protected void Page_Load(object sender, EventArgs e)
    {
        this.Title = "Tag Chart ";
        //WebTools.RemoveCache(this);
        //http://fep-ap01/RadarTest/IMQRMicro_TagData.aspx?Site=12P4/P5&ChartNO=23932&ChartType=I&Date=201203&tool=&DataNo=582897
        if (!Page.IsPostBack)
        {
            //string sqlStr = "select distinct toolid from ChartData order by toolid";
            //DataTable dt = GetDataTable(sqlStr);
            ////foreach (DataRow each in dt.Rows)
            //{
            //    ddlToolId.Items.Add(new ListItem(each["toolid"].ToString(), each["toolid"].ToString()));
            //}
            //ddlToolId.Items.Insert(0, new ListItem("ALL", ""));
//            if (Request.QueryString["fromsys"] == null)
//            {

//               // +"<a style='color:Blue;text-decoration:underline;cursor:pointer' cn='" + Request.QueryString["ChartNo"]
//                    //+ "' ds='" + Session["Site"] + "' sd='" + Session["Date"]
////+ "' ds='" + Session["SummarySite"] + "' sd='" + Session["Date"]
////+ "' td='" + dv[i]["ToolID"].ToString() + "' dn='" + sSystem + "' da='" + sDataNo
////+ "' ct='" + (Session["PageType"] == null ? "" : Session["PageType"]) + "' onclick='RePage($(this));'>" + dv[i]["LogValue"] + "</a>" + Font_2 + "</td>";


//                if (Request.QueryString["ChartNO"] != null && Request.QueryString["ChartType"] != null && Request.QueryString["Date"] != null)
//                {
//                    Session.Add("ds", Request.QueryString["Site"].ToString());
//                    Session.Add("sd", Request.QueryString["Date"].ToString());
//                    Session.Add("td", Request.QueryString["tool"].ToString());
//                    Session.Add("dn", "");
//                    Session.Add("ct", "");
//                    Session.Add("da", Request.QueryString["DataNo"].ToString());
//                }
//                Response.Write("<script language=JavaScript>window.location.href = 'IMQRRedirect.htm';</script>");

//            }

            //if (Request.QueryString["ChartNO"] == null || Request.QueryString["ChartType"] == null || Request.QueryString["Date"] == null)
            //{
            //    Response.Write("<script language=JavaScript>alert('無Tag資料，請由首頁進入!!');window.location.href = 'Default.aspx';</script>");
            //}
            //else
            //{
                H_Date.Value = Request.QueryString["Date"];

                H_ChartNo.Value = Request.QueryString["ChartNO"];

                H_ChartType.Value = Request.QueryString["ChartType"];
                if (H_ChartType.Value == "I")
                {
                    H_ChartType.Value = "";
                }
                H_System.Value = Request.QueryString["system"];

                H_Site.Value = Request.QueryString["Site"];

                sDataNo = Request.QueryString["DataNo"];
                //if (ddlToolId.Items.FindByValue(sToolID) != null)
                //{
                //    ddlToolId.SelectedValue = sToolID;
                //}


                Create_Tag_Data();
            //}
            //tbDateTo.Text = sDate;
        }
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
    protected void Create_Tag_Data()
    {
        Chart1.ChartAreas[0].BorderDashStyle = ChartDashStyle.Solid;
        Chart1.ChartAreas[0].AxisX.Title = "Date";
        Chart1.ChartAreas[0].AxisX.TextOrientation = TextOrientation.Horizontal;
        Chart1.ChartAreas[0].AxisX.MajorGrid.Enabled = true;
        Chart1.ChartAreas[0].AxisX.MajorTickMark.Enabled = false;
        Chart1.ChartAreas[0].AxisX.MajorGrid.Interval = 1;
        Chart1.ChartAreas[0].AxisY.MajorTickMark.Enabled = false;
        Chart1.ChartAreas[0].AxisY.Title = "Val";
        Chart1.ChartAreas[0].AxisY2.MajorTickMark.Enabled = false;
        Chart1.Series[0].Points.Clear();
        Chart1.Series[1].Points.Clear();
        Chart1.Series[2].Points.Clear();
        string sqlStr = "select SamplingPoint  from MonthSum where MonthId='" + H_Date.Value + "' and ChartNo='" + H_ChartNo.Value + "' and site='" + H_Site.Value + "' AND ReportType = 'I' and system='" + H_System.Value + "'";
        Double New_UCL =0;
        Double New_DCL = 0;
        Double New_LAL = 0;

        if (H_ChartType.Value == "1")
        {
            sqlStr = "select SamplingPoint  from WeekSum where WeekId='" + H_Date.Value + "' and ChartNo='" + H_ChartNo.Value + "' and site='" + H_Site.Value + "' AND ReportType = 'I' and system='" + H_System.Value + "'";
        }
        else if (H_ChartType.Value == "0")
        {
            sqlStr = "select SamplingPoint  from DaySum where DayId='" + H_Date.Value + "' and ChartNo='" + H_ChartNo.Value + "' and site='" + H_Site.Value + "' AND ReportType = 'I' and system='" + H_System.Value + "'";
        }
        DataTable dt = GetDataTable(sqlStr);
        if (dt.Rows.Count > 0)
        {
            Chart1.Titles[0].Text = H_Site.Value + "_" + H_System.Value + "_" + dt.Rows[0]["SamplingPoint"].ToString();
            Chart1.Series[0].LegendText = Chart1.Titles[0].Text;
        }
        if (H_ChartType.Value == "undefined" || H_ChartType.Value == "")
        {
            //接下來顯示異常細項資料
            sqlStr = "select h.lal,a.toolid,d.DataNo,d.LogValue,d.SampleTime,f.max_val,c.UCL,c.UCL as O_UCL,h.UAL,case when g.Average is null then 0 else g.Average end as Average,case  when g.StdDev is null then 0 else g.StdDev end as StdDev,min_val "
                    + " from MonthSum a "
                    + " JOIN Department B ON(a.Department =B.dept_no )"
                    + " join ControlChart C on(a.ChartNo =C.ChartNo )"
                    + " join ChartData D on(C.ChartNo=D.ChartNo AND CONVERT(char(6),D.SampleTime, 112) ='" + H_Date.Value + "')"
                    //+ " join (select ChartNo,MAX(LogValue) as max_val,MIN(LogValue) as min_val  from ChartData group by ChartData.ChartNo)f on(C.ChartNo=f.ChartNo)"
                    + " join (select ChartNo,MAX(LogValue) as max_val,MIN(LogValue) as min_val  from (select * from ChartData where CONVERT(char(6),SampleTime, 112) ='" + H_Date.Value + "'and ChartNo='" + H_ChartNo.Value + "')aa group by ChartNo )f on(C.ChartNo=f.ChartNo )"
                    + " LEFT JOIN AlarmLog E ON(D.DataNo =E.DataNo)"
                    + " LEFT JOIN AlarmLog h ON(h.DataNo ='" + sDataNo + "') "
                    + " left join OWAPFile on(e.OWAPFileNo=OWAPFile.fileno) "
                    + " left join docDetail dd on(dd.alarmno=E.alarmno)"
                    + " left Join Baseline  g on(a.ChartNo =g.ChartNo and d.SampleTime between g.RefBeginTime and g.RefEndTime ) "
                    + " where a.MonthId ='" + H_Date.Value + "'  and a.site='" + H_Site.Value + "' "
                    + " AND A.ChartNo ='" + H_ChartNo.Value + "' "
                //+ " AND A.TOOLID ='" + ToolID + "' "
                //+ " AND a.ReportType = 'I' and a.system='" + H_System.Value + "' order by SampleTime  ";
                     + " AND a.ReportType = 'I'  order by SampleTime  ";
            //+" AND a.DataSource = 'Q' and a.system='" + Session["Rule"] + "'";
        }
        else
        {
            if (H_ChartType.Value == "1")
            {
                sqlStr = "select  h.lal,a.toolid,d.DataNo,d.LogValue,d.SampleTime,f.max_val,c.UCL,c.UCL as O_UCL,h.UAL,case when g.Average is null then 0 else g.Average end as Average,case  when g.StdDev is null then 0 else g.StdDev end as StdDev,min_val " 
                     + " from WeekSum a "
                     + " JOIN Department B ON(a.Department =B.dept_no )"
                     + " join ControlChart C on(a.ChartNo =C.ChartNo )"
                     + " join ChartData D on(C.ChartNo=D.ChartNo)"
                     //+ " join (select ChartNo,MAX(LogValue) as max_val,MIN(LogValue) as min_val  from ChartData group by ChartData.ChartNo)f on(C.ChartNo=f.ChartNo)"
                     + " join (select ChartNo,MAX(LogValue) as max_val,MIN(LogValue) as min_val  from (select * from ChartData where CONVERT(char(6),SampleTime, 112) ='" + H_Date.Value + "'and ChartNo='" + H_ChartNo.Value + "')aa group by ChartNo )f on(C.ChartNo=f.ChartNo )"
                     + " LEFT JOIN AlarmLog E ON(D.DataNo =E.DataNo)" + " left join OWAPFile on(e.OWAPFileNo=OWAPFile.fileno) "
                     + " LEFT JOIN AlarmLog h ON(h.DataNo ='" + sDataNo + "') "
                     + " left join docDetail dd on(dd.alarmno=E.alarmno)"
                     + " left Join Baseline  g on(a.ChartNo =g.ChartNo and d.SampleTime between g.RefBeginTime and g.RefEndTime ) "
                     + " where a.WeekId ='" + H_Date.Value + "'  and a.site='" + H_Site.Value + "' "
                     + " AND A.ChartNo ='" + H_ChartNo.Value + "' "
                    //+ " AND A.TOOLID ='" + ToolID + "' "
                     //+ " AND a.ReportType = 'I' and a.system='" + H_System.Value + "' order by SampleTime  ";
                     +" AND a.ReportType = 'I'  order by SampleTime  ";
            }
            else
            {
                sqlStr = "select h.lal,a.toolid,d.DataNo,d.LogValue,d.SampleTime,f.max_val,c.UCL,c.UCL as O_UCL,h.UAL,case when g.Average is null then 0 else g.Average end as Average,case  when g.StdDev is null then 0 else g.StdDev end as StdDev,min_val " 
                     + " from DaySum a "
                     + " JOIN Department B ON(a.Department =B.dept_no )"
                     + " join ControlChart C on(a.ChartNo =C.ChartNo )"
                     + " join ChartData D on(C.ChartNo=D.ChartNo)"
                     //+ "join (select ChartNo,MAX(LogValue) as max_val,MIN(LogValue) as min_val  from ChartData group by ChartData.ChartNo)f on(C.ChartNo=f.ChartNo)"
                     + " join (select ChartNo,MAX(LogValue) as max_val,MIN(LogValue) as min_val  from (select * from ChartData where CONVERT(char(6),SampleTime, 112) ='"+H_Date.Value+"'and ChartNo='" + H_ChartNo.Value + "')aa group by ChartNo )f on(C.ChartNo=f.ChartNo )"
                     + " LEFT JOIN AlarmLog E ON(D.DataNo =E.DataNo)"
                     + " LEFT JOIN AlarmLog h ON(h.DataNo ='" + sDataNo + "') "
                     + " left join OWAPFile on(e.OWAPFileNo=OWAPFile.fileno) "
                     + " left join docDetail dd on(dd.alarmno=E.alarmno)"
                     + " left Join Baseline  g on(a.ChartNo =g.ChartNo and d.SampleTime between g.RefBeginTime and g.RefEndTime )"
                     + " where a.DayId ='" + H_Date.Value + "'  and a.site='" + H_Site.Value + "' "
                     + " AND A.ChartNo ='" + H_ChartNo.Value + "' "
                    //+ " AND A.TOOLID ='" + ToolID + "' "
                    //+ " AND a.ReportType = 'I' and a.system='" + H_System.Value + "' order by SampleTime  ";
                     + " AND a.ReportType = 'I'  order by SampleTime  ";
            }
        }

        //try
        //{
        cnn.Open();

        string sMonth, sqltext;
        SqlCommand cmd = new SqlCommand();

        //if (tbDateTo.Text.Trim().Length > 0)
        //{
        //    sqlStr += " and substring(convert(varchar,a.SampleTime, 120 ),1,7)<='" + tbDateTo.Text.Trim() + "' ";
        //}
        //if (tbDateFrom.Text.Length > 0)
        //{
        //    sqlStr += " and substring(convert(varchar,a.SampleTime, 120 ),1,7)>='" + tbDateFrom.Text.Trim() + "' ";
        //}


        //if (ddlToolId.SelectedValue.Length > 0)
        //{
        //    sqlStr += " and a.ToolID ='" + ddlToolId.SelectedValue + "'";
        //}
        cmd = new SqlCommand(sqlStr, cnn);

        Chart1.ChartAreas[0].AxisX.IntervalType = DateTimeIntervalType.Days;
        Chart1.ChartAreas[0].AxisX.LabelStyle.Format = "yy/MM/dd hh:mm";

        SqlDataReader rd;
        rd = cmd.ExecuteReader();
        string Date = "";
        string dUCL = "N/A", dUAL = "N/A";
        int Tagcount = 0;
        
        while (rd.Read())
        {
            Tagcount = Tagcount + 1;
            //if (Tagcount >= 20)
            //{
            //    break;
            //}
            if (double.IsNaN(Chart1.ChartAreas[0].AxisY.Maximum))
            {

                // ALARM_LOG　的 UCL 才是各Rule 的 UCL  ControlChart 的是公版的
                // ALARM_LOG　有 UCL 就用　　沒有才用 ControlChart的 UCL
                if (rd["O_UCL"].ToString() != "")
                {
                    dUCL = rd["O_UCL"].ToString();
                }
                else
                {
                    if (rd["UCL"].ToString() != "")
                    {

                        dUCL = rd["UCL"].ToString();
                    }
                }
                //表示有找到 UCL
                if (dUCL != "N/A")
                {
                    Chart1.ChartAreas[0].AxisY.Maximum = Convert.ToDouble(dUCL);
                    Chart1.Series[2].LegendText = Chart1.Series[2].LegendText + "(" + dUCL + ")";
                    if (Convert.ToDouble(dUCL) < Convert.ToDouble(rd["max_val"]))
                    {
                        Chart1.ChartAreas[0].AxisY.Maximum = Math.Round(Convert.ToDouble(rd["max_val"]) / 10 * 11, 4);
                    }
                    else
                    {
                        Chart1.ChartAreas[0].AxisY.Maximum = Math.Round(Convert.ToDouble(dUCL) / 10 * 11, 4);
                    }
                }
                else
                {
                    Chart1.ChartAreas[0].AxisY.Maximum = Math.Round(Convert.ToDouble(rd["max_val"]) / 10 * 11,4);
                    Chart1.Series[2].Enabled = false;
                }

                if (rd["UAL"].ToString() != "")
                {
                    dUAL = rd["UAL"].ToString();
                    Chart1.Series[1].LegendText = Chart1.Series[1].LegendText + "(" + dUAL + ")";
                }
                else
                {
                    Chart1.Series[1].Enabled = false;
                }
                if (rd["LAL"].ToString() != "")
                {
                    dUAL = rd["LAL"].ToString();
                    Chart1.Series[1].LegendText = "LAL(" + dUAL + ")";
                    Chart1.Series[1].Enabled = true;
                }

            }
            if (rd["DataNo"].ToString() == sDataNo)
            {

                if (Convert.ToDouble(rd["StdDev"]) != 0)
                {
                    Chart1.Legends[0].Title = "Base Line : Mean(" + (Convert.ToDouble(rd["Average"]) == 0 ? "N/A" : rd["Average"]) + ")   sigma(" + (Convert.ToDouble(rd["StdDev"]) == 0 ? "N/A" : rd["StdDev"]) + ")";
                }
                else
                {
                    Chart1.Legends[0].Title = "Base Line : Mean(N/A)   sigma(N/A) , 無Base Line資料!!";
                
                }
                if (rd["StdDev"].ToString() != "0")
                {
                    New_UCL = Convert.ToDouble(rd["Average"]) + (Convert.ToDouble(rd["StdDev"])*10);
                    New_DCL = Convert.ToDouble(rd["Average"]) - (Convert.ToDouble(rd["StdDev"])*10);
                    if (New_DCL < 0) New_DCL = 0;
                    //Chart1.ChartAreas[0].AxisY.Maximum = Math.Round(New_UCL, 4);

                    //Chart1.ChartAreas[0].AxisY.Maximum = Convert.ToDouble(New_UCL);
                    //Chart1.Series[2].LegendText = Chart1.Series[2].LegendText + "(" + New_UCL + ")";

                    if (Convert.ToDouble(rd["max_val"]) > New_UCL)
                    {
                        Chart1.ChartAreas[0].AxisY.Maximum = Math.Round(Convert.ToDouble(rd["max_val"]), 4);
                    }
                    else
                    {
                        Chart1.ChartAreas[0].AxisY.Maximum = Math.Round(New_UCL, 4);

                    }

                    if (Convert.ToDouble(rd["min_val"]) < New_DCL)
                    {
                        Chart1.ChartAreas[0].AxisY.Minimum = Math.Round(Convert.ToDouble(rd["min_val"]), 4);
                    }
                    else
                    {
                        Chart1.ChartAreas[0].AxisY.Minimum = Math.Round(New_DCL, 4);
                    }
                }



            }
            // 0横杠，1十字，2是叉，3是星，4是圆圈，5是方块，6菱形 78     
            // 7三角，8倒三角，9实心点，10实心方块，11实心菱形，12实心三角，13实心倒三角，14泛光的点      
            //m_Chart.GetPlot().GetSeriesCollection().GetItem(1).GetDataPoints().GetItem(-1).GetMarker().SetStyle(1);    

           Chart1.ChartAreas[0].AxisY.Interval = Convert.ToDouble((Chart1.ChartAreas[0].AxisY.Maximum - Chart1.ChartAreas[0].AxisY.Minimum) / 10);


            Chart1.ChartAreas[0].AxisX.LabelStyle.Angle = -90;
            Date = (Convert.ToDateTime(rd["SampleTime"])).ToString("yy/MM/dd hh:mm").Replace("-", "/");

            Chart1.Series[0].Points.AddXY(Date, Convert.ToDouble(rd["LogValue"]));
            string tId = rd["toolid"].ToString();
            Chart1.Series[0].Points[Tagcount - 1].ToolTip = tId.Length > 0 ? (rd["LogValue"].ToString() + "(" + tId + ")") : rd["LogValue"].ToString();
            if (rd["DataNo"].ToString() == sDataNo)
            {
                Chart1.Series[0].Points[Tagcount - 1].MarkerSize = 20;
                Chart1.Series[0].Points[Tagcount - 1].MarkerColor  = System.Drawing.Color.Red;
                
                Chart1.Series[0].Points[Tagcount - 1].MarkerStyle = MarkerStyle.Star10;
               
            }
            if (dUAL != "N/A")
            {
                Chart1.Series[1].Points.AddXY(Date, dUAL);
            }
            if (dUCL != "N/A")
            {
                Chart1.Series[2].Points.AddXY(Date, dUCL);
            }
        }

        //}
        //catch { }
        //finally
        //{
        cnn.Close();
        cnn.Dispose();
        //}
    }
    protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
    {
        Create_Tag_Data();
    }

    protected void btnExportClick(object sender, EventArgs e)
    {
        Response.Clear();
        Response.Buffer = true;
        Response.Charset = "big5";
        Response.AppendHeader("Content-Disposition", "attachment;filename=" + Guid.NewGuid().ToString() + ".xls");
        Response.ContentEncoding = System.Text.Encoding.GetEncoding("big5");
        Response.ContentType = "application/x-excel ";
        this.EnableViewState = false;

        System.IO.StringWriter objStringWriter = new System.IO.StringWriter();
        System.Web.UI.HtmlTextWriter objHtmlTextWriter = new System.Web.UI.HtmlTextWriter(objStringWriter);
        Chart1.RenderControl(objHtmlTextWriter);
        string strWriter = objStringWriter.ToString();
        strWriter = strWriter.Replace("<table style='height: 20px; width: 100%;' border='0' cellpadding='0' cellspacing='0' rules='all'>",
            //<table style='height: 20px; width: 1015px;' border='0' cellpadding='0' cellspacing='0' rules='all'>
            "<table style='height: 20px;  width: 100%;border-color:#000000;border-width:1px;' border='1' cellpadding='0' cellspacing='0' rules='all'>").Replace("</a></td>", "&nbsp;</a></td>");
        Response.Write(strWriter);

        Response.End();
    }
}