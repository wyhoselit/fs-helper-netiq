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

public partial class KPISummary_TagData : System.Web.UI.Page
{
    SqlConnection cnn = new SqlConnection(ConfigurationManager.ConnectionStrings["Radar"].ToString());
    string sChartNO = "", sChartType = "", sDate = "" ,sDate_to = "",sToolID ="";
    protected void Page_Load(object sender, EventArgs e)
    {
        this.Title = "Tag Chart ";

        if (!Page.IsPostBack)
        {
            if (Request.QueryString["ChartNO"] == null || Request.QueryString["ChartType"] == null || Request.QueryString["Date"] == null)
            {
                Response.Write("<script language=JavaScript>alert('無Tag資料，請由首頁進入!!');window.location.href = 'KPISummary.aspx';</script>");

            }
            else
            {
                //ChartNO=10807&ChartType=T&Date=07&tool=GETRT4
                //ChartNO=10602&ChartType=L&Date=2011-07&tool=BEPAH2
                sDate = Request.QueryString["Date"];
                //sDate = "2011-07";
                if (sDate.Length == 6)
                {
                    sDate = sDate.Substring(0, 4) + "-" + sDate.Substring(4);
                }
                sChartNO = Request.QueryString["ChartNO"];
                //sChartNO = "10602";
                sChartType = Request.QueryString["ChartType"];
                //sChartType = "L";
                if (sChartType == "L")
                {
                    sDate_to = Convert.ToDateTime(sDate).AddMonths(-3).ToString("yyyy-MM");
                }
                else
                {
                    sDate_to = Convert.ToDateTime(sDate).AddMonths(-1).ToString("yyyy-MM");

                }
                sToolID = Request.QueryString["tool"];
                //sToolID = "BEPAH2";

                Create_Tag_Data();
            }

        }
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


        cnn.Open();
        try
        {
            string sMonth, sqltext;
            SqlCommand cmd = new SqlCommand();
            //Chart1.Series[0].IsValueShownAsLabel = true;
            //Chart1.Series[1].LegendText = "UCL";


            //if (sChartType == "L")
            //{
            //    sMonth = Convert.ToDateTime(sDate).AddMonths(-3).ToString("yyyy-MM-dd");
            //    sqltext = "select sample_time as LogTime,val,max_val,ucl from chart a "
            //            + " join MonitorData b on (a.chart_no =b.chart_no ) "
            //            + " join ( select chart_no,MAX(val) as max_val from MonitorData a "
            //            + " where chart_no ='" + sChartNO + "' "
            //            + " and sample_time >=  CONVERT(datetime,'" + sMonth + "') "
            //            + " and sample_time <  (CONVERT(datetime,'" + sDate + "')+1)"
            //            + " group by chart_no) c on a.chart_no=c.chart_no "
            //            + " where a.chart_no ='" + sChartNO + "' "
            //            + " and b.sample_time >= (CONVERT(datetime,'" + sMonth + "')) "
            //            + " and b.sample_time < (CONVERT(datetime,'" + sDate + "')+1) order by sample_time";
            //    cmd = new SqlCommand(sqltext, cnn);
            //    //Label1.Text = Label1.Text + "<br>" + sqltext + "<br>";
            //    Chart1.ChartAreas[0].AxisX.IntervalType = DateTimeIntervalType.Days;
            //    Chart1.ChartAreas[0].AxisX.LabelStyle.Format = "MM/dd";
            //}
            //else if (sChartType == "T")
            //{
            //    sMonth = Convert.ToDateTime(sDate).AddMonths(-1).ToString("yyyy-MM-dd");
            //    sqltext = "select LogTime,LogValue as val,max_val,ucl from sitag a "
            //            + " join SIData b on(a.TagNo =b.TagNo ) "
            //            + " join ( select TagNo,MAX(LogValue) as max_val from SIData a "
            //            + " where TagNo ='" + sChartNO + "' "
            //            + " and LogTime >=  CONVERT(datetime,'" + sMonth + "') "
            //            + " and LogTime <  (CONVERT(datetime,'" + sDate + "')+1)"
            //            + " group by TagNo) c on a.TagNo=c.TagNo "
            //            + " where a.TagNo ='" + sChartNO + "' "
            //            + " and b.LogTime  >=  (CONVERT(datetime,'" + sMonth + "')) "
            //            + " and b.LogTime <  (CONVERT(datetime,'" + sDate + "')+1) order by LogTime";
            //    cmd = new SqlCommand(sqltext, cnn);
            //    //Label1.Text = Label1.Text + "<br>" + sqltext + "<br>";
            //    Chart1.ChartAreas[0].AxisX.IntervalType = DateTimeIntervalType.Days;
            //    Chart1.ChartAreas[0].AxisX.LabelStyle.Format = "MM/dd";
            //}
            sqltext = "select * from ChartData a"
                    + " Join ControlChart b on(a.ChartNo =b.ChartNo ) "
                    + " join ( select ChartNo,MAX(LogValue) as max_val from ChartData a "
                    + " where ChartNo ='" + sChartNO + "' "
                    + " and substring(convert(varchar,a.SampleTime, 120 ),1,7)<='" + sDate + "' "
                    + " and substring(convert(varchar,a.SampleTime, 120 ),1,7)>='" + sDate_to + "' "
                    + " group by ChartNo) c on a.ChartNo=c.ChartNo "
                    + " where a.ChartNo ='" + sChartNO + "'"
                    + " and substring(convert(varchar,a.SampleTime, 120 ),1,7)<='" + sDate + "' "
                    + " and substring(convert(varchar,a.SampleTime, 120 ),1,7)>='" + sDate_to + "' "
                    + " and a.ToolID ='" + sToolID + "'";
            cmd = new SqlCommand(sqltext, cnn);
            //Label1.Text = Label1.Text + "<br>" + sqltext + "<br>";
            Chart1.ChartAreas[0].AxisX.IntervalType = DateTimeIntervalType.Days;
            Chart1.ChartAreas[0].AxisX.LabelStyle.Format = "MM/dd";


            SqlDataReader rd;
            rd = cmd.ExecuteReader();
            string Date = "";
            double dUCL = 0, dUWL = 0;
            int Tagcount = 0;
            while (rd.Read())
            {
                //Tagcount = Tagcount + 1;
                //if (Tagcount >= 20)
                //{
                //    break;
                //}
                if (double.IsNaN(Chart1.ChartAreas[0].AxisY.Maximum))
                {
                    if (rd["ucl"].ToString() == "")
                    {

                        Chart1.ChartAreas[0].AxisY.Maximum = Math.Round(Convert.ToDouble(rd["max_val"]) / 10 * 11, 2);
                    }
                    else
                    {
                        if (dUCL == 0)
                        {
                            dUCL = Convert.ToDouble(rd["ucl"]);
                            dUWL = Convert.ToDouble(rd["ucl"]) * 0.8;
                            Chart1.Series[1].LegendText = Chart1.Series[1].LegendText + "(" + dUWL + ")";
                            Chart1.Series[2].LegendText = Chart1.Series[2].LegendText + "(" + dUCL + ")";
                        }
                        if (Convert.ToDouble(rd["ucl"]) < Convert.ToDouble(rd["max_val"]))
                        {

                            Chart1.ChartAreas[0].AxisY.Maximum = Math.Round(Convert.ToDouble(rd["max_val"]) / 10 * 11, 2);
                        }
                        else
                        {
                            Chart1.ChartAreas[0].AxisY.Maximum = Convert.ToDouble(rd["ucl"]);
                        }
                    }
                }
                Chart1.ChartAreas[0].AxisY.Interval = Convert.ToDouble(Chart1.ChartAreas[0].AxisY.Maximum / 10);
                Chart1.ChartAreas[0].AxisX.LabelStyle.Angle = -90;
                Date = (Convert.ToDateTime(rd["SampleTime"])).ToString("yyyy/MM/dd").Substring(5, 5);

                Chart1.Series[0].Points.AddXY(Date, Convert.ToDouble(rd["LogValue"]));

                Chart1.Series[1].Points.AddXY(Date, dUWL);
                Chart1.Series[2].Points.AddXY(Date, dUCL);
            }

        }
        catch { }
        finally
        {
            cnn.Close();
            cnn.Dispose();
        }
    }
}