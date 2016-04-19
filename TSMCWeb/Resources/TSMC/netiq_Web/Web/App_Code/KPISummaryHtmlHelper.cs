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
using tsmc.Radar.KPIService;
using System.Collections.Generic;

/// <summary>
///KPISummaryHtmlHelper 的摘要说明
/// </summary>
public class KPISummaryHtmlHelper
{
    KPIServiceHelper ksh = new KPIServiceHelper();
    public KPISummaryHtmlHelper()
    {
        //
        //TODO: 在此处添加构造函数逻辑
        //
    }

    public HtmlTable getSCADMonthHtmlTable(DataView dept, DataTable system, string year, string month, string site)
    {
        HtmlTable rtnHtmlTable = new HtmlTable();
        HtmlTableRow row = default(HtmlTableRow);
        HtmlTableCell cell = default(HtmlTableCell);
        HtmlTableCellCollection cellCollection = default(HtmlTableCellCollection);
        dept.RowFilter = "ReportType = 'S'";

        rtnHtmlTable.Attributes.Add("style", "height: 20px; width: 100%;");
        rtnHtmlTable.Attributes.Add("class", "grida");
        rtnHtmlTable.CellPadding = 0;
        rtnHtmlTable.CellSpacing = 0;
        rtnHtmlTable.Attributes.Add("rules", "all");

        //第一行
        row = new HtmlTableRow();
        cell = new HtmlTableCell();
        cell.Align = "center";
        cell.Attributes.Add("class", "gridhead");
        cell.InnerText = "Date";
        row.Cells.Add(cell);
        cell = new HtmlTableCell();
        cell.ColSpan = dept.Count + 2;
        cell.Align = "center";
        cell.Attributes.Add("class", "gridhead");
        cell.InnerText = "SCAD Offline Summary KPI";
        row.Cells.Add(cell);
        rtnHtmlTable.Rows.Add(row);


        if (dept.Count > 0)
        {
            HtmlTableCell tempCell = null;
            //第二行
            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.Align = "center";
            cell.InnerText = month + "/" + year;
            row.Cells.Add(cell);
            cell = new HtmlTableCell();
            cell.ColSpan = dept.Count;
            cell.Align = "center";
            cell.InnerText = "Department";
            row.Cells.Add(cell);
            tempCell = cell;
            cell = new HtmlTableCell();
            cell.RowSpan = 2;
            cell.Align = "center";
            cell.InnerText = "Total";
            row.Cells.Add(cell);
            cell = new HtmlTableCell();
            cell.RowSpan = 2;
            cell.Align = "center";
            cell.InnerText = "Fail Rate";
            row.Cells.Add(cell);
            rtnHtmlTable.Rows.Add(row);


            //加上第三行
            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.Align = "center";
            cell.InnerText = "KPI";
            row.Cells.Add(cell);
            //加上SCAD部門
            string temp = "";
            int deptCount = 0;
            for (int i = 0; i < dept.Count; i++)
            {
                if (temp != dept[i]["DeptCode"].ToString())
                {
                    temp = dept[i]["DeptCode"].ToString();
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerHtml = "<font color=blue>" + dept[i]["DeptCode"] + "</font>";
                    row.Cells.Add(cell);
                    deptCount++;
                }

            }
            tempCell.ColSpan = deptCount;
            rtnHtmlTable.Rows.Add(row);
            DataTable dtSCAD = ksh.getSCADRow();
            //開始塞專案tag記錄
            if (system.Rows.Count != 0)
            {
                //拆出專案數目
                for (int i = 0; i < system.Rows.Count; i++)
                {
                    string sSystem = system.Rows[i]["system"].ToString();

                    DataView dv_Data = ksh.getSCADMonthData(year, month, site, sSystem).DefaultView;

                    double All_Alert = 0,
                        All_Item = 0,
                        All_OOC = 0;
                    All_Item = dv_Data.Count;
                    dv_Data.RowFilter = " alertcount > 0";
                    All_Alert = dv_Data.Count;
                    dv_Data.RowFilter = " ooccount > 0";
                    All_OOC = dv_Data.Count;

                    string Temp_Dept = "";
                    if (All_Item > 0)
                    {
                        row = new HtmlTableRow();
                        cell = new HtmlTableCell();
                        cell.Align = "center";
                        cell.InnerText = sSystem;
                        row.Cells.Add(cell);
                        //填入當天資料
                        for (int k1 = 0; k1 < dept.Count; k1++)
                        {
                            if (Temp_Dept != dept[k1]["DeptCode"].ToString())
                            {
                                Temp_Dept = dept[k1]["DeptCode"].ToString();

                                string alert = "0", item = "0", ooc = "0";
                                dv_Data.RowFilter = " department = '" + dept[k1]["dept_no"].ToString() + "'";
                                item = dv_Data.Count.ToString();
                                dv_Data.RowFilter = " department = '" + dept[k1]["dept_no"].ToString() + "' and alertcount >  0";
                                alert = dv_Data.Count.ToString();
                                dv_Data.RowFilter = " department = '" + dept[k1]["dept_no"].ToString() + "' and ooccount > 0";
                                ooc = dv_Data.Count.ToString();
                                cell = new HtmlTableCell();
                                cell.Align = "center";
                                if (Convert.ToDouble(ooc) > 0)
                                {
                                    cell.BgColor = "red";
                                    cell.Attributes.Add("style", "color:White");
                                }
                                else if (Convert.ToDouble(alert) > 0)
                                {
                                    cell.BgColor = "yellow";
                                }
                                if (alert == "0")
                                {
                                    cell.InnerText = alert + "/";
                                }
                                else
                                {
                                    cell.InnerHtml = "<a href='Micro_Summary_Data_Details.aspx?ReportType=S&fromsys=&Dept=" + dept[k1]["dept_no"].ToString().Trim() + "&Date=" + year + month + "&Type=Dept;Alert&Rule=;" + sSystem.Trim() + "&Site=" + site.Trim() + "'>" + alert + "</a>" + "/";

                                }
                                //如果有item 就要有超連結去看細項資料
                                //因為是從部門的item過去 所以 Type=Dept;All  表示要看部門的全部資料  
                                if (item == "0")
                                {
                                    cell.InnerText += item;
                                }
                                else
                                {
                                    cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=S&fromsys=&Dept=" + dept[k1]["dept_no"].ToString().Trim() + "&Date=" + year + month + "&Type=Dept;All&Rule=;" + sSystem.Trim() + "&Site=" + site.Trim() + "'>" + item + "</a>";

                                }
                                row.Cells.Add(cell);
                                DataRow rowSCAD = dtSCAD.NewRow();
                                rowSCAD["deptcode"] = Temp_Dept;
                                rowSCAD["alert"] = alert;
                                rowSCAD["item"] = item;
                                dtSCAD.Rows.Add(rowSCAD);
                            }
                        }

                        #region 計算所有部門的資料
                        List<string> lstTotal = new List<string>();
                        cell = new HtmlTableCell();
                        if (All_OOC > 0)
                        {
                            cell.BgColor = "red";

                        }
                        else if (All_Alert > 0)
                        {
                            cell.BgColor = "yellow";

                        }

                        //如果有alert 就要有超連結去看細項資料 
                        //因為是從total的alert過去 所以 Type=Total;Alert  表示要看total的資料 alert的  
                        cell.Align = "center";
                        if (All_Alert == 0)
                        {
                            cell.InnerText = All_Alert + "/";
                        }
                        else
                        {
                            cell.InnerHtml = "<a href='Micro_Summary_Data_Details.aspx?ReportType=S&fromsys=&Date=" + year + month + "&Type=Total;Alert&Rule=;" + sSystem + "&Site=" + site + "'>" + All_Alert + "</a>" + "/";
                        }
                        //如果有item 就要有超連結去看細項資料
                        //因為是從total的item過去 所以 Type=Total;All  表示要看total的全部資料  
                        if (All_Item == 0)
                        {
                            cell.InnerText += All_Item;
                        }
                        else
                        {
                            cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=S&fromsys=&Date=" + year + month + "&Type=Total;All&Rule=;" + sSystem + "&Site=" + site + "'>" + All_Item + "</a>";
                        }
                        row.Cells.Add(cell);
                        lstTotal.Add(All_Alert + "," + All_Item);
                        #endregion

                        #region 計算FailRate

                        double FailRate = 0;
                        if (All_Item > 0)
                        {
                            FailRate = Convert.ToDouble(All_Alert) / Convert.ToDouble(All_Item);
                        }
                        FailRate = Math.Round(FailRate * 100, 2);
                        cell = new HtmlTableCell();
                        cell.Align = "center";
                        cell.InnerText = FailRate + "%";
                        row.Cells.Add(cell);
                    }
                    rtnHtmlTable.Rows.Add(row);

                        #endregion

                }
                //合計
                if (dtSCAD.Rows.Count > 0)
                {
                    int tds = deptCount + 2;
                    string tempCode = string.Empty;
                    row = new HtmlTableRow();
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerText = "合計";
                    row.Cells.Add(cell);
                    tempCode = "";
                    for (int index = 0; index < dept.Count; index++)
                    {
                        if (tempCode != dept[index]["DeptCode"].ToString())
                        {
                            tempCode = dept[index]["DeptCode"].ToString();
                            cell = new HtmlTableCell();
                            cell.Align = "center";
                            string alertStr = dtSCAD.Compute("sum(alert)", "deptcode ='" + tempCode + "'").ToString();
                            string itemStr = dtSCAD.Compute("sum(item)", "deptcode ='" + tempCode + "'").ToString();
                            if (alertStr != "0")
                            {
                                cell.InnerHtml = "<a href='Micro_Summary_Data_Details.aspx?ReportType=S&fromsys=&Dept=" + dept[index]["dept_no"].ToString() + "&Date=" + year + month + "&Type=Dept;Alert&Rule=;&isAll=0&Site=" + site.Trim() + "'>" + alertStr + "</a>" + "/";
                            }
                            else
                            {
                                cell.InnerHtml = alertStr + "/";
                            }
                            if (itemStr != "0")
                            {
                                cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=S&fromsys=&Dept=" + dept[index]["dept_no"].ToString() + "&Date=" + year + month + "&Type=Dept;All&Rule=;&isAll=0&Site=" + site.Trim() + "'>" + itemStr + "</a>";
                            }
                            else
                            {
                                cell.InnerHtml += itemStr;
                            }
                            row.Cells.Add(cell);
                        }

                    }
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    //cell.InnerText = dtSCAD.Compute("sum(alert) + '/' + sum(item)", "").ToString();

                    double totalItem = double.Parse(dtSCAD.Compute("sum(item)", "").ToString());
                    double totalAlert = double.Parse(dtSCAD.Compute("sum(alert)", "").ToString());

                    if (totalAlert != 0)
                    {
                        cell.InnerHtml = "<a href='Micro_Summary_Data_Details.aspx?ReportType=S&fromsys=&Date=" + year + month + "&Type=Dept;Alert&Rule=;&isAll=1&Site=" + site.Trim() + "'>" + totalAlert + "</a>" + "/";
                    }
                    else
                    {
                        cell.InnerHtml = totalAlert + "/";
                    }
                    if (totalItem != 0)
                    {
                        cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=S&fromsys=&Date=" + year + month + "&Type=Dept;All&Rule=;&isAll=1&Site=" + site.Trim() + "'>" + totalItem + "</a>";
                    }
                    else
                    {
                        cell.InnerHtml += totalItem;
                    }
                    row.Cells.Add(cell);


                    double failRate = 0;
                    if (totalItem > 0)
                    {
                        failRate = Convert.ToDouble(totalAlert) / Convert.ToDouble(totalItem);
                    }
                    failRate = Math.Round(failRate * 100, 2);
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerText = failRate + "%";
                    row.Cells.Add(cell);

                }
                rtnHtmlTable.Rows.Add(row);
                row = new HtmlTableRow();
                cell = new HtmlTableCell();
                cell.Align = "center";
                cell.InnerText = "Remark";
                row.Cells.Add(cell);
                cell = new HtmlTableCell();
                cell.ColSpan = deptCount + 2;
                cell.InnerHtml = "1. 顏色說明: 紅色區塊表示OOC狀況, 黃色區塊表示Alert狀況<br>2. 分母數字: 當月各部門各系統Offline Chart總數量<br>3. 分子數字: 當月有發生 Alert/OOC 的 Chart 數量";
                row.Cells.Add(cell);
                rtnHtmlTable.Rows.Add(row);

            }
            else
            {
                row = new HtmlTableRow();
                cell = new HtmlTableCell();
                cell.ColSpan = deptCount + 2;
                cell.Align = "center";
                cell.InnerText = "沒有資料";
                row.Cells.Add(cell);
                rtnHtmlTable.Rows.Add(row);
            }
        }
        else
        {
            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.ColSpan = 5;
            cell.Align = "center";
            cell.InnerText = "沒有資料";
            row.Cells.Add(cell);
            rtnHtmlTable.Rows.Add(row);
        }

        return rtnHtmlTable;
    }

    public HtmlTable getSCADDayHtmlTable(string date, string date_old, string site)
    {
        HtmlTable rtnHt = new HtmlTable();
        HtmlTableRow row = default(HtmlTableRow);
        HtmlTableCell cell = default(HtmlTableCell);
        HtmlTableCellCollection cellCollection = default(HtmlTableCellCollection);
        #region SCAD Daily

        DataTable dept = ksh.getSCADDayDepartment(date, site);

        DataTable system = ksh.getSCADDaySystem(date, site);
        rtnHt.Height = "20px";
        rtnHt.Attributes.Add("style", "height: 20px; width: 100%;");
        rtnHt.Attributes.Add("class", "grida");
        rtnHt.CellSpacing = 0;
        rtnHt.CellPadding = 0;
        rtnHt.Attributes.Add("rules", "all");

        //第一行
        row = new HtmlTableRow();
        cell = new HtmlTableCell();
        cell.Align = "center";
        cell.Attributes.Add("class", "gridhead");
        cell.InnerText = "Date";
        row.Cells.Add(cell);
        cell = new HtmlTableCell();
        cell.ColSpan = dept.Rows.Count + 4;
        cell.Align = "center";
        cell.Attributes.Add("class", "gridhead");
        cell.InnerText = site + " SCAD Readar system daily Summary";
        row.Cells.Add(cell);
        rtnHt.Rows.Add(row);
        //第二行
        row = new HtmlTableRow();
        cell = new HtmlTableCell();
        cell.Align = "center";
        cell.InnerText = date;
        row.Cells.Add(cell);

        cell = new HtmlTableCell();
        cell.ColSpan = dept.Rows.Count;
        cell.Align = "center";
        cell.InnerText = "Department";
        row.Cells.Add(cell);

        cell = new HtmlTableCell();
        cell.Align = "center";
        cell.InnerText = date.Substring(5);
        cell.ColSpan = 2;
        row.Cells.Add(cell);

        cell = new HtmlTableCell();
        cell.Align = "center";
        cell.InnerText = date_old.Substring(5);
        row.Cells.Add(cell);
        cell.ColSpan = 2;
        rtnHt.Rows.Add(row);

        //加上第三行
        row = new HtmlTableRow();
        cell = new HtmlTableCell();
        cell.Align = "center";
        cell.InnerText = "KPI";
        row.Cells.Add(cell);

        string deptTemp = "";
        int deptCount = 0;
        //加上所有部門
        foreach (DataRow each in dept.Rows)
        {
            if (deptTemp != each["Department"].ToString())
            {
                deptTemp = each["Department"].ToString();
                cell = new HtmlTableCell();
                cell.Align = "center";
                cell.InnerText = each["Department"].ToString();
                row.Cells.Add(cell);
                deptCount++;
            }
        }

        cell = new HtmlTableCell();
        cell.InnerText = "total";
        cell.Align = "center";
        row.Cells.Add(cell);

        cell = new HtmlTableCell();
        cell.InnerText = "Fail Rate";
        cell.Align = "center";
        row.Cells.Add(cell);

        cell = new HtmlTableCell();
        cell.InnerText = "total";
        cell.Align = "center";
        row.Cells.Add(cell);

        cell = new HtmlTableCell();
        cell.InnerText = "Fail Rate";
        cell.Align = "center";
        row.Cells.Add(cell);

        rtnHt.Rows.Add(row);

        DataTable dtDaySCAD = ksh.getSCADRow();
        DataTable dtDayOldSCAD = ksh.getSCADRow();
        //開始塞專案tag記錄
        if (system.Rows.Count != 0)
        {
            //拆出專案數目
            for (int i = 0; i < system.Rows.Count; i++)
            {
                string sRule = system.Rows[i]["system"].ToString(); ;


                //專案名稱
                row = new HtmlTableRow();
                cell = new HtmlTableCell();
                cell.Align = "center";
                cell.InnerText = sRule;
                row.Cells.Add(cell);



                double All_Alert = 0, All_Item = 0, All_OOC = 0;
                string Color = "", sOld_data = "";
                string[] sOld_data_D;
                DataView dv_Data = ksh.getSCADDayData(sRule, date, site).DefaultView;

                All_Item = dv_Data.Count;
                dv_Data.RowFilter = " alert > 0";
                All_Alert = dv_Data.Count;
                dv_Data.RowFilter = " ooc > 0";
                All_OOC = dv_Data.Count;
                deptTemp = "";
                //根據部門找出專案裡面符合的項目
                for (int k = 0; k < dept.Rows.Count; k++)
                {
                    if (deptTemp != dept.Rows[k]["dept_no"].ToString())
                    {
                        deptTemp = dept.Rows[k]["dept_no"].ToString();
                        Color = "";
                        string alert = "0", item = "0", ooc = "0";
                        //填入當天資料



                        dv_Data.RowFilter = " SECTCODE = '" + (dept.Rows.Count == 0 ? "" : dept.Rows[k]["dept_no"].ToString()) + "'";
                        item = dv_Data.Count.ToString();

                        dv_Data.RowFilter = " SECTCODE = '" + (dept.Rows.Count == 0 ? "" : dept.Rows[k]["dept_no"].ToString()) + "' and alert >  0";
                        alert = dv_Data.Count.ToString();

                        dv_Data.RowFilter = " SECTCODE = '" + (dept.Rows.Count == 0 ? "" : dept.Rows[k]["dept_no"].ToString()) + "' and ooc > 0";
                        ooc = dv_Data.Count.ToString();

                        cell = new HtmlTableCell();
                        if (Convert.ToDouble(ooc) > 0)
                        {
                            cell.BgColor = "red";
                        }
                        else if (Convert.ToDouble(alert) > 0)
                        {
                            cell.BgColor = "yellow";
                        }
                        cell.Align = "center";
                        #region 計算每個部門的資料
                        //如果有alert 就要有超連結去看細項資料 
                        //因為是從部門的alert過去 所以 Type=Dept;Alert  表示要看部門的資料 alert的  
                        if (alert == "0")
                        {
                            cell.InnerText = alert + "/";
                        }
                        else
                        {
                            cell.InnerHtml = "<a href='Micro_Summary_Data_Details.aspx?ReportType=S&pType=0&fromsys=&Dept=" + (dept.Rows.Count == 0 ? "" : deptTemp) + "&system=" + sRule + "&Date=" + date.Replace("-", "").Replace("/", "") + "&Type=Dept;Alert&Rule=;" + sRule + "&Site=" + site + "'>" + alert + "</a>" + "/";
                        }
                        //如果有item 就要有超連結去看細項資料
                        //因為是從部門的item過去 所以 Type=Dept;All  表示要看部門的全部資料  
                        if (item == "0")
                        {
                            cell.InnerText += item;
                        }
                        else
                        {
                            cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=S&pType=0&fromsys=&Dept=" + deptTemp + "&system=" + sRule + "&Date=" + date.Replace("-", "").Replace("/", "") + "&Type=Dept;All&Rule=;" + sRule + "&Site=" + site + "'>" + item + "</a>";
                        }
                        row.Cells.Add(cell);
                        DataRow rowSCAD = dtDaySCAD.NewRow();
                        rowSCAD["deptcode"] = deptTemp;
                        rowSCAD["alert"] = alert;
                        rowSCAD["item"] = item;
                        dtDaySCAD.Rows.Add(rowSCAD);
                    }
                        #endregion
                }

                Color = "";
                #region 計算所有部門的資料
                cell = new HtmlTableCell();
                if (All_OOC > 0)
                {
                    cell.BgColor = "red";
                }
                else if (All_Alert > 0)
                {
                    cell.BgColor = "yellow";
                }
                cell.Align = "center";
                //如果有alert 就要有超連結去看細項資料 
                //因為是從total的alert過去 所以 Type=Total;Alert  表示要看total的資料 alert的  
                if (All_Alert == 0)
                {
                    cell.InnerText = All_Alert + "/";
                }
                else
                {
                    cell.InnerHtml = "<a href='Micro_Summary_Data_Details.aspx?ReportType=S&pType=0&fromsys=&Date=" + date.Replace("-", "").Replace("/", "") + "&Type=Total;Alert&Rule=;" + sRule + "&Site=" + site + "'>" + All_Alert + "</a>" + "/";
                }
                //如果有item 就要有超連結去看細項資料
                //因為是從total的item過去 所以 Type=Total;All  表示要看total的全部資料  
                if (All_Item == 0)
                {
                    cell.InnerText += All_Item;
                }
                else
                {
                    cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=S&fromsys=&pType=0&Date=" + date.Replace("-", "").Replace("/", "") + "&Type=Total;All&Rule=;" + sRule + "&Site=" + site + "'>" + All_Item + "</a>";
                }
                row.Cells.Add(cell);

                cell = new HtmlTableCell();
                cell.Align = "center";
                if (All_Item > 0)
                {
                    cell.InnerText = Math.Round(double.Parse(All_Alert.ToString()) / double.Parse(All_Item.ToString()) * 100, 2) + "%";
                }
                else
                {
                    cell.InnerText = "0%";
                }
                row.Cells.Add(cell);
                #endregion

                Color = "";
                #region 計算所有部門昨天的資料
                //填入昨天資料
                sOld_data = Get_Old_KPI_data(sRule, date_old, site);
                sOld_data_D = sOld_data.Split(';');
                cell = new HtmlTableCell();
                cell.Align = "center";
                if (Convert.ToDouble(sOld_data_D[2]) > 0)
                {
                    cell.BgColor = "red";
                }
                else if (Convert.ToDouble(sOld_data_D[1]) > 0)
                {
                    cell.BgColor = "yellow";
                }

                //如果有alert 就要有超連結去看細項資料 
                //因為是從total的alert過去 所以 Type=Total;Alert  表示要看total的資料 alert的  
                if (sOld_data_D[1] == "0")
                {
                    cell.InnerText = sOld_data_D[1] + "/";
                }
                else
                {
                    cell.InnerHtml = "<a href='Micro_Summary_Data_Details.aspx?ReportType=S&fromsys=&pType=0&fromsys=&Date=" + date_old.Replace("-", "").Replace("/", "") + "&Type=Total;Alert&Rule=;" + sRule + "&Site=" + site + "'>" + sOld_data_D[1] + "</a>" + "/";
                }
                //如果有item 就要有超連結去看細項資料
                //因為是從total的item過去 所以 Type=Total;All  表示要看total的全部資料  
                if (sOld_data_D[0] == "0")
                {
                    cell.InnerText += sOld_data_D[0];

                }
                else
                {
                    cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=S&fromsys=&Date=" + date_old.Replace("-", "").Replace("/", "") + "&Type=Total;All&Rule=;" + sRule + "&Site=" + site + "'>" + sOld_data_D[0] + "</a>";
                }
                row.Cells.Add(cell);
                #endregion
                rtnHt.Rows.Add(row);
                DataRow rowOldSCAD = dtDayOldSCAD.NewRow();
                rowOldSCAD["deptcode"] = sRule;
                rowOldSCAD["alert"] = sOld_data_D[1];
                rowOldSCAD["item"] = sOld_data_D[0];
                dtDayOldSCAD.Rows.Add(rowOldSCAD);

                cell = new HtmlTableCell();
                cell.Align = "center";
                if (sOld_data_D[0] != "0")
                {
                    cell.InnerText = Math.Round(double.Parse(sOld_data_D[1]) / double.Parse(sOld_data_D[0]) * 100, 2) + "%";
                }
                else
                {
                    cell.InnerText = "0%";
                }
                row.Cells.Add(cell);
                rtnHt.Rows.Add(row);
            }

            //合計
            if (dtDaySCAD.Rows.Count > 0)
            {
                int tds = deptCount + 2;
                string tempCode = string.Empty;
                row = new HtmlTableRow();
                cell = new HtmlTableCell();
                cell.Align = "center";
                cell.InnerText = "合計";
                row.Cells.Add(cell);
                tempCode = "";
                for (int index = 0; index < dept.Rows.Count; index++)
                {
                    if (tempCode != dept.Rows[index]["dept_no"].ToString())
                    {
                        tempCode = dept.Rows[index]["dept_no"].ToString();
                        cell = new HtmlTableCell();
                        cell.Align = "center";
                        string alertStr = dtDaySCAD.Compute("sum(alert)", "deptcode ='" + tempCode + "'").ToString();
                        string itemStr = dtDaySCAD.Compute("sum(item)", "deptcode ='" + tempCode + "'").ToString();
                        if (alertStr != "0")
                        {
                            cell.InnerHtml = "<a href='Micro_Summary_Data_Details.aspx?ReportType=S&pType=0&&fromsys=&Dept=" + tempCode + "&Date=" + date.Replace("-", "").Replace("/", "") + "&Type=Dept;Alert&Rule=;&isAll=0&Site=" + site.Trim() + "'>" + alertStr + "</a>" + "/";
                        }
                        else
                        {
                            cell.InnerHtml = alertStr + "/";
                        }
                        if (itemStr != "0")
                        {
                            cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=S&pType=0&&fromsys=&Dept=" + tempCode + "&Date=" + date.Replace("-", "").Replace("/", "") + "&Type=Dept;All&Rule=;&isAll=0&Site=" + site.Trim() + "'>" + itemStr + "</a>";
                        }
                        else
                        {
                            cell.InnerHtml += itemStr;
                        }
                        row.Cells.Add(cell);
                    }

                }
                cell = new HtmlTableCell();
                cell.Align = "center";
                //cell.InnerText = dtWeeklyIMQR.Compute("sum(alert) + '/' + sum(item)", "").ToString();

                double totalItem = double.Parse(dtDaySCAD.Compute("sum(item)", "").ToString());
                double totalAlert = double.Parse(dtDaySCAD.Compute("sum(alert)", "").ToString());
                if (totalAlert != 0)
                {
                    cell.InnerHtml = "<a href='Micro_Summary_Data_Details.aspx?ReportType=S&pType=0&fromsys=&Date=" + date.Replace("-", "").Replace("/", "") + "&Type=Dept;Alert&Rule=;&isAll=1&Site=" + site.Trim() + "'>" + totalAlert + "</a>" + "/";
                }
                else
                {
                    cell.InnerHtml = totalAlert + "/";
                }
                if (totalItem != 0)
                {
                    cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=S&pType=0&fromsys=&Date=" + date.Replace("-", "").Replace("/", "") + "&Type=Dept;All&Rule=;&isAll=1&Site=" + site.Trim() + "'>" + totalItem + "</a>";
                }
                else
                {
                    cell.InnerHtml += totalItem;
                }
                row.Cells.Add(cell);

                double failRate = 0;
                if (totalItem > 0)
                {
                    failRate = Convert.ToDouble(totalAlert) / Convert.ToDouble(totalItem);
                }
                failRate = Math.Round(failRate * 100, 2);
                cell = new HtmlTableCell();
                cell.Align = "center";
                cell.InnerText = failRate + "%";
                row.Cells.Add(cell);


                if (dtDayOldSCAD.Rows.Count > 0)
                {
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    //cell.InnerText = dtWeeklyIMQR.Compute("sum(alert) + '/' + sum(item)", "").ToString();

                    double totalItem_old = double.Parse(dtDayOldSCAD.Compute("sum(item)", "").ToString());
                    double totalAlert_old = double.Parse(dtDayOldSCAD.Compute("sum(alert)", "").ToString());
                    if (totalAlert != 0)
                    {
                        cell.InnerHtml = "<a href='Micro_Summary_Data_Details.aspx?ReportType=S&pType=0&fromsys=&Date=" + date_old.Replace("-", "").Replace("/", "") + "&Type=Dept;Alert&Rule=;&isAll=1&Site=" + site.Trim() + "'>" + totalAlert_old + "</a>" + "/";
                    }
                    else
                    {
                        cell.InnerHtml = totalAlert_old + "/";
                    }
                    if (totalItem != 0)
                    {
                        cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=S&pType=0&fromsys=&Date=" + date_old.Replace("-", "").Replace("/", "") + "&Type=Dept;All&Rule=;&isAll=1&Site=" + site.Trim() + "'>" + totalItem_old + "</a>";
                    }
                    else
                    {
                        cell.InnerHtml += totalItem_old;
                    }
                    row.Cells.Add(cell);

                    double failRate_old = 0;
                    if (totalItem > 0)
                    {
                        failRate_old = Convert.ToDouble(totalAlert_old) / Convert.ToDouble(totalItem_old);
                    }
                    failRate = Math.Round(failRate * 100, 2);
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerText = failRate_old + "%";
                    row.Cells.Add(cell);
                }
                else
                {
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerText = "0/0";
                    row.Cells.Add(cell);

                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerText = "0%";
                    row.Cells.Add(cell);
                }

                rtnHt.Rows.Add(row);
            }
            else
            {
                row = new HtmlTableRow();
                cell = new HtmlTableCell();
                cell.ColSpan = dept.Rows.Count + 5;
                cell.Align = "center";
                cell.InnerText = "沒有資料";
                row.Cells.Add(cell);
                rtnHt.Rows.Add(row);
            }


            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.Align = "center";
            cell.InnerText = "Remark";
            row.Cells.Add(cell);

            cell = new HtmlTableCell();
            cell.ColSpan = dept.Rows.Count + 2;
            cell.InnerHtml = "1. 顏色說明: 紅色區塊表示OOC狀況, 黃色區塊表示Alert狀況<br>2. 分母數字: 當日有量測資料的機台x測項總數量<br>3. 分子數字: 當日量測有發生Alert/OOC的機台x測項數量";
            row.Cells.Add(cell);
            rtnHt.Rows.Add(row);

        }
        else
        {
            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.ColSpan = dept.Rows.Count + 5;
            cell.Align = "center";
            cell.InnerText = "沒有資料";
            row.Cells.Add(cell);
            rtnHt.Rows.Add(row);
        }
        #endregion

        return rtnHt;
    }

    public HtmlTable getSCADWeeklyHtmlTable(DataView dept, string weekNo, string year, string site)
    {
        HtmlTable rtnHt = new HtmlTable();
        HtmlTableRow row = default(HtmlTableRow);
        HtmlTableCell cell = default(HtmlTableCell);
        HtmlTableCellCollection cellCollection = default(HtmlTableCellCollection);

        #region SCAD Weekly_Report

        string sRule = "";

        string weekid = year + weekNo.Substring(2);
        DataTable system = ksh.getSCADWeeklySystem(weekid, site);


        rtnHt.Height = "20px";
        rtnHt.Attributes.Add("style", "height: 20px; width: 100%;");
        rtnHt.Attributes.Add("class", "grida");
        rtnHt.CellSpacing = 0;
        rtnHt.CellPadding = 0;
        rtnHt.Attributes.Add("rules", "all");

        //第一行
        row = new HtmlTableRow();
        cell = new HtmlTableCell();
        cell.Align = "center";
        cell.ColSpan = dept.Count + 2;
        cell.Attributes.Add("class", "gridhead");
        cell.InnerText = site + " SCAD Radar System Weekly Summary";
        row.Cells.Add(cell);
        rtnHt.Rows.Add(row);
        if (dept.Count > 0)
        {
            HtmlTableCell tempCell = null;
            //第二行
            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.Align = "center";
            cell.InnerText = "Date";
            row.Cells.Add(cell);

            cell = new HtmlTableCell();
            cell.ColSpan = dept.Count;
            cell.Align = "center";
            cell.InnerText = "Department";
            row.Cells.Add(cell);
            tempCell = cell;

            cell = new HtmlTableCell();
            cell.RowSpan = 2;
            cell.Align = "center";
            cell.InnerText = "Total";
            row.Cells.Add(cell);

            cell = new HtmlTableCell();
            cell.RowSpan = 2;
            cell.Align = "center";
            cell.InnerText = "Fail Rate";
            row.Cells.Add(cell);
            rtnHt.Rows.Add(row);

            //加上第三行
            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.Align = "center";
            cell.InnerText = weekNo;
            row.Cells.Add(cell);

            string temp = "";
            int deptCount = 0;
            for (int i = 0; i < dept.Count; i++)
            {
                if (temp != dept[i]["DeptCode"].ToString())
                {
                    temp = dept[i]["DeptCode"].ToString();
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerHtml = "<font color=blue>" + dept[i]["DeptCode"] + "</font>";
                    row.Cells.Add(cell);
                    deptCount++;
                }

            }
            tempCell.ColSpan = deptCount;
            rtnHt.Rows.Add(row);

            DataTable dtWeeklySCAD = ksh.getSCADRow();

            //開始塞專案tag記錄
            if (system.Rows.Count != 0)
            {
                //拆出專案數目
                for (int i = 0; i < system.Rows.Count; i++)
                {
                    sRule = system.Rows[i]["system"].ToString();

                    //專案名稱
                    row = new HtmlTableRow();
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerText = sRule;
                    row.Cells.Add(cell);


                    DataView dv_Data = ksh.getSCADWeeklyData(weekid, sRule, site).DefaultView;

                    double All_Alert = 0,
                        All_Item = 0,
                        All_OOC = 0;
                    All_Item = dv_Data.Count;
                    dv_Data.RowFilter = " alert > 0";
                    All_Alert = dv_Data.Count;
                    dv_Data.RowFilter = " ooc > 0";
                    All_OOC = dv_Data.Count;

                    string deptTemp = "";
                    //根據部門找出專案裡面符合的項目
                    for (int k = 0; k < dept.Count; k++)
                    {
                        if (deptTemp != dept[k]["dept_no"].ToString())
                        {
                            deptTemp = dept[k]["dept_no"].ToString();
                            string alert = "0", item = "0", ooc = "0";


                            dv_Data.RowFilter = " Department='" + deptTemp + "' ";
                            item = dv_Data.Count.ToString();

                            dv_Data.RowFilter = " Department='" + deptTemp + "' and alert >  0";
                            alert = dv_Data.Count.ToString();

                            dv_Data.RowFilter = " Department='" + deptTemp + "' and ooc > 0";
                            ooc = dv_Data.Count.ToString();

                            cell = new HtmlTableCell();
                            cell.Align = "center";

                            if (Convert.ToDouble(ooc) > 0)
                            {
                                cell.BgColor = "red";
                            }
                            else if (Convert.ToDouble(alert) > 0)
                            {
                                cell.BgColor = "yellow";
                            }


                            if (alert == "0")
                            {

                                cell.InnerText = alert + "/";
                            }
                            else
                            {
                                cell.InnerHtml = "<a href='Micro_Summary_Data_Details.aspx?ReportType=S&pType=1&fromsys=&Dept=" + sRule + "&Date=" + year + weekNo.Substring(2) + "&Type=Dept;Alert&Rule=;" + sRule + "&Site=" + site + "'>" + alert + "</a>" + "/";
                            }
                            //如果有item 就要有超連結去看細項資料
                            //因為是從部門的item過去 所以 Type=Dept;All  表示要看部門的全部資料  
                            if (item == "0")
                            {
                                cell.InnerText += item;
                            }
                            else
                            {
                                cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=S&pType=1&fromsys=&Date=" + year + weekNo.Substring(2) + "&Type=Total;All&Rule=;&Dept=" + sRule + "&Site=" + site + "'>" + item + "</a>";
                            }
                            row.Cells.Add(cell);
                            DataRow rowSCAD = dtWeeklySCAD.NewRow();
                            rowSCAD["deptcode"] = deptTemp;
                            rowSCAD["alert"] = alert;
                            rowSCAD["item"] = item;
                            dtWeeklySCAD.Rows.Add(rowSCAD);
                        }
                    }

                    #region 計算所有部門的資料
                    List<string> lstTotal = new List<string>();
                    cell = new HtmlTableCell();
                    if (All_OOC > 0)
                    {
                        cell.BgColor = "red";

                    }
                    else if (All_Alert > 0)
                    {
                        cell.BgColor = "yellow";

                    }

                    //如果有alert 就要有超連結去看細項資料 
                    //因為是從total的alert過去 所以 Type=Total;Alert  表示要看total的資料 alert的  
                    cell.Align = "center";
                    if (All_Alert == 0)
                    {
                        cell.InnerText = All_Alert + "/";
                    }
                    else
                    {
                        cell.InnerHtml = "<a href='Micro_Summary_Data_Details.aspx?ReportType=S&pType=1&fromsys=&Date=" + year + weekNo.Substring(2) + "&Type=Total;Alert&Rule=;" + sRule + "&Site=" + site + "'>" + All_Alert + "</a>" + "/";
                    }
                    //如果有item 就要有超連結去看細項資料
                    //因為是從total的item過去 所以 Type=Total;All  表示要看total的全部資料  
                    if (All_Item == 0)
                    {
                        cell.InnerText += All_Item;
                    }
                    else
                    {
                        cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=S&pType=1&fromsys=&Date=" + year + weekNo.Substring(2) + "&Type=Total;All&Rule=;" + sRule + "&Site=" + site + "'>" + All_Item + "</a>";
                    }
                    row.Cells.Add(cell);
                    lstTotal.Add(All_Alert + "," + All_Item);
                    #endregion

                    #region 計算FailRate

                    double FailRate = 0;
                    if (All_Item > 0)
                    {
                        FailRate = Convert.ToDouble(All_Alert) / Convert.ToDouble(All_Item);
                    }
                    FailRate = Math.Round(FailRate * 100, 2);
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerText = FailRate + "%";
                    row.Cells.Add(cell);
                    rtnHt.Rows.Add(row);
                }

                    #endregion


            }
            //合計
            if (dtWeeklySCAD.Rows.Count > 0)
            {
                int tds = deptCount + 2;
                string tempCode = string.Empty;
                row = new HtmlTableRow();
                cell = new HtmlTableCell();
                cell.Align = "center";
                cell.InnerText = "合計";
                row.Cells.Add(cell);
                tempCode = "";
                for (int index = 0; index < dept.Count; index++)
                {
                    if (tempCode != dept[index]["dept_no"].ToString())
                    {
                        tempCode = dept[index]["dept_no"].ToString();
                        cell = new HtmlTableCell();
                        cell.Align = "center";
                        //cell.InnerText = dtWeeklySCAD.Compute("sum(alert) + '/' + sum(item)", "deptcode ='" + tempCode + "'").ToString();
                        string alertStr = dtWeeklySCAD.Compute("sum(alert)", "deptcode ='" + tempCode + "'").ToString();
                        string itemStr = dtWeeklySCAD.Compute("sum(item)", "deptcode ='" + tempCode + "'").ToString();
                        if (alertStr != "0")
                        {
                            cell.InnerHtml = "<a href='Micro_Summary_Data_Details.aspx?ReportType=S&pType=1&&fromsys=&Dept=" + tempCode + "&Date=" + weekid + "&Type=Dept;Alert&Rule=;&isAll=0&Site=" + site.Trim() + "'>" + alertStr + "</a>" + "/";
                        }
                        else
                        {
                            cell.InnerHtml = alertStr + "/";
                        }
                        if (itemStr != "0")
                        {
                            cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=S&pType=1&&fromsys=&Dept=" + tempCode + "&Date=" + weekid + "&Type=Dept;All&Rule=;&isAll=0&Site=" + site.Trim() + "'>" + itemStr + "</a>";
                        }
                        else
                        {
                            cell.InnerHtml += itemStr;
                        }

                        row.Cells.Add(cell);
                    }

                }
                cell = new HtmlTableCell();
                cell.Align = "center";
                //cell.InnerText = dtWeeklySCAD.Compute("sum(alert) + '/' + sum(item)", "").ToString();

                double totalItem = double.Parse(dtWeeklySCAD.Compute("sum(item)", "").ToString());
                double totalAlert = double.Parse(dtWeeklySCAD.Compute("sum(alert)", "").ToString());
                if (totalAlert != 0)
                {
                    cell.InnerHtml = "<a href='Micro_Summary_Data_Details.aspx?ReportType=S&pType=1&fromsys=&Date=" + weekid + "&Type=Dept;Alert&Rule=;&isAll=1&Site=" + site.Trim() + "'>" + totalAlert + "</a>" + "/";
                }
                else
                {
                    cell.InnerHtml = totalAlert + "/";
                }
                if (totalItem != 0)
                {
                    cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=S&pType=1&fromsys=&Date=" + weekid + "&Type=Dept;All&Rule=;&isAll=1&Site=" + site.Trim() + "'>" + totalItem + "</a>";
                }
                else
                {
                    cell.InnerHtml += totalItem;
                }

                row.Cells.Add(cell);

                double failRate = 0;
                if (totalItem > 0)
                {
                    failRate = Convert.ToDouble(totalAlert) / Convert.ToDouble(totalItem);
                }
                failRate = Math.Round(failRate * 100, 2);
                cell = new HtmlTableCell();
                cell.Align = "center";
                cell.InnerText = failRate + "%";
                row.Cells.Add(cell);

            }
            else
            {
                row = new HtmlTableRow();
                cell = new HtmlTableCell();
                cell.ColSpan = dept.Count + 2;
                cell.Align = "center";
                cell.InnerText = "沒有資料";
                row.Cells.Add(cell);
                rtnHt.Rows.Add(row);
            }
            rtnHt.Rows.Add(row);
            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.Align = "center";
            cell.InnerText = "Remark";
            row.Cells.Add(cell);
            cell = new HtmlTableCell();
            cell.ColSpan = deptCount + 2;
            cell.InnerHtml = "1. 顏色說明: 紅色區塊表示OOC狀況, 黃色區塊表示Alert狀況<br>2. 分母數字: 當月各部門各系統Offline Chart總數量<br>3. 分子數字: 當月有發生 Alert/OOC 的 Chart 數量";
            row.Cells.Add(cell);
            rtnHt.Rows.Add(row);
        }

        else
        {
            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.ColSpan = 5;
            cell.Align = "center";
            cell.InnerText = "沒有資料";
            row.Cells.Add(cell);
            rtnHt.Rows.Add(row);
        }
        #endregion
        return rtnHt;
    }

    public HtmlTable getAMCMonthHtmlTable(DataView dept, string year, string month, string site)
    {
        HtmlTable rtnHt = new HtmlTable();
        HtmlTableRow row = default(HtmlTableRow);
        HtmlTableCell cell = default(HtmlTableCell);
        HtmlTableCellCollection cellCollection = default(HtmlTableCellCollection);
        #region AMC Month


        rtnHt.Height = "20px";
        rtnHt.Attributes.Add("style", "height: 20px; width: 100%;");
        rtnHt.Attributes.Add("class", "grida");
        rtnHt.CellSpacing = 0;
        rtnHt.CellPadding = 0;
        rtnHt.Attributes.Add("rules", "all");


        //第一行
        row = new HtmlTableRow();
        cell = new HtmlTableCell();
        cell.Align = "center";
        cell.Attributes.Add("class", "gridhead");
        cell.InnerText = "Date";
        row.Cells.Add(cell);
        cell = new HtmlTableCell();
        cell.ColSpan = dept.Count + 2;
        cell.Align = "center";
        cell.Attributes.Add("class", "gridhead");
        cell.InnerText = "AMC Summary KPI";
        row.Cells.Add(cell);
        rtnHt.Rows.Add(row);


        if (dept.Count > 0)
        {
            HtmlTableCell tempCell = null;
            //第二行
            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.Align = "center";
            cell.InnerText = month + "/" + year;
            row.Cells.Add(cell);

            cell = new HtmlTableCell();
            cell.Align = "center";
            cell.ColSpan = dept.Count;
            cell.InnerText = "Department";
            row.Cells.Add(cell);
            tempCell = cell;

            cell = new HtmlTableCell();
            cell.Align = "center";
            cell.RowSpan = 2;
            cell.InnerText = "Total";
            row.Cells.Add(cell);

            cell = new HtmlTableCell();
            cell.Align = "center";
            cell.RowSpan = 2;
            cell.InnerText = "Fail Rate";
            row.Cells.Add(cell);
            rtnHt.Rows.Add(row);

            //加上第三行
            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.Align = "center";
            cell.InnerText = "KPI";
            row.Cells.Add(cell);

            //加上  AMC 部門
            int deptCount = 0;
            string dept_temp = "";
            for (int i = 0; i < dept.Count; i++)
            {
                if (dept_temp != dept[i]["DeptCode"].ToString())
                {
                    dept_temp = dept[i]["DeptCode"].ToString();
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerHtml = "<font color=blue>" + dept[i]["DeptCode"] + "</font>";
                    row.Cells.Add(cell);
                    deptCount++;
                }
            }
            tempCell.ColSpan = deptCount;
            rtnHt.Rows.Add(row);

            string sSystem = "";
            //DataTable AMCType = ksh.getAMCMonthType(year + month, site);

            string[] AMCType = new string[] { "N28 Tool FI Offline", "N45 Tool FI Offline", "N28 Tool FI Inline", "N45 Tool FI Inline", "Environment Inline" };

            DataView dv_Data = ksh.getAMCMonthData(year + month, site).DefaultView;

            DataTable dtAMC = ksh.getSCADRow();

            for (int j = 0; j < AMCType.Length; j++)
            {
                sSystem = AMCType[j];

                double All_Alert = 0, All_Item = 0, All_OOC = 0;
                dv_Data.RowFilter = " Tool_type ='" + sSystem + "' ";
                All_Item = dv_Data.Count;
                dv_Data.RowFilter = " alertcount > 0 and Tool_type ='" + sSystem + "' ";
                All_Alert = dv_Data.Count;
                dv_Data.RowFilter = " ooccount > 0 and Tool_type ='" + sSystem + "' ";
                All_OOC = dv_Data.Count;

                row = new HtmlTableRow();
                cell = new HtmlTableCell();
                cell.Align = "center";
                cell.InnerText = sSystem;
                row.Cells.Add(cell);

                string Temp_Dept = "";
                //填入當天資料
                for (int k1 = 0; k1 < dept.Count; k1++)
                {
                    if (Temp_Dept != dept[k1]["DeptCode"].ToString())
                    {
                        Temp_Dept = dept[k1]["DeptCode"].ToString();

                        string alert = "0", item = "0", ooc = "0";
                        dv_Data.RowFilter = " department = '" + dept[k1]["dept_no"].ToString() + "' and Tool_type ='" + sSystem + "' ";
                        item = dv_Data.Count.ToString();
                        dv_Data.RowFilter = " department = '" + dept[k1]["dept_no"].ToString() + "' and alertcount >  0 and Tool_type ='" + sSystem + "' ";
                        alert = dv_Data.Count.ToString();
                        dv_Data.RowFilter = " department = '" + dept[k1]["dept_no"].ToString() + "' and ooccount > 0 and Tool_type ='" + sSystem + "' ";
                        ooc = dv_Data.Count.ToString();

                        cell = new HtmlTableCell();
                        cell.Align = "center";

                        if (Convert.ToDouble(ooc) > 0)
                        {
                            cell.BgColor = "red";//style='color:White'
                        }
                        else if (Convert.ToDouble(alert) > 0)
                        {
                            cell.BgColor = "yellow";
                        }
                        if (alert == "0")
                        {
                            cell.InnerText = alert + "/";
                        }
                        else
                        {
                            cell.InnerHtml = "<a href='Micro_Summary_Data_Details.aspx?ReportType=A&pType=&fromsys=&Dept=" + dept[k1]["dept_no"] + "&Date=" + year + month + "&Type=Dept;Alert&Rule=AMC;" + sSystem + "&Site=" + site + "'>" + alert + "</a>" + "/";

                        }
                        //如果有item 就要有超連結去看細項資料
                        //因為是從部門的item過去 所以 Type=Dept;All  表示要看部門的全部資料  
                        if (item == "0")
                        {
                            cell.InnerText += item;
                        }
                        else
                        {
                            cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=A&pType=&fromsys=&Dept=" + dept[k1]["dept_no"] + "&Date=" + year + month + "&Type=Dept;All&Rule=AMC;" + sSystem + "&Site=" + site + "'>" + item + "</a>";

                        }
                        row.Cells.Add(cell);
                        DataRow rowAMC = dtAMC.NewRow();
                        rowAMC["deptcode"] = Temp_Dept;
                        rowAMC["alert"] = alert;
                        rowAMC["item"] = item;
                        dtAMC.Rows.Add(rowAMC);
                    }
                    row.Cells.Add(cell);


                }
                cell = new HtmlTableCell();
                cell.Align = "center";
                #region 計算所有部門的資料
                if (All_OOC > 0)
                {
                    cell.BgColor = "red";
                }
                else if (All_Alert > 0)
                {
                    cell.BgColor = "yellow";
                }

                //如果有alert 就要有超連結去看細項資料 
                //因為是從total的alert過去 所以 Type=Total;Alert  表示要看total的資料 alert的  
                if (All_Alert == 0)
                {
                    cell.InnerText = All_Alert + "/";
                }
                else
                {
                    cell.InnerHtml = "<a href='Micro_Summary_Data_Details.aspx?ReportType=A&pType=&fromsys=&Date=" + year + month + "&Type=Total;Alert&Rule=AMC;" + sSystem + "&Site=" + site + "'>" + All_Alert + "</a>" + "/";

                }
                //如果有item 就要有超連結去看細項資料
                //因為是從total的item過去 所以 Type=Total;All  表示要看total的全部資料  
                if (All_Item == 0)
                {
                    cell.InnerText += All_Item;
                }
                else
                {
                    cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=A&pType=&fromsys=&Date=" + year + month + "&Type=Total;All&Rule=AMC;" + sSystem + "&Site=" + site + "'>" + All_Item + "</a>";
                }
                row.Cells.Add(cell);
                #endregion

                #region 計算FailRate

                double FailRate = 0;
                if (All_Item > 0)
                {
                    FailRate = Convert.ToDouble(All_Alert) / Convert.ToDouble(All_Item);
                }
                FailRate = Math.Round(FailRate * 100, 2);

                cell = new HtmlTableCell();
                cell.Align = "center";
                cell.InnerText = FailRate + "%";
                row.Cells.Add(cell);
                dv_Data.RowFilter = "";
                #endregion
                rtnHt.Rows.Add(row);
            }


            //合計
            int tds = dept.Count + 2;
            string tempCode = string.Empty;
            if (dtAMC.Rows.Count > 0)
            {
                row = new HtmlTableRow();
                cell = new HtmlTableCell();
                cell.Align = "center";
                cell.InnerText = "合計";
                row.Cells.Add(cell);

                for (int index = 0; index < dept.Count; index++)
                {
                    if (tempCode != dept[index]["DeptCode"].ToString())
                    {
                        tempCode = dept[index]["DeptCode"].ToString();
                        cell = new HtmlTableCell();
                        cell.Align = "center";
                        string alertStr = dtAMC.Compute("sum(alert)", "deptcode ='" + tempCode + "'").ToString();
                        string itemStr = dtAMC.Compute("sum(item)", "deptcode ='" + tempCode + "'").ToString();
                        if (alertStr != "0")
                        {
                            cell.InnerHtml = "<a href='Micro_Summary_Data_Details.aspx?ReportType=A&pType=&fromsys=&Dept=" + dept[index]["dept_no"].ToString() + "&Date=" + year + month + "&Type=Dept;Alert&Rule=AMC;&isAll=0&Site=" + site.Trim() + "'>" + alertStr + "</a>" + "/";
                        }
                        else
                        {
                            cell.InnerHtml = alertStr + "/";
                        }
                        if (itemStr != "0")
                        {
                            cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=A&pType=&fromsys=&Dept=" + dept[index]["dept_no"].ToString() + "&Date=" + year + month + "&Type=Dept;All&Rule=AMC;&isAll=0&Site=" + site.Trim() + "'>" + itemStr + "</a>";
                        }
                        else
                        {
                            cell.InnerHtml += itemStr;
                        }
                        //cell.InnerText = dtAMC.Compute("sum(alert) + '/' + sum(item)", "deptcode ='" + tempCode + "'").ToString();
                        row.Cells.Add(cell);
                    }
                }
                cell = new HtmlTableCell();
                cell.Align = "center";


                double totalItem = double.Parse(dtAMC.Compute("sum(item)", "").ToString());
                double totalAlert = double.Parse(dtAMC.Compute("sum(alert)", "").ToString());

                if (totalAlert != 0)
                {
                    cell.InnerHtml = "<a href='Micro_Summary_Data_Details.aspx?ReportType=A&pType=&fromsys=&Date=" + year + month + "&Type=Dept;Alert&Rule=AMC;&isAll=1&Site=" + site.Trim() + "'>" + totalAlert + "</a>" + "/";
                }
                else
                {
                    cell.InnerHtml = totalAlert + "/";
                }
                if (totalItem != 0)
                {
                    cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=A&pType=&fromsys=&Date=" + year + month + "&Type=Dept;All&Rule=AMC;&isAll=1&Site=" + site.Trim() + "'>" + totalItem + "</a>";
                }
                else
                {
                    cell.InnerHtml += totalItem;
                }
                //cell.InnerText = dtAMC.Compute("sum(alert) + '/' + sum(item)", "").ToString();
                row.Cells.Add(cell);
                double failRate = 0;
                if (totalItem > 0)
                {
                    failRate = Convert.ToDouble(totalAlert) / Convert.ToDouble(totalItem);
                }
                failRate = Math.Round(failRate * 100, 2);

                cell = new HtmlTableCell();
                cell.Align = "center";
                cell.InnerText = failRate + "%";
                row.Cells.Add(cell);
                rtnHt.Rows.Add(row);
            }

            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.Align = "center";
            cell.InnerText = "Remark";
            row.Cells.Add(cell);

            cell = new HtmlTableCell();
            cell.ColSpan = dept.Count + 2;
            cell.InnerHtml = "1. 顏色說明: 紅色區塊表示OOC狀況, 黃色區塊表示Alert狀況<br>2. 分母數字: 當月各部門各系統Offline Chart總數量<br>3. 分子數字: 當月有發生 Alert/OOC 的 Chart 數量";
            row.Cells.Add(cell);
            rtnHt.Rows.Add(row);

        }

        else
        {
            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.ColSpan = dept.Count + 3;
            cell.Align = "center";
            cell.InnerText = "沒有資料";
            row.Cells.Add(cell);
            rtnHt.Rows.Add(row);
        }


        #endregion
        return rtnHt;
    }

    public HtmlTable getAMCDayHtmlTable(string date, string date_old, string site)
    {
        HtmlTable rtnHt = new HtmlTable();
        HtmlTableRow row = default(HtmlTableRow);
        HtmlTableCell cell = default(HtmlTableCell);
        HtmlTableCellCollection cellCollection = default(HtmlTableCellCollection);
        #region AmcNew KPI_Report

        DataTable dept = ksh.getSCADDayDepartment(date, site);
        rtnHt.Height = "20px";
        rtnHt.Attributes.Add("style", "height: 20px; width: 100%;");
        rtnHt.Attributes.Add("class", "grida");
        rtnHt.CellSpacing = 0;
        rtnHt.CellPadding = 0;
        rtnHt.Attributes.Add("rules", "all");

        //第一行
        row = new HtmlTableRow();
        cell = new HtmlTableCell();
        cell.Align = "center";
        cell.Attributes.Add("class", "gridhead");
        cell.InnerText = "Date";
        row.Cells.Add(cell);

        cell = new HtmlTableCell();
        cell.ColSpan = dept.Rows.Count + 4;
        cell.Align = "center";
        cell.Attributes.Add("class", "gridhead");
        cell.InnerText = site + " AMC Readar system daily Summary";
        row.Cells.Add(cell);
        rtnHt.Rows.Add(row);

        //第二行
        HtmlTableCell tempCell = null;
        row = new HtmlTableRow();
        cell = new HtmlTableCell();
        cell.Align = "center";
        cell.InnerText = date;
        row.Cells.Add(cell);

        cell = new HtmlTableCell();
        cell.ColSpan = dept.Rows.Count;
        cell.Align = "center";
        cell.InnerText = "Department";
        row.Cells.Add(cell);
        tempCell = cell;

        cell = new HtmlTableCell();
        cell.Align = "center";
        cell.InnerText = date.Substring(5);
        cell.ColSpan = 2;
        row.Cells.Add(cell);

        cell = new HtmlTableCell();
        cell.Align = "center";
        cell.InnerText = date_old.Substring(5);
        row.Cells.Add(cell);
        cell.ColSpan = 2;

        rtnHt.Rows.Add(row);

        //加上第三行
        row = new HtmlTableRow();
        cell = new HtmlTableCell();
        cell.Align = "center";
        cell.InnerText = "KPI";
        row.Cells.Add(cell);


        //加上所有部門
        string tempDept = "";
        int deptCount = 0;
        for (int i = 0; i < dept.Rows.Count; i++)
        {
            if (tempDept != dept.Rows[i]["Department"].ToString())
            {
                tempDept = dept.Rows[i]["Department"].ToString();
                cell = new HtmlTableCell();
                cell.Align = "center";
                cell.InnerText = dept.Rows[i]["Department"].ToString();
                row.Cells.Add(cell);
                deptCount++;
            }
        }

        cell = new HtmlTableCell();
        cell.InnerText = "total";
        cell.Align = "center";
        row.Cells.Add(cell);

        cell = new HtmlTableCell();
        cell.InnerText = "Fail Rate";
        cell.Align = "center";
        row.Cells.Add(cell);

        cell = new HtmlTableCell();
        cell.InnerText = "total";
        cell.Align = "center";
        row.Cells.Add(cell);

        cell = new HtmlTableCell();
        cell.InnerText = "Fail Rate";
        cell.Align = "center";
        row.Cells.Add(cell);

        rtnHt.Rows.Add(row);

        //DataTable AMCType = ksh.getAMCDayType(Convert.ToDateTime(date).ToString("yyyyMMdd"), site);
        string[] AMCType = new string[] { "N28 Tool FI Offline", "N45 Tool FI Offline", "N28 Tool FI Inline", "N45 Tool FI Inline", "Environment Inline" };

        DataTable dtDayAMC = ksh.getSCADRow();
        DataTable dtDayOldAMC = ksh.getSCADRow();

        //開始塞專案tag記錄
        if (AMCType.Length != 0)
        {
            //拆出專案數目
            for (int i = 0; i < AMCType.Length; i++)
            {
                string sRule = AMCType[i];


                //專案名稱
                row = new HtmlTableRow();
                cell = new HtmlTableCell();
                cell.Align = "center";
                cell.InnerText = sRule;
                row.Cells.Add(cell);

                double All_Alert = 0, All_Item = 0, All_OOC = 0;
                string sOld_data = "";
                string[] sOld_data_D;
                DataView dv_Data = ksh.getAMCDayData(Convert.ToDateTime(date).ToString("yyyyMMdd"), site, sRule).DefaultView;

                All_Item = dv_Data.Count;
                dv_Data.RowFilter = " alert > 0";
                All_Alert = dv_Data.Count;
                dv_Data.RowFilter = " ooc > 0";
                All_OOC = dv_Data.Count;

                tempDept = "";
                //根據部門找出專案裡面符合的項目
                for (int k = 0; k < dept.Rows.Count; k++)
                {
                    if (tempDept != dept.Rows[k]["dept_no"].ToString())
                    {
                        tempDept = dept.Rows[k]["dept_no"].ToString();
                        string alert = "0", item = "0", ooc = "0";
                        //填入當天資料



                        dv_Data.RowFilter = " SECTCODE = '" + dept.Rows[k]["dept_no"].ToString() + "'";
                        item = dv_Data.Count.ToString();
                        dv_Data.RowFilter = " SECTCODE = '" + dept.Rows[k]["dept_no"].ToString() + "' and alert >  0";
                        alert = dv_Data.Count.ToString();
                        dv_Data.RowFilter = " SECTCODE = '" + dept.Rows[k]["dept_no"].ToString() + "' and ooc > 0";
                        ooc = dv_Data.Count.ToString();
                        cell = new HtmlTableCell();
                        cell.Align = "center";


                        if (Convert.ToDouble(ooc) > 0)
                        {
                            cell.BgColor = "red";
                        }
                        else if (Convert.ToDouble(alert) > 0)
                        {
                            cell.BgColor = "yellow";
                        }

                        #region 計算每個部門的資料
                        //如果有alert 就要有超連結去看細項資料 
                        //因為是從部門的alert過去 所以 Type=Dept;Alert  表示要看部門的資料 alert的  
                        if (alert == "0")
                        {
                            cell.InnerText = alert + "/";
                        }
                        else
                        {
                            cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=A&pType=0&fromsys=&Dept=" + tempDept + "&Date=" + Convert.ToDateTime(date).ToString("yyyyMMdd") + "&Type=Dept;Alert&Rule=AMC;" + sRule + "&isAll=0&Site=" + site.Trim() + "'>" + alert + "</a>" + "/";
                            //cell.InnerHtml = "<a href='AMC_Detail.aspx?tab=2&pType=0&fromsys=&Dept=" + dept.Rows[k]["dept_no"] + "&Date=" + Convert.ToDateTime(date).ToString("yyyy-MM-dd") + "&Type=Dept;Alert&Rule=" + sRule + "'>" + alert + "</a>" + "/";
                        }
                        //如果有item 就要有超連結去看細項資料
                        //因為是從部門的item過去 所以 Type=Dept;All  表示要看部門的全部資料  
                        if (item == "0")
                        {
                            cell.InnerText += item;
                        }
                        else
                        {
                            cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=A&pType=0&fromsys=&Dept=" + tempDept + "&Date=" + Convert.ToDateTime(date).ToString("yyyyMMdd") + "&Type=Dept;All&Rule=AMC;" + sRule + "&isAll=0&Site=" + site.Trim() + "'>" + item + "</a>";
                            //cell.InnerHtml += "<a href='AMC_Detail.aspx?tab=2&pType=0&fromsys=&Dept=" + dept.Rows[k]["dept_no"] + "&Date=" + Convert.ToDateTime(date).ToString("yyyy-MM-dd") + "&Type=Dept;All&Rule=" + sRule + "'>" + item + "</a>";
                        }
                        #endregion

                        row.Cells.Add(cell);
                        DataRow rowAMC = dtDayAMC.NewRow();
                        rowAMC["deptcode"] = tempDept;
                        rowAMC["alert"] = alert;
                        rowAMC["item"] = item;
                        dtDayAMC.Rows.Add(rowAMC);
                    }
                }

                cell = new HtmlTableCell();
                cell.Align = "center";

                #region 計算所有部門的資料
                if (All_OOC > 0)
                {
                    cell.BgColor = "red";
                }
                else if (All_Alert > 0)
                {
                    cell.BgColor = "yellow";
                }
                //如果有alert 就要有超連結去看細項資料 
                //因為是從total的alert過去 所以 Type=Total;Alert  表示要看total的資料 alert的  
                if (All_Alert == 0)
                {
                    cell.InnerText = All_Alert + "/";
                }
                else
                {
                    cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=A&pType=0&fromsys=&Dept=&Date=" + Convert.ToDateTime(date).ToString("yyyyMMdd") + "&Type=;Alert&Rule=AMC;" + sRule + "&isAll=0&Site=" + site.Trim() + "'>" + All_Item + "</a>";
                    //cell.InnerHtml = "<a href='AMC_Detail.aspx?fromsys=&pType=0&Date=" + Convert.ToDateTime(date).ToString("yyyy-MM-dd") + "&Type=Total;Alert&Rule=" + sRule + "&Site=" + site + "'>" + All_Alert + "</a>" + "/";
                }
                //如果有item 就要有超連結去看細項資料
                //因為是從total的item過去 所以 Type=Total;All  表示要看total的全部資料  
                if (All_Item == 0)
                {
                    cell.InnerText += All_Item;
                }
                else
                {
                    cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=A&pType=0&fromsys=&Dept=&Date=" + Convert.ToDateTime(date).ToString("yyyyMMdd") + "&Type=;All&Rule=AMC;" + sRule + "&isAll=0&Site=" + site.Trim() + "'>" + All_Item + "</a>";
                    //cell.InnerHtml += "<a href='AMC_Detail.aspx?fromsys=&pType=0&Date=" + Convert.ToDateTime(date).ToString("yyyy-MM-dd") + "&Type=Total;All&Rule=" + sRule + "&Site=" + site + "'>" + All_Item + "</a>";
                }
                row.Cells.Add(cell);

                cell = new HtmlTableCell();
                cell.Align = "center";
                if (All_Item != 0)
                {
                    cell.InnerText = double.Parse(All_Alert.ToString()) / double.Parse(All_Item.ToString()) * 100 + "%";
                }
                else
                {
                    cell.InnerText = "0%";
                }
                row.Cells.Add(cell);
                #endregion

                #region 計算所有部門昨天的資料
                //填入昨天資料
                sOld_data = GetAMC_Old_KPI_data(Convert.ToDateTime(date_old).ToString("yyyyMMdd"), site, sRule);
                sOld_data_D = sOld_data.Split(';');
                cell = new HtmlTableCell();
                cell.Align = "center";
                if (Convert.ToDouble(sOld_data_D[2]) > 0)
                {
                    cell.BgColor = "red";
                }
                else if (Convert.ToDouble(sOld_data_D[1]) > 0)
                {
                    cell.BgColor = "yellow";
                }
                //如果有alert 就要有超連結去看細項資料 
                //因為是從total的alert過去 所以 Type=Total;Alert  表示要看total的資料 alert的  
                if (sOld_data_D[1] == "0")
                {
                    cell.InnerText = sOld_data_D[1] + "/";
                }
                else
                {
                    cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=A&pType=0&fromsys=&Dept=&Date=" + Convert.ToDateTime(date_old).ToString("yyyyMMdd") + "&Type=;Alert&Rule=AMC;" + sRule + "&isAll=0&Site=" + site.Trim() + "'>" + sOld_data_D[1] + "</a>";
                    //cell.InnerHtml = "<a href='AMC_Detail.aspx?fromsys=&pType=0&Date=" + Convert.ToDateTime(date_old).ToString("yyyy-MM-dd") + "&Type=Total;Alert&Rule=" + sRule + "&Site=" + site + "'>" + sOld_data_D[1] + "</a>" + "/";
                }
                //如果有item 就要有超連結去看細項資料
                //因為是從total的item過去 所以 Type=Total;All  表示要看total的全部資料  
                if (sOld_data_D[0] == "0")
                {
                    cell.InnerText += sOld_data_D[0];
                }
                else
                {
                    //cell.InnerHtml += "<a href='AMC_Detail.aspx?fromsys=&pType=0&Date=" + Convert.ToDateTime(date_old).ToString("yyyy-MM-dd") + "&Type=Total;All&Rule=" + sRule + "&Site=" + site + "'>" + sOld_data_D[0] + "</a>";
                    cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=A&pType=0&fromsys=&Dept=&Date=" + Convert.ToDateTime(date_old).ToString("yyyyMMdd") + "&Type=;All&Rule=AMC;" + sRule + "&isAll=0&Site=" + site.Trim() + "'>" + sOld_data_D[0] + "</a>";
                }
                #endregion
                row.Cells.Add(cell);

                DataRow rowOldAMC = dtDayOldAMC.NewRow();
                rowOldAMC["deptcode"] = sRule;
                rowOldAMC["alert"] = sOld_data_D[1];
                rowOldAMC["item"] = sOld_data_D[0];
                dtDayOldAMC.Rows.Add(rowOldAMC);

                cell = new HtmlTableCell();
                cell.Align = "center";
                if (sOld_data_D[0] != "0")
                {
                    cell.InnerText = double.Parse(sOld_data_D[1]) / double.Parse(sOld_data_D[0]) * 100 + "%";
                }
                else
                {
                    cell.InnerText = "0%";
                }
                row.Cells.Add(cell);

                rtnHt.Rows.Add(row);

            }

            //合計
            if (dtDayAMC.Rows.Count > 0)
            {
                int tds = deptCount + 2;
                string tempCode = string.Empty;
                row = new HtmlTableRow();
                cell = new HtmlTableCell();
                cell.Align = "center";
                cell.InnerText = "合計";
                row.Cells.Add(cell);
                tempCode = "";
                for (int index = 0; index < dept.Rows.Count; index++)
                {
                    if (tempCode != dept.Rows[index]["dept_no"].ToString())
                    {
                        tempCode = dept.Rows[index]["dept_no"].ToString();
                        cell = new HtmlTableCell();
                        cell.Align = "center";
                        string alertStr = dtDayAMC.Compute("sum(alert)", "deptcode ='" + tempCode + "'").ToString();
                        string itemStr = dtDayAMC.Compute("sum(item)", "deptcode ='" + tempCode + "'").ToString();
                        if (alertStr != "0")
                        {
                            //cell.InnerHtml = "<a href='AMC_Detail.aspx?fromsys=&pType=0&Dept=" + tempCode + "&Date=" + date + "&Type=Dept;Alert&isAll=0&Site=" + site + "'>" + alertStr + "</a>" + "/";
                            cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=A&pType=0&fromsys=&Dept=" + tempCode + "&Date=" + Convert.ToDateTime(date_old).ToString("yyyyMMdd") + "&Type=Dept;Alert&Rule=AMC;&isAll=0&Site=" + site.Trim() + "'>" + alertStr + "</a>/";
                        }
                        else
                        {
                            cell.InnerHtml = alertStr + "/";
                        }
                        if (itemStr != "0")
                        {
                            //cell.InnerHtml += "<a href='AMC_Detail.aspx?fromsys=&pType=0&Dept=" + tempCode + "&Date=" + date + "&Type=Dept;All&isAll=0&Site=" + site + "'>" + itemStr + "</a>";
                            cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=A&pType=0&fromsys=&Dept=" + tempCode + "&Date=" + Convert.ToDateTime(date_old).ToString("yyyyMMdd") + "&Type=Dept;All&Rule=AMC;&isAll=0&Site=" + site.Trim() + "'>" + itemStr + "</a>";
                        }
                        else
                        {
                            cell.InnerHtml += itemStr;
                        }
                        row.Cells.Add(cell);
                    }

                }
                cell = new HtmlTableCell();
                cell.Align = "center";
                //cell.InnerText = dtWeeklyIMQR.Compute("sum(alert) + '/' + sum(item)", "").ToString();

                double totalItem = double.Parse(dtDayAMC.Compute("sum(item)", "").ToString());
                double totalAlert = double.Parse(dtDayAMC.Compute("sum(alert)", "").ToString());
                if (totalAlert != 0)
                {
                    //cell.InnerHtml += "<a href='AMC_Detail.aspx?fromsys=&pType=0&Date=" + date + "&Type=Dept;Alert&isAll=1&Site=" + site + "'>" + totalAlert + "</a>";
                    cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=A&pType=0&fromsys=&Dept=&Date=" + Convert.ToDateTime(date).ToString("yyyyMMdd") + "&Type=Dept;Alert&Rule=AMC;&isAll=0&Site=" + site.Trim() + "'>" + totalAlert + "</a>";
                }
                else
                {
                    cell.InnerHtml = totalAlert + "/";
                }
                if (totalItem != 0)
                {
                    //cell.InnerHtml += "<a href='AMC_Detail.aspx?fromsys=&pType=0&Date=" + date + "&Type=Dept;All&isAll=1&Site=" + site + "'>" + totalItem + "</a>";
                    cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=A&pType=0&fromsys=&Dept=&Date=" + Convert.ToDateTime(date).ToString("yyyyMMdd") + "&Type=Dept;All&Rule=AMC;&isAll=0&Site=" + site.Trim() + "'>" + totalItem + "</a>";
                }
                else
                {
                    cell.InnerHtml += totalItem;
                }
                row.Cells.Add(cell);

                double failRate = 0;
                if (totalItem > 0)
                {
                    failRate = Convert.ToDouble(totalAlert) / Convert.ToDouble(totalItem);
                }
                failRate = Math.Round(failRate * 100, 2);
                cell = new HtmlTableCell();
                cell.Align = "center";
                cell.InnerText = failRate + "%";
                row.Cells.Add(cell);


                if (dtDayOldAMC.Rows.Count > 0)
                {
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    //cell.InnerText = dtWeeklyIMQR.Compute("sum(alert) + '/' + sum(item)", "").ToString();

                    double totalItem_old = double.Parse(dtDayOldAMC.Compute("sum(item)", "").ToString());
                    double totalAlert_old = double.Parse(dtDayOldAMC.Compute("sum(alert)", "").ToString());
                    if (totalAlert != 0)
                    {
                        //cell.InnerHtml += "<a href='AMC_Detail.aspx?fromsys=&pType=0&Date=" + date_old + "&Type=Dept;Alert&isAll=1&Site=" + site + "'>" + totalAlert_old + "</a>";
                        cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=A&pType=0&fromsys=&Dept=&Date=" + Convert.ToDateTime(date_old).ToString("yyyyMMdd") + "&Type=Dept;Alert&Rule=AMC;&isAll=0&Site=" + site.Trim() + "'>" + totalAlert_old + "</a>";
                    }
                    else
                    {
                        cell.InnerHtml = totalAlert_old + "/";
                    }
                    if (totalItem != 0)
                    {
                        //cell.InnerHtml += "<a href='AMC_Detail.aspx?fromsys=&pType=0&Date=" + date_old + "&Type=Dept;All&isAll=1&Site=" + site + "'>" + totalItem_old + "</a>";
                        cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=A&pType=0&fromsys=&Dept=&Date=" + Convert.ToDateTime(date_old).ToString("yyyyMMdd") + "&Type=Dept;All&Rule=AMC;&isAll=0&Site=" + site.Trim() + "'>" + totalItem_old + "</a>";
                    }
                    else
                    {
                        cell.InnerHtml += totalItem_old;
                    }
                    row.Cells.Add(cell);

                    double failRate_old = 0;
                    if (totalItem > 0)
                    {
                        failRate_old = Convert.ToDouble(totalAlert_old) / Convert.ToDouble(totalItem_old);
                    }
                    failRate = Math.Round(failRate * 100, 2);
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerText = failRate_old + "%";
                    row.Cells.Add(cell);
                }
                else
                {
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerText = "0/0";
                    row.Cells.Add(cell);

                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerText = "0%";
                    row.Cells.Add(cell);
                }

                rtnHt.Rows.Add(row);
            }
            else
            {
                row = new HtmlTableRow();
                cell = new HtmlTableCell();
                cell.ColSpan = dept.Rows.Count + 2;
                cell.Align = "center";
                cell.InnerText = "沒有資料";
                row.Cells.Add(cell);
                rtnHt.Rows.Add(row);
            }

            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.Align = "center";
            cell.InnerText = "Remark";
            row.Cells.Add(cell);

            cell = new HtmlTableCell();
            cell.ColSpan = dept.Rows.Count + 2;
            cell.InnerHtml = "1. 顏色說明: 紅色區塊表示OOC狀況, 黃色區塊表示Alert狀況<br>2. 分母數字: 當日有量測資料的機台x測項總數量<br>3. 分子數字: 當日量測有發生Alert/OOC的機台x測項數量";
            row.Cells.Add(cell);
            rtnHt.Rows.Add(row);

        }
        else
        {
            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.ColSpan = dept.Rows.Count + 3;
            cell.Align = "center";
            cell.InnerText = "沒有資料";
            row.Cells.Add(cell);
            rtnHt.Rows.Add(row);
        }
        #endregion

        return rtnHt;
    }

    public HtmlTable getAMCWeeklyHtmlTable(string weekNo, string year, string site)
    {
        HtmlTable rtnHt = new HtmlTable();
        HtmlTableRow row = default(HtmlTableRow);
        HtmlTableCell cell = default(HtmlTableCell);
        HtmlTableCellCollection cellCollection = default(HtmlTableCellCollection);

        #region AmcNew Weekly_Report
        string sRule = "";
        string weekid = year + weekNo.Substring(2);

        DataTable dept = ksh.getAllWeeklyDepartment(weekid, site);


        rtnHt.Height = "20px";
        rtnHt.Attributes.Add("style", "height: 20px; width: 100%;");
        rtnHt.Attributes.Add("class", "grida");
        rtnHt.CellSpacing = 0;
        rtnHt.CellPadding = 0;
        rtnHt.Attributes.Add("rules", "all");

        //第一行
        row = new HtmlTableRow();
        cell = new HtmlTableCell();
        cell.Align = "center";
        cell.ColSpan = dept.Rows.Count + 2;
        cell.Attributes.Add("class", "gridhead");
        cell.InnerText = site + " AMC Radar System Weekly Summary";
        row.Cells.Add(cell);
        rtnHt.Rows.Add(row);
        if (dept.Rows.Count > 0)
        {
            HtmlTableCell tempCell = null;
            //第二行
            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.Align = "center";
            cell.InnerText = "Date";
            row.Cells.Add(cell);

            cell = new HtmlTableCell();
            cell.ColSpan = dept.Rows.Count;
            cell.Align = "center";
            cell.InnerText = "Department";
            row.Cells.Add(cell);
            tempCell = cell;

            cell = new HtmlTableCell();
            cell.RowSpan = 2;
            cell.Align = "center";
            cell.InnerText = "Total";
            row.Cells.Add(cell);

            cell = new HtmlTableCell();
            cell.RowSpan = 2;
            cell.Align = "center";
            cell.InnerText = "Fail Rate";
            row.Cells.Add(cell);
            rtnHt.Rows.Add(row);

            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.Align = "center";
            cell.InnerText = weekNo;
            row.Cells.Add(cell);

            string temp = "";
            int deptCount = 0;
            for (int i = 0; i < dept.Rows.Count; i++)
            {
                if (temp != dept.Rows[i]["DeptCode"].ToString())
                {
                    temp = dept.Rows[i]["DeptCode"].ToString();
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerHtml = "<font color=blue>" + dept.Rows[i]["DeptCode"] + "</font>";
                    row.Cells.Add(cell);
                    deptCount++;
                }

            }
            tempCell.ColSpan = deptCount;
            rtnHt.Rows.Add(row);

            DataTable dtWeeklyAMC = ksh.getSCADRow();


            string[] AMCType = new string[] { "N28 Tool FI Offline", "N45 Tool FI Offline", "N28 Tool FI Inline", "N45 Tool FI Inline", "Environment Inline" };
            //開始塞專案tag記錄
            if (AMCType.Length != 0)
            {
                //拆出專案數目
                for (int i = 0; i < AMCType.Length; i++)
                {
                    sRule = AMCType[i];
                    row = new HtmlTableRow();
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerText = sRule;
                    row.Cells.Add(cell);
                    //專案名稱


                    DataView dv_Data = ksh.getAMCWeeklyData(weekid, sRule, site).DefaultView;

                    double All_Alert = 0,
                       All_Item = 0,
                       All_OOC = 0;
                    All_Item = dv_Data.Count;
                    dv_Data.RowFilter = " alert > 0";
                    All_Alert = dv_Data.Count;
                    dv_Data.RowFilter = " ooc > 0";
                    All_OOC = dv_Data.Count;

                    //根據部門找出專案裡面符合的項目
                    string tempDept = "";
                    for (int k = 0; k < dept.Rows.Count; k++)
                    {
                        if (tempDept != dept.Rows[k]["dept_no"].ToString())
                        {
                            tempDept = dept.Rows[k]["dept_no"].ToString();
                            string alert = "0", item = "0", ooc = "0";


                            dv_Data.RowFilter = " SECTCODE='" + tempDept + "' ";
                            item = dv_Data.Count.ToString();

                            dv_Data.RowFilter = " SECTCODE='" + tempDept + "' and alert >  0";
                            alert = dv_Data.Count.ToString();

                            dv_Data.RowFilter = " SECTCODE='" + tempDept + "' and ooc > 0";
                            ooc = dv_Data.Count.ToString();
                            cell = new HtmlTableCell();
                            cell.Align = "center";

                            if (Convert.ToDouble(ooc) > 0)
                            {
                                cell.BgColor = "red";
                            }
                            else if (Convert.ToDouble(alert) > 0)
                            {
                                cell.BgColor = "yellow";
                            }


                            if (alert == "0")
                            {

                                cell.InnerText = alert + "/";
                            }
                            else
                            {
                                cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=A&pType=1&fromsys=&Dept=" + tempDept + "&Date=" + weekid + "&Type=Dept;Alert&Rule=AMC;" + sRule + "&isAll=0&Site=" + site.Trim() + "'>" + alert + "</a>" + "/";
                                //cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=S&pType=1&fromsys=&Date=" + year + weekNo.Substring(2) + "&Type=Total;All&Rule=;&Dept=" + sRule + "&Site=" + site + "'>" + item + "</a>";
                                //cell.InnerHtml = "<a href='AMC_Detail.aspx?tab=3&pType=1&fromsys=&Date=" + weekid + "&Type=Week;Alert&Rule=" + sRule + "&Site=" + site + "'>" + alert + "</a>" + "/";

                            }
                            //如果有item 就要有超連結去看細項資料
                            //因為是從部門的item過去 所以 Type=Dept;All  表示要看部門的全部資料  
                            if (item == "0")
                            {
                                cell.InnerText += item;
                            }
                            else
                            {
                                cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=A&pType=1&fromsys=&Dept=" + tempDept + "&Date=" + weekid + "&Type=Dept;All&Rule=AMC;" + sRule + "&isAll=0&Site=" + site.Trim() + "'>" + item + "</a>";
                                //cell.InnerHtml += "<a href='AMC_Detail.aspx?tab=3&fromsys=&pType=1&Date=" + weekid + "&Type=Week;All&Rule=" + sRule + "&Site=" + site + "'>" + item + "</a>";
                            }
                            row.Cells.Add(cell);
                            DataRow rowAMC = dtWeeklyAMC.NewRow();
                            rowAMC["deptcode"] = tempDept;
                            rowAMC["alert"] = alert;
                            rowAMC["item"] = item;
                            dtWeeklyAMC.Rows.Add(rowAMC);
                        }
                    }

                    #region 計算所有部門的資料
                    List<string> lstTotal = new List<string>();
                    cell = new HtmlTableCell();
                    if (All_OOC > 0)
                    {
                        cell.BgColor = "red";

                    }
                    else if (All_Alert > 0)
                    {
                        cell.BgColor = "yellow";

                    }

                    //如果有alert 就要有超連結去看細項資料 
                    //因為是從total的alert過去 所以 Type=Total;Alert  表示要看total的資料 alert的  
                    cell.Align = "center";
                    if (All_Alert == 0)
                    {
                        cell.InnerText = All_Alert + "/";
                    }
                    else
                    {
                        //cell.InnerHtml = "<a href='Micro_Summary_Data_Details.aspx?tab=3&pType=1&fromsys=&Date=" + weekid + "&Type=Total;Alert&Rule=" + sRule + "&Site=" + site + "'>" + All_Alert + "</a>" + "/";
                        cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=A&pType=1&fromsys=&Dept=&Date=" + weekid + "&Type=;Alert&Rule=AMC;" + sRule + "&isAll=0&Site=" + site.Trim() + "'>" + All_Item + "</a>";
                    }
                    //如果有item 就要有超連結去看細項資料
                    //因為是從total的item過去 所以 Type=Total;All  表示要看total的全部資料  
                    if (All_Item == 0)
                    {
                        cell.InnerText += All_Item;
                    }
                    else
                    {
                        //cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?tab=3&pType=1&fromsys=&Date=" + weekid + "&Type=Total;All&Rule=" + sRule + "&Site=" + site + "'>" + All_Item + "</a>";
                        cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=A&pType=1&fromsys=&Dept=&Date=" + weekid + "&Type=;All&Rule=AMC;" + sRule + "&isAll=0&Site=" + site.Trim() + "'>" + All_Item + "</a>";
                    }
                    row.Cells.Add(cell);
                    lstTotal.Add(All_Alert + "," + All_Item);
                    #endregion

                    #region 計算FailRate

                    double FailRate = 0;
                    if (All_Item > 0)
                    {
                        FailRate = Convert.ToDouble(All_Alert) / Convert.ToDouble(All_Item);
                    }
                    FailRate = Math.Round(FailRate * 100, 2);
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerText = FailRate + "%";
                    row.Cells.Add(cell);
                    rtnHt.Rows.Add(row);

                    #endregion
                }

                //合計
                if (dtWeeklyAMC.Rows.Count > 0)
                {
                    int tds = deptCount + 2;
                    string tempCode = string.Empty;
                    row = new HtmlTableRow();
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerText = "合計";
                    row.Cells.Add(cell);
                    tempCode = "";
                    for (int index = 0; index < dept.Rows.Count; index++)
                    {
                        if (tempCode != dept.Rows[index]["dept_no"].ToString())
                        {
                            tempCode = dept.Rows[index]["dept_no"].ToString();
                            cell = new HtmlTableCell();
                            cell.Align = "center";
                            //cell.InnerText = dtWeeklyAMC.Compute("sum(alert) + '/' + sum(item)", "deptcode ='" + tempCode + "'").ToString();
                            string alertStr = dtWeeklyAMC.Compute("sum(alert)", "deptcode ='" + tempCode + "'").ToString();
                            string itemStr = dtWeeklyAMC.Compute("sum(item)", "deptcode ='" + tempCode + "'").ToString();
                            if (alertStr != "0")
                            {
                                //cell.InnerHtml = "<a href='AMC_Detail.aspx?tab=3&pType=1&fromsys=&Date=" + weekid + "&Dept=" + tempCode + "&Type=Dept;Alert&isAll=0&Site=" + site + "'>" + alertStr + "</a>" + "/";
                                cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=A&pType=1&fromsys=&Dept=" + tempCode + "&Date=" + weekid + "&Type=Dept;Alert&Rule=AMC;&isAll=0&Site=" + site.Trim() + "'>" + alertStr + "</a>/";
                            }
                            else
                            {
                                cell.InnerHtml = alertStr + "/";
                            }
                            if (itemStr != "0")
                            {
                                //cell.InnerHtml += "<a href='AMC_Detail.aspx?tab=3&fromsys=&pType=1&Date=" + weekid + "&Dept=" + tempCode + "&Type=Dept;All&Rule=&isAll=0&Site=" + site + "'>" + itemStr + "</a>";
                                cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=A&pType=1&fromsys=&Dept=" + tempCode + "&Date=" + weekid + "&Type=Dept;All&Rule=AMC;&isAll=0&Site=" + site.Trim() + "'>" + itemStr + "</a>";
                            }
                            else
                            {
                                cell.InnerHtml += itemStr;
                            }

                            row.Cells.Add(cell);
                        }

                    }
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerText = dtWeeklyAMC.Compute("sum(alert) + '/' + sum(item)", "").ToString();

                    double totalItem = double.Parse(dtWeeklyAMC.Compute("sum(item)", "").ToString());
                    double totalAlert = double.Parse(dtWeeklyAMC.Compute("sum(alert)", "").ToString());
                    if (totalAlert != 0)
                    {
                        //cell.InnerHtml = "<a href='AMC_Detail.aspx?tab=3&pType=1&fromsys=&Date=" + weekid + "&Type=Dept;Alert&isAll=1&Site=" + site + "'>" + totalAlert + "</a>" + "/";
                        //cell.InnerHtml = "<a href='Micro_Summary_Data_Details.aspx?ReportType=S&pType=1&fromsys=&Date=" + weekid + "&Type=Dept;Alert&Rule=;&isAll=1&Site=" + site.Trim() + "'>" + totalAlert + "</a>" + "/";
                        cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=A&pType=1&fromsys=&Dept=&Date=" + weekid + "&Type=Dept;Alert&Rule=AMC;&isAll=0&Site=" + site.Trim() + "'>" + totalAlert + "</a>";
                    }
                    else
                    {
                        cell.InnerHtml = totalAlert + "/";
                    }
                    if (totalItem != 0)
                    {
                        //cell.InnerHtml += "<a href='AMC_Detail.aspx?tab=3&fromsys=&pType=1&Date=" + weekid + "&Type=Dept;All&Rule=" + sRule + "&isAll=1&Site=" + site + "'>" + totalItem + "</a>";
                        cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=A&pType=1&fromsys=&Dept=&Date=" + weekid + "&Type=Dept;All&Rule=AMC;&isAll=0&Site=" + site.Trim() + "'>" + totalItem + "</a>";
                    }
                    else
                    {
                        cell.InnerHtml += totalItem;
                    }

                    row.Cells.Add(cell);

                    double failRate = 0;
                    if (totalItem > 0)
                    {
                        failRate = Convert.ToDouble(totalAlert) / Convert.ToDouble(totalItem);
                    }
                    failRate = Math.Round(failRate * 100, 2);
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerText = failRate + "%";
                    row.Cells.Add(cell);

                }
                else
                {
                    row = new HtmlTableRow();
                    cell = new HtmlTableCell();
                    cell.ColSpan = dept.Rows.Count + 2;
                    cell.Align = "center";
                    cell.InnerText = "沒有資料";
                    row.Cells.Add(cell);
                    rtnHt.Rows.Add(row);
                }
                rtnHt.Rows.Add(row);
                row = new HtmlTableRow();
                cell = new HtmlTableCell();
                cell.Align = "center";
                cell.InnerText = "Remark";
                row.Cells.Add(cell);
                cell = new HtmlTableCell();
                cell.ColSpan = deptCount + 2;
                cell.InnerHtml = "1. 顏色說明: 紅色區塊表示OOC狀況, 黃色區塊表示Alert狀況<br>2. 分母數字: 當月各部門各系統Offline Chart總數量<br>3. 分子數字: 當月有發生 Alert/OOC 的 Chart 數量";
                row.Cells.Add(cell);
                rtnHt.Rows.Add(row);
            }
        }
        else
        {
            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.ColSpan = 5;
            cell.Align = "center";
            cell.InnerText = "沒有資料";
            row.Cells.Add(cell);
            rtnHt.Rows.Add(row);
        }

        #endregion
        return rtnHt;
    }


    public HtmlTable getMQRMonthHtmlTable(DataView dept, string year, string month, string site)
    {
        HtmlTable rtnHt = new HtmlTable();
        HtmlTableRow row = default(HtmlTableRow);
        HtmlTableCell cell = default(HtmlTableCell);
        HtmlTableCellCollection cellCollection = default(HtmlTableCellCollection);
        #region MQR Month
        string sDate = year + month;

        DataTable system = ksh.getMQRMonthSystem(sDate, site);
        rtnHt.Attributes.Add("style", "height: 20px; width: 100%;");
        rtnHt.Attributes.Add("class", "grida");
        rtnHt.CellPadding = 0;
        rtnHt.CellSpacing = 0;
        rtnHt.Attributes.Add("rules", "all");
        DataTable dtMQR = ksh.getSCADRow();

        //第一行
        row = new HtmlTableRow();
        cell = new HtmlTableCell();
        cell.Align = "center";
        cell.Attributes.Add("class", "gridhead");
        cell.InnerText = "Date";
        row.Cells.Add(cell);

        cell = new HtmlTableCell();
        cell.ColSpan = dept.Count + 2;
        cell.Align = "center";
        cell.Attributes.Add("class", "gridhead");
        cell.InnerText = "MQR Summary KPI";
        row.Cells.Add(cell);
        rtnHt.Rows.Add(row);

        if (dept.Count > 0)
        {
            HtmlTableCell tempCell = null;
            //第二行
            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.Align = "center";
            cell.InnerText = month + "/" + year;
            row.Cells.Add(cell);

            cell = new HtmlTableCell();
            cell.Align = "center";
            cell.ColSpan = dept.Count;
            cell.InnerText = "Department";
            row.Cells.Add(cell);
            tempCell = cell;

            cell = new HtmlTableCell();
            cell.Align = "center";
            cell.RowSpan = 2;
            cell.InnerText = "Total";
            row.Cells.Add(cell);

            cell = new HtmlTableCell();
            cell.Align = "center";
            cell.RowSpan = 2;
            cell.InnerText = "Fail Rate";
            row.Cells.Add(cell);
            rtnHt.Rows.Add(row);

            //加上第三行
            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.Align = "center";
            cell.InnerText = "KPI";
            row.Cells.Add(cell);

            string tempDept = "";
            int deptCount = 0;
            for (int i = 0; i < dept.Count; i++)
            {
                if (tempDept != dept[i]["DeptCode"].ToString())
                {
                    tempDept = dept[i]["DeptCode"].ToString();
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerHtml = "<font color=blue>" + dept[i]["DeptCode"] + "</font>";
                    row.Cells.Add(cell);
                    deptCount++;
                }
            }
            tempCell.ColSpan = deptCount;
            rtnHt.Rows.Add(row);

            //開始塞專案tag記錄
            if (system.Rows.Count != 0)
            {
                //拆出專案數目
                for (int i = 0; i < system.Rows.Count; i++)
                {
                    string sSystem = system.Rows[i]["System"].ToString();

                    DataView dv_Data = ksh.getMQRMonthData(year + month, site, sSystem).DefaultView;

                    double All_Alert = 0, All_Item = 0, All_OOC = 0;
                    All_Item = dv_Data.Count;
                    dv_Data.RowFilter = " alertcount > 0";
                    All_Alert = dv_Data.Count;
                    dv_Data.RowFilter = " ooccount > 0";
                    All_OOC = dv_Data.Count;

                    string Temp_Dept = "";
                    if (All_Item > 0)
                    {
                        row = new HtmlTableRow();
                        cell = new HtmlTableCell();
                        cell.Align = "center";
                        cell.InnerText = sSystem;
                        row.Cells.Add(cell);

                        //填入當天資料
                        for (int k1 = 0; k1 < dept.Count; k1++)
                        {
                            if (Temp_Dept != dept[k1]["DeptCode"].ToString())
                            {
                                Temp_Dept = dept[k1]["DeptCode"].ToString();


                                string alert = "0", item = "0", ooc = "0";
                                dv_Data.RowFilter = " department = '" + dept[k1]["dept_no"].ToString() + "'";
                                item = dv_Data.Count.ToString();
                                dv_Data.RowFilter = " department = '" + dept[k1]["dept_no"].ToString() + "' and alertcount >  0";
                                alert = dv_Data.Count.ToString();
                                dv_Data.RowFilter = " department = '" + dept[k1]["dept_no"].ToString() + "' and ooccount > 0";
                                ooc = dv_Data.Count.ToString();
                                cell = new HtmlTableCell();
                                cell.Align = "center";
                                if (Convert.ToDouble(ooc) > 0)
                                {
                                    cell.BgColor = "red";
                                    cell.Attributes.Add("style", "color:White");
                                }
                                else if (Convert.ToDouble(alert) > 0)
                                {
                                    cell.BgColor = "yellow";
                                }
                                if (alert == "0")
                                {
                                    cell.InnerText = alert + "/";
                                }
                                else
                                {
                                    cell.InnerText = "<a href='Micro_Summary_Data_Details.aspx?ReportType=Q&fromsys=&Dept=" + dept[k1]["dept_no"] + "&Date=" + sDate + "&Type=Dept;Alert&Rule=MQR;" + sSystem + "&Site=" + site + "'>" + alert + "</a>" + "/";
                                }
                                //如果有item 就要有超連結去看細項資料
                                //因為是從部門的item過去 所以 Type=Dept;All  表示要看部門的全部資料  
                                if (item == "0")
                                {
                                    cell.InnerText += item;
                                }
                                else
                                {

                                    cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=Q&fromsys=&Dept=" + dept[k1]["dept_no"] + "&Date=" + sDate + "&Type=Dept;All&Rule=MQR;" + sSystem + "&Site=" + site + "'>" + item + "</a>";
                                }
                                row.Cells.Add(cell);
                                DataRow rowMQR = dtMQR.NewRow();
                                rowMQR["deptcode"] = Temp_Dept;
                                rowMQR["alert"] = alert;
                                rowMQR["item"] = item;
                                dtMQR.Rows.Add(rowMQR);
                            }
                        }
                        cell = new HtmlTableCell();
                        cell.Align = "center";
                        #region 計算所有部門的資料
                        if (All_OOC > 0)
                        {
                            cell.BgColor = "red";
                        }
                        else if (All_Alert > 0)
                        {
                            cell.BgColor = "yellow";
                        }

                        //如果有alert 就要有超連結去看細項資料 
                        //因為是從total的alert過去 所以 Type=Total;Alert  表示要看total的資料 alert的  
                        if (All_Alert == 0)
                        {
                            cell.InnerText = All_Alert + "/";
                        }
                        else
                        {
                            cell.InnerHtml = "<a href='Micro_Summary_Data_Details.aspx?ReportType=Q&fromsys=&Date=" + sDate + "&Type=Total;Alert&Rule=MQR;" + sSystem + "&Site=" + site + "'>" + All_Alert + "</a>" + "/";
                        }
                        //如果有item 就要有超連結去看細項資料
                        //因為是從total的item過去 所以 Type=Total;All  表示要看total的全部資料  
                        if (All_Item == 0)
                        {
                            cell.InnerText += All_Item;
                        }
                        else
                        {
                            cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=Q&fromsys=&Date=" + sDate + "&Type=Total;All&Rule=MQR;" + sSystem + "&Site=" + site + "'>" + All_Item + "</a>";

                        }
                        row.Cells.Add(cell);
                        #endregion

                        #region 計算FailRate

                        double FailRate = 0;
                        if (All_Item > 0)
                        {
                            FailRate = Convert.ToDouble(All_Alert) / Convert.ToDouble(All_Item);
                        }
                        FailRate = Math.Round(FailRate * 100, 2);
                        cell = new HtmlTableCell();
                        cell.Align = "center";
                        cell.InnerText = FailRate + "%";
                        row.Cells.Add(cell);
                        rtnHt.Rows.Add(row);

                    }
                        #endregion

                }

                //合計
                int tds = dept.Count + 2;
                string tempCode = string.Empty;
                if (dtMQR.Rows.Count > 0)
                {
                    row = new HtmlTableRow();
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerText = "合計";
                    row.Cells.Add(cell);

                    for (int index = 0; index < dept.Count; index++)
                    {
                        if (tempCode != dept[index]["DeptCode"].ToString())
                        {
                            tempCode = dept[index]["DeptCode"].ToString();
                            cell = new HtmlTableCell();
                            cell.Align = "center";
                            //cell.InnerText = dtMQR.Compute("sum(alert) + '/' + sum(item)", "deptcode ='" + tempCode + "'").ToString();
                            string alertStr = dtMQR.Compute("sum(alert)", "deptcode ='" + tempCode + "'").ToString();
                            string itemStr = dtMQR.Compute("sum(item)", "deptcode ='" + tempCode + "'").ToString();
                            if (alertStr != "0")
                            {
                                cell.InnerHtml = "<a href='Micro_Summary_Data_Details.aspx?ReportType=Q&pType=&fromsys=&Dept=" + dept[index]["dept_no"].ToString() + "&Date=" + year + month + "&Type=Dept;Alert&Rule=MQR;&isAll=0&Site=" + site.Trim() + "'>" + alertStr + "</a>" + "/";
                            }
                            else
                            {
                                cell.InnerHtml = alertStr + "/";
                            }
                            if (itemStr != "0")
                            {
                                cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=Q&pType=&fromsys=&Dept=" + dept[index]["dept_no"].ToString() + "&Date=" + year + month + "&Type=Dept;All&Rule=MQR;&isAll=0&Site=" + site.Trim() + "'>" + itemStr + "</a>";
                            }
                            else
                            {
                                cell.InnerHtml += itemStr;
                            }

                            row.Cells.Add(cell);
                        }

                    }
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    //cell.InnerText = dtMQR.Compute("sum(alert) + '/' + sum(item)", "").ToString();


                    double totalItem = double.Parse(dtMQR.Compute("sum(item)", "").ToString());
                    double totalAlert = double.Parse(dtMQR.Compute("sum(alert)", "").ToString());
                    if (totalAlert != 0)
                    {
                        cell.InnerHtml = "<a href='Micro_Summary_Data_Details.aspx?ReportType=Q&pType=&fromsys=&Date=" + year + month + "&Type=Dept;Alert&Rule=MQR;&isAll=1&Site=" + site.Trim() + "'>" + totalAlert + "</a>" + "/";
                    }
                    else
                    {
                        cell.InnerHtml = totalAlert + "/";
                    }
                    if (totalItem != 0)
                    {
                        cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=Q&pType=&fromsys=&Date=" + year + month + "&Type=Dept;All&Rule=MQR;&isAll=1&Site=" + site.Trim() + "'>" + totalItem + "</a>";
                    }
                    else
                    {
                        cell.InnerHtml += totalItem;
                    }
                    row.Cells.Add(cell);

                    double failRate = 0;
                    if (totalItem > 0)
                    {
                        failRate = Convert.ToDouble(totalAlert) / Convert.ToDouble(totalItem);
                    }
                    failRate = Math.Round(failRate * 100, 2);
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerText = failRate + "%";
                    row.Cells.Add(cell);
                    rtnHt.Rows.Add(row);
                }
                row = new HtmlTableRow();
                cell = new HtmlTableCell();
                cell.Align = "center";
                cell.InnerText = "Remark";
                row.Cells.Add(cell);

                cell = new HtmlTableCell();
                cell.ColSpan = dept.Count + 2;
                cell.InnerHtml = "1. 顏色說明: 紅色區塊表示OOC狀況, 黃色區塊表示Alert狀況<br>2. 分母數字: 當月各部門各系統Offline Chart總數量<br>3. 分子數字: 當月有發生 Alert/OOC 的 Chart 數量";
                row.Cells.Add(cell);
                rtnHt.Rows.Add(row);
            }
            else
            {
                row = new HtmlTableRow();
                cell = new HtmlTableCell();
                cell.ColSpan = dept.Count + 2;
                cell.Align = "center";
                cell.InnerText = "沒有資料";
                row.Cells.Add(cell);
                rtnHt.Rows.Add(row);
            }
        }
        else
        {
            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.ColSpan = 5;
            cell.Align = "center";
            cell.InnerText = "沒有資料";
            row.Cells.Add(cell);
            rtnHt.Rows.Add(row);
        }

        #endregion

        return rtnHt;
    }

    public HtmlTable getMQRDayHtmlTable(string date, string date_old, string site)
    {
        HtmlTable rtnHt = new HtmlTable();
        HtmlTableRow row = default(HtmlTableRow);
        HtmlTableCell cell = default(HtmlTableCell);
        HtmlTableCellCollection cellCollection = default(HtmlTableCellCollection);

        #region MQR Daily_Report


        DataTable dept = ksh.getMQRDayDepartment(Convert.ToDateTime(date).ToString("yyyyMMdd"), site);
        DataTable system = ksh.getMQRDaySystem(Convert.ToDateTime(date).ToString("yyyyMMdd"), site);

        rtnHt.Height = "20px";
        rtnHt.Attributes.Add("style", "height: 20px; width: 100%;");
        rtnHt.Attributes.Add("class", "grida");
        rtnHt.CellSpacing = 0;
        rtnHt.CellPadding = 0;
        rtnHt.Attributes.Add("rules", "all");

        //第一行
        row = new HtmlTableRow();
        cell = new HtmlTableCell();
        cell.Align = "center";
        cell.Attributes.Add("class", "gridhead");
        cell.InnerText = "Date";
        row.Cells.Add(cell);

        cell = new HtmlTableCell();
        cell.ColSpan = dept.Rows.Count + 4;
        cell.Align = "center";
        cell.Attributes.Add("class", "gridhead");
        cell.InnerText = site + " MQR Readar system daily Summary";
        row.Cells.Add(cell);
        rtnHt.Rows.Add(row);

        //第二行
        row = new HtmlTableRow();
        cell = new HtmlTableCell();
        cell.Align = "center";
        cell.InnerText = date;
        row.Cells.Add(cell);
        HtmlTableCell tempCell = null;
        cell = new HtmlTableCell();
        cell.ColSpan = dept.Rows.Count;
        cell.Align = "center";
        cell.InnerText = "Department";
        row.Cells.Add(cell);
        tempCell = cell;

        cell = new HtmlTableCell();
        cell.Align = "center";
        cell.InnerText = date.Substring(5);
        cell.ColSpan = 2;
        row.Cells.Add(cell);

        cell = new HtmlTableCell();
        cell.Align = "center";
        cell.InnerText = date_old.Substring(5);
        row.Cells.Add(cell);
        cell.ColSpan = 2;
        rtnHt.Rows.Add(row);

        //加上第三行
        row = new HtmlTableRow();
        cell = new HtmlTableCell();
        cell.Align = "center";
        cell.InnerText = "KPI";
        row.Cells.Add(cell);

        DataTable dtDayMQR = ksh.getSCADRow();
        DataTable dtDayOldMQR = ksh.getSCADRow();
        //加上所有部門
        string tempDept = "";
        int deptCount = 0;
        for (int i = 0; i < dept.Rows.Count; i++)
        {
            if (tempDept != dept.Rows[i]["Department"].ToString())
            {
                tempDept = dept.Rows[i]["Department"].ToString();
                cell = new HtmlTableCell();
                cell.Align = "center";
                cell.InnerText = dept.Rows[i]["Department"].ToString();
                row.Cells.Add(cell);
                deptCount++;
            }
        }
        tempCell.ColSpan = deptCount;

        cell = new HtmlTableCell();
        cell.InnerText = "total";
        cell.Align = "center";
        row.Cells.Add(cell);

        cell = new HtmlTableCell();
        cell.InnerText = "Fail Rate";
        cell.Align = "center";
        row.Cells.Add(cell);

        cell = new HtmlTableCell();
        cell.InnerText = "total";
        cell.Align = "center";
        row.Cells.Add(cell);

        cell = new HtmlTableCell();
        cell.InnerText = "Fail Rate";
        cell.Align = "center";
        row.Cells.Add(cell);

        rtnHt.Rows.Add(row);

        //開始塞專案tag記錄
        if (system.Rows.Count != 0)
        {
            //拆出專案數目
            for (int i = 0; i < system.Rows.Count; i++)
            {
                string sRule = system.Rows[i]["System"].ToString();


                //專案名稱
                row = new HtmlTableRow();
                cell = new HtmlTableCell();
                cell.Align = "center";
                cell.InnerText = sRule;
                row.Cells.Add(cell);

                double All_Alert = 0, All_Item = 0, All_OOC = 0;
                string sOld_data = "";
                string[] sOld_data_D;
                DataView dv_Data = ksh.getMQRDayData(Convert.ToDateTime(date).ToString("yyyyMMdd"), site, sRule).DefaultView;

                All_Item = dv_Data.Count;
                dv_Data.RowFilter = " alert > 0";
                All_Alert = dv_Data.Count;
                dv_Data.RowFilter = " ooc > 0";
                All_OOC = dv_Data.Count;

                //根據部門找出專案裡面符合的項目
                tempDept = "";
                for (int k = 0; k < dept.Rows.Count; k++)
                {
                    if (tempDept != dept.Rows[k]["dept_no"].ToString())
                    {
                        tempDept = dept.Rows[k]["dept_no"].ToString();
                        string alert = "0", item = "0", ooc = "0";
                        //填入當天資料

                        dv_Data.RowFilter = " SECTCODE = '" + tempDept + "'";
                        item = dv_Data.Count.ToString();

                        dv_Data.RowFilter = " SECTCODE = '" + tempDept + "' and alert >  0";
                        alert = dv_Data.Count.ToString();

                        dv_Data.RowFilter = " SECTCODE = '" + tempDept + "' and ooc > 0";
                        ooc = dv_Data.Count.ToString();

                        cell = new HtmlTableCell();
                        cell.Align = "center";
                        if (Convert.ToDouble(ooc) > 0)
                        {
                            cell.BgColor = "red";
                        }
                        else if (Convert.ToDouble(alert) > 0)
                        {
                            cell.BgColor = "yellow";
                        }
                        #region 計算每個部門的資料
                        //如果有alert 就要有超連結去看細項資料 
                        //因為是從部門的alert過去 所以 Type=Dept;Alert  表示要看部門的資料 alert的  
                        if (alert == "0")
                        {
                            cell.InnerText = alert + "/";
                        }
                        else
                        {
                            cell.InnerHtml = "<a href='Micro_Summary_Data_Details.aspx?ReportType=Q&pType=0&fromsys=&Dept=" + tempDept + "&Date=" + date.Replace("-", "").Replace("/", "") + "&Type=Dept;Alert&Rule=MQR;" + sRule + "&Site=" + site + "'>" + alert + "</a>" + "/";
                        }
                        //如果有item 就要有超連結去看細項資料
                        //因為是從部門的item過去 所以 Type=Dept;All  表示要看部門的全部資料  
                        if (item == "0")
                        {
                            cell.InnerText += item;
                        }
                        else
                        {
                            cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=Q&pType=0&fromsys=&Dept=" + tempDept + "&Date=" + date.Replace("-", "").Replace("/", "") + "&Type=Dept;All&Rule=MQR;" + sRule + "&Site=" + site + "'>" + item + "</a>";
                        }
                        row.Cells.Add(cell);

                        DataRow rowMQR = dtDayMQR.NewRow();
                        rowMQR["deptcode"] = tempDept;
                        rowMQR["alert"] = alert;
                        rowMQR["item"] = item;
                        dtDayMQR.Rows.Add(rowMQR);
                        #endregion
                    }
                }

                #region 計算所有部門的資料
                cell = new HtmlTableCell();
                cell.Align = "center";
                if (All_OOC > 0)
                {
                    cell.BgColor = "red";
                }
                else if (All_Alert > 0)
                {
                    cell.BgColor = "yellow";
                }
                //如果有alert 就要有超連結去看細項資料 
                //因為是從total的alert過去 所以 Type=Total;Alert  表示要看total的資料 alert的  
                if (All_Alert == 0)
                {
                    cell.InnerText = All_Alert + "/";
                }
                else
                {
                    cell.InnerHtml = "<a href='Micro_Summary_Data_Details.aspx?ReportType=Q&pType=0&fromsys=&Dept=&Date=" + date.Replace("-", "").Replace("/", "") + "&Type=Total;Alert&Rule=MQR;" + sRule + "&Site=" + site + "'>" + All_Alert + "</a>" + "/";
                }
                //如果有item 就要有超連結去看細項資料
                //因為是從total的item過去 所以 Type=Total;All  表示要看total的全部資料  
                if (All_Item == 0)
                {
                    cell.InnerText += All_Item;
                }
                else
                {
                    cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=Q&pType=0&fromsys=&Dept=&Date=" + date.Replace("-", "").Replace("/", "") + "&Type=Total;All&Rule=MQR;" + sRule + "&Site=" + site + "'>" + All_Item + "</a>";
                }
                row.Cells.Add(cell);

                cell = new HtmlTableCell();
                cell.Align = "center";
                if (All_Item > 0)
                {
                    cell.InnerText = Math.Round(double.Parse(All_Alert.ToString()) / double.Parse(All_Item.ToString()) * 100, 2) + "%";
                }
                else
                {
                    cell.InnerText = "0%";
                }
                row.Cells.Add(cell);
                #endregion

                #region 計算所有部門昨天的資料
                //填入昨天資料
                cell = new HtmlTableCell();
                cell.Align = "center";
                sOld_data = GetMQR_Old_KPI_data(sRule, Convert.ToDateTime(date_old).ToString("yyyyMMdd"), site);
                sOld_data_D = sOld_data.Split(';');
                if (Convert.ToDouble(sOld_data_D[2]) > 0)
                {
                    cell.BgColor = "red";
                }
                else if (Convert.ToDouble(sOld_data_D[1]) > 0)
                {
                    cell.BgColor = "yellow";
                }
                //如果有alert 就要有超連結去看細項資料 
                //因為是從total的alert過去 所以 Type=Total;Alert  表示要看total的資料 alert的  
                if (sOld_data_D[1] == "0")
                {
                    cell.InnerText = sOld_data_D[1] + "/";
                }
                else
                {
                    cell.InnerHtml = "<a href='Micro_Summary_Data_Details.aspx?ReportType=Q&pType=0&fromsys=&Dept=&Date=" + date_old.Replace("-", "").Replace("/", "") + "&Type=Total;Alert&Rule=MQR;" + sRule + "&Site=" + site + "'>" + sOld_data_D[1] + "</a>" + "/";
                }
                //如果有item 就要有超連結去看細項資料
                //因為是從total的item過去 所以 Type=Total;All  表示要看total的全部資料  
                if (sOld_data_D[0] == "0")
                {
                    cell.InnerText += sOld_data_D[0];

                }
                else
                {
                    cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=Q&pType=0&fromsys=&Dept=&Date=" + date_old.Replace("-", "").Replace("/", "") + "&Type=Total;All&Rule=MQR;" + sRule + "&Site=" + site + "'>" + sOld_data_D[0] + "</a>";
                }
                row.Cells.Add(cell);

                DataRow rowOldMQR = dtDayOldMQR.NewRow();
                rowOldMQR["deptcode"] = sRule;
                rowOldMQR["alert"] = sOld_data_D[1];
                rowOldMQR["item"] = sOld_data_D[0];
                dtDayOldMQR.Rows.Add(rowOldMQR);

                cell = new HtmlTableCell();
                cell.Align = "center";
                if (sOld_data_D[0] != "0")
                {
                    cell.InnerText = Math.Round(double.Parse(sOld_data_D[1]) / double.Parse(sOld_data_D[0]) * 100, 2) + "%";
                }
                else
                {
                    cell.InnerText = "0%";
                }
                row.Cells.Add(cell);
                

                #endregion
                rtnHt.Rows.Add(row);
            }

            //合計
            if (dtDayMQR.Rows.Count > 0)
            {
                int tds = deptCount + 2;
                string tempCode = string.Empty;
                row = new HtmlTableRow();
                cell = new HtmlTableCell();
                cell.Align = "center";
                cell.InnerText = "合計";
                row.Cells.Add(cell);
                tempCode = "";
                for (int index = 0; index < dept.Rows.Count; index++)
                {
                    if (tempCode != dept.Rows[index]["dept_no"].ToString())
                    {
                        tempCode = dept.Rows[index]["dept_no"].ToString();
                        cell = new HtmlTableCell();
                        cell.Align = "center";
                        string alertStr = dtDayMQR.Compute("sum(alert)", "deptcode ='" + tempCode + "'").ToString();
                        string itemStr = dtDayMQR.Compute("sum(item)", "deptcode ='" + tempCode + "'").ToString();
                        if (alertStr != "0")
                        {
                            cell.InnerHtml = "<a href='Micro_Summary_Data_Details.aspx?ReportType=Q&pType=0&&fromsys=&Dept=" + tempCode + "&Date=" + date.Replace("-", "").Replace("/", "") + "&Type=Dept;Alert&Rule=MQR;&isAll=0&Site=" + site.Trim() + "'>" + alertStr + "</a>" + "/";
                        }
                        else
                        {
                            cell.InnerHtml = alertStr + "/";
                        }
                        if (itemStr != "0")
                        {
                            cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=Q&pType=0&&fromsys=&Dept=" + tempCode + "&Date=" + date.Replace("-", "").Replace("/", "") + "&Type=Dept;All&Rule=MQR;&isAll=0&Site=" + site.Trim() + "'>" + itemStr + "</a>";
                        }
                        else
                        {
                            cell.InnerHtml += itemStr;
                        }
                        row.Cells.Add(cell);
                    }

                }
                cell = new HtmlTableCell();
                cell.Align = "center";
                //cell.InnerText = dtWeeklyIMQR.Compute("sum(alert) + '/' + sum(item)", "").ToString();

                double totalItem = double.Parse(dtDayMQR.Compute("sum(item)", "").ToString());
                double totalAlert = double.Parse(dtDayMQR.Compute("sum(alert)", "").ToString());
                if (totalAlert != 0)
                {
                    cell.InnerHtml = "<a href='Micro_Summary_Data_Details.aspx?ReportType=Q&pType=0&fromsys=&Date=" + date.Replace("-", "").Replace("/", "") + "&Type=Dept;Alert&Rule=MQR;&isAll=1&Site=" + site.Trim() + "'>" + totalAlert + "</a>" + "/";
                }
                else
                {
                    cell.InnerHtml = totalAlert + "/";
                }
                if (totalItem != 0)
                {
                    cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=Q&pType=0&fromsys=&Date=" + date.Replace("-", "").Replace("/", "") + "&Type=Dept;All&Rule=MQR;&isAll=1&Site=" + site.Trim() + "'>" + totalItem + "</a>";
                }
                else
                {
                    cell.InnerHtml += totalItem;
                }
                row.Cells.Add(cell);

                double failRate = 0;
                if (totalItem > 0)
                {
                    failRate = Convert.ToDouble(totalAlert) / Convert.ToDouble(totalItem);
                }
                failRate = Math.Round(failRate * 100, 2);
                cell = new HtmlTableCell();
                cell.Align = "center";
                cell.InnerText = failRate + "%";
                row.Cells.Add(cell);


                if (dtDayOldMQR.Rows.Count > 0)
                {
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    //cell.InnerText = dtWeeklyIMQR.Compute("sum(alert) + '/' + sum(item)", "").ToString();

                    double totalItem_old = double.Parse(dtDayOldMQR.Compute("sum(item)", "").ToString());
                    double totalAlert_old = double.Parse(dtDayOldMQR.Compute("sum(alert)", "").ToString());
                    if (totalAlert != 0)
                    {
                        cell.InnerHtml = "<a href='Micro_Summary_Data_Details.aspx?ReportType=Q&pType=0&fromsys=&Date=" + date_old.Replace("-", "").Replace("/", "") + "&Type=Dept;Alert&Rule=MQR;&isAll=1&Site=" + site.Trim() + "'>" + totalAlert_old + "</a>" + "/";
                    }
                    else
                    {
                        cell.InnerHtml = totalAlert_old + "/";
                    }
                    if (totalItem != 0)
                    {
                        cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=Q&pType=0&fromsys=&Date=" + date_old.Replace("-", "").Replace("/", "") + "&Type=Dept;All&Rule=MQR;&isAll=1&Site=" + site.Trim() + "'>" + totalItem_old + "</a>";
                    }
                    else
                    {
                        cell.InnerHtml += totalItem_old;
                    }
                    row.Cells.Add(cell);

                    double failRate_old = 0;
                    if (totalItem > 0)
                    {
                        failRate_old = Convert.ToDouble(totalAlert_old) / Convert.ToDouble(totalItem_old);
                    }
                    failRate = Math.Round(failRate * 100, 2);
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerText = failRate_old + "%";
                    row.Cells.Add(cell);
                }
                else
                {
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerText = "0/0";
                    row.Cells.Add(cell);

                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerText = "0%";
                    row.Cells.Add(cell);
                }

                rtnHt.Rows.Add(row);
            }
            else
            {
                row = new HtmlTableRow();
                cell = new HtmlTableCell();
                cell.ColSpan = dept.Rows.Count + 5;
                cell.Align = "center";
                cell.InnerText = "沒有資料";
                row.Cells.Add(cell);
                rtnHt.Rows.Add(row);
            }

            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.Align = "center";
            cell.InnerText = "Remark";
            row.Cells.Add(cell);

            cell = new HtmlTableCell();
            cell.ColSpan = dept.Rows.Count + 2;
            cell.InnerHtml = "1. 顏色說明: 紅色區塊表示OOC狀況, 黃色區塊表示Alert狀況<br>2. 分母數字: 當日有量測資料的機台x測項總數量<br>3. 分子數字: 當日量測有發生Alert/OOC的機台x測項數量";
            row.Cells.Add(cell);
            rtnHt.Rows.Add(row);
        }
        else
        {
            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.Align = "center";
            cell.ColSpan = dept.Rows.Count + 3;
            cell.InnerText = "沒有資料";
            row.Cells.Add(cell);
            rtnHt.Rows.Add(row);
        }
        #endregion

        return rtnHt;
    }

    public HtmlTable getMQRWeeklyHtmlTable(string weekNo, string year, string site)
    {
        HtmlTable rtnHt = new HtmlTable();
        HtmlTableRow row = default(HtmlTableRow);
        HtmlTableCell cell = default(HtmlTableCell);
        HtmlTableCellCollection cellCollection = default(HtmlTableCellCollection);
        #region MQR Weekly_Report

        string weekid = year + weekNo.Substring(2);
        DataTable system = ksh.getMQRWeeklySystem(weekid, site);
        DataTable dept = ksh.getMQRWeeklyDepartment(weekid, site);

        rtnHt.Height = "20px";
        rtnHt.Attributes.Add("style", "height: 20px; width: 100%;");
        rtnHt.Attributes.Add("class", "grida");
        rtnHt.CellSpacing = 0;
        rtnHt.CellPadding = 0;
        rtnHt.Attributes.Add("rules", "all");

        //第一行
        row = new HtmlTableRow();
        cell = new HtmlTableCell();
        cell.Align = "center";
        cell.ColSpan = dept.Rows.Count + 3;
        cell.Attributes.Add("class", "gridhead");
        cell.InnerText = site + " MQR Radar System Weekly Summary";
        row.Cells.Add(cell);
        rtnHt.Rows.Add(row);
        if (dept.Rows.Count > 0)
        {
            HtmlTableCell tempCell = null;
            //第二行
            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.Align = "center";
            cell.InnerText = "Date";
            row.Cells.Add(cell);

            cell = new HtmlTableCell();
            cell.ColSpan = dept.Rows.Count;
            cell.Align = "center";
            cell.InnerText = "Department";
            row.Cells.Add(cell);
            tempCell = cell;

            cell = new HtmlTableCell();
            cell.RowSpan = 2;
            cell.Align = "center";
            cell.InnerText = "Total";
            row.Cells.Add(cell);

            cell = new HtmlTableCell();
            cell.RowSpan = 2;
            cell.Align = "center";
            cell.InnerText = "Fail Rate";
            row.Cells.Add(cell);
            rtnHt.Rows.Add(row);

            //加上第三行
            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.Align = "center";
            cell.InnerText = weekNo;
            row.Cells.Add(cell);

            string temp = "";
            int deptCount = 0;
            for (int i = 0; i < dept.Rows.Count; i++)
            {
                if (temp != dept.Rows[i]["Department"].ToString())
                {
                    temp = dept.Rows[i]["Department"].ToString();
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerHtml = "<font color=blue>" + dept.Rows[i]["Department"] + "</font>";
                    row.Cells.Add(cell);
                    deptCount++;
                }

            }
            tempCell.ColSpan = deptCount;
            rtnHt.Rows.Add(row);

            DataTable dtWeeklyMQR = ksh.getSCADRow();
            //開始塞專案tag記錄
            if (system.Rows.Count != 0)
            {
                //拆出專案數目
                for (int i = 0; i < system.Rows.Count; i++)
                {
                    string sRule = system.Rows[i]["System"].ToString();
                    //專案名稱
                    row = new HtmlTableRow();
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerText = sRule;
                    row.Cells.Add(cell);


                    DataView dv_Data = ksh.getMQRWeeklyData(weekid, sRule, site).DefaultView;

                    double All_Alert = 0,
                       All_Item = 0,
                       All_OOC = 0;
                    All_Item = dv_Data.Count;
                    dv_Data.RowFilter = " alert > 0";
                    All_Alert = dv_Data.Count;
                    dv_Data.RowFilter = " ooc > 0";
                    All_OOC = dv_Data.Count;

                    //根據部門找出專案裡面符合的項目
                    temp = "";
                    for (int k = 0; k < dept.Rows.Count; k++)
                    {
                        if (temp != dept.Rows[k]["dept_no"].ToString())
                        {
                            temp = dept.Rows[k]["dept_no"].ToString();
                            string alert = "0", item = "0", ooc = "0";

                            dv_Data.RowFilter = " SECTCODE='" + temp + "' ";
                            item = dv_Data.Count.ToString();

                            dv_Data.RowFilter = " SECTCODE='" + temp + "' and alert >  0";
                            alert = dv_Data.Count.ToString();

                            dv_Data.RowFilter = " SECTCODE='" + temp + "' and ooc > 0";
                            ooc = dv_Data.Count.ToString();

                            cell = new HtmlTableCell();
                            cell.Align = "center";

                            if (Convert.ToDouble(ooc) > 0)
                            {
                                cell.BgColor = "red";
                            }
                            else if (Convert.ToDouble(alert) > 0)
                            {
                                cell.BgColor = "yellow";
                            }

                            if (alert == "0")
                            {
                                cell.InnerText = alert + "/";
                            }
                            else
                            {
                                cell.InnerHtml = "<a href='Micro_Summary_Data_Details.aspx?ReportType=Q&pType=1&fromsys=&Dept=" + temp + "&Date=" + weekid + "&Type=Dept;Alert&Rule=MQR;" + sRule + "&Site=" + site + "'>" + alert + "</a>" + "/";

                            }
                            //如果有item 就要有超連結去看細項資料
                            //因為是從部門的item過去 所以 Type=Dept;All  表示要看部門的全部資料  
                            if (item == "0")
                            {
                                cell.InnerText += item;
                            }
                            else
                            {
                                cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=Q&pType=1&fromsys=&Dept=" + temp + "&Date=" + weekid + "&Type=Dept;All&Rule=MQR;" + sRule + "&Site=" + site + "'>" + item + "</a>";
                            }
                            row.Cells.Add(cell);
                            DataRow rowMQR = dtWeeklyMQR.NewRow();
                            rowMQR["deptcode"] = temp;
                            rowMQR["alert"] = alert;
                            rowMQR["item"] = item;
                            dtWeeklyMQR.Rows.Add(rowMQR);
                        }
                    }
                    #region 計算所有部門的資料
                    List<string> lstTotal = new List<string>();
                    cell = new HtmlTableCell();
                    if (All_OOC > 0)
                    {
                        cell.BgColor = "red";

                    }
                    else if (All_Alert > 0)
                    {
                        cell.BgColor = "yellow";

                    }

                    //如果有alert 就要有超連結去看細項資料 
                    //因為是從total的alert過去 所以 Type=Total;Alert  表示要看total的資料 alert的  
                    cell.Align = "center";
                    if (All_Alert == 0)
                    {
                        cell.InnerText = All_Alert + "/";
                    }
                    else
                    {
                        cell.InnerHtml = "<a href='Micro_Summary_Data_Details.aspx?ReportType=Q&pType=1&fromsys=&Date=" + year + weekNo.Substring(2) + "&Type=Total;Alert&Rule=MQR;" + sRule + "&Site=" + site + "'>" + All_Alert + "</a>" + "/";
                    }
                    //如果有item 就要有超連結去看細項資料
                    //因為是從total的item過去 所以 Type=Total;All  表示要看total的全部資料  
                    if (All_Item == 0)
                    {
                        cell.InnerText += All_Item;
                    }
                    else
                    {
                        cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=Q&pType=1&fromsys=&Date=" + year + weekNo.Substring(2) + "&Type=Total;All&Rule=MQR;" + sRule + "&Site=" + site + "'>" + All_Item + "</a>";
                    }
                    row.Cells.Add(cell);
                    lstTotal.Add(All_Alert + "," + All_Item);
                    #endregion

                    #region 計算FailRate

                    double FailRate = 0;
                    if (All_Item > 0)
                    {
                        FailRate = Convert.ToDouble(All_Alert) / Convert.ToDouble(All_Item);
                    }
                    FailRate = Math.Round(FailRate * 100, 2);
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerText = FailRate + "%";
                    row.Cells.Add(cell);
                    rtnHt.Rows.Add(row);
                }

                    #endregion


            }
            //合計
            if (dtWeeklyMQR.Rows.Count > 0)
            {
                int tds = deptCount + 2;
                string tempCode = string.Empty;
                row = new HtmlTableRow();
                cell = new HtmlTableCell();
                cell.Align = "center";
                cell.InnerText = "合計";
                row.Cells.Add(cell);
                tempCode = "";
                for (int index = 0; index < dept.Rows.Count; index++)
                {
                    if (tempCode != dept.Rows[index]["dept_no"].ToString())
                    {
                        tempCode = dept.Rows[index]["dept_no"].ToString();
                        cell = new HtmlTableCell();
                        cell.Align = "center";
                        //cell.InnerText = dtWeeklyMQR.Compute("sum(alert) + '/' + sum(item)", "deptcode ='" + tempCode + "'").ToString();
                        string alertStr = dtWeeklyMQR.Compute("sum(alert)", "deptcode ='" + tempCode + "'").ToString();
                        string itemStr = dtWeeklyMQR.Compute("sum(item)", "deptcode ='" + tempCode + "'").ToString();
                        if (alertStr != "0")
                        {
                            cell.InnerHtml = "<a href='Micro_Summary_Data_Details.aspx?ReportType=Q&pType=1&&fromsys=&Dept=" + tempCode + "&Date=" + weekid + "&Type=Dept;Alert&Rule=MQR;&isAll=0&Site=" + site.Trim() + "'>" + alertStr + "</a>" + "/";
                        }
                        else
                        {
                            cell.InnerHtml = alertStr + "/";
                        }
                        if (itemStr != "0")
                        {
                            cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=Q&pType=1&&fromsys=&Dept=" + tempCode + "&Date=" + weekid + "&Type=Dept;All&Rule=MQR;&isAll=0&Site=" + site.Trim() + "'>" + itemStr + "</a>";
                        }
                        else
                        {
                            cell.InnerHtml += itemStr;
                        }
                        row.Cells.Add(cell);
                    }

                }
                cell = new HtmlTableCell();
                cell.Align = "center";
                //cell.InnerText = dtWeeklyMQR.Compute("sum(alert) + '/' + sum(item)", "").ToString();

                double totalItem = double.Parse(dtWeeklyMQR.Compute("sum(item)", "").ToString());
                double totalAlert = double.Parse(dtWeeklyMQR.Compute("sum(alert)", "").ToString());

                if (totalAlert != 0)
                {
                    cell.InnerHtml = "<a href='Micro_Summary_Data_Details.aspx?ReportType=Q&pType=1&fromsys=&Date=" + weekid + "&Type=Dept;Alert&Rule=MQR;&isAll=1&Site=" + site.Trim() + "'>" + totalAlert + "</a>" + "/";
                }
                else
                {
                    cell.InnerHtml = totalAlert + "/";
                }
                if (totalItem != 0)
                {
                    cell.InnerHtml += "<a href='Micro_Summary_Data_Details.aspx?ReportType=Q&pType=1&fromsys=&Date=" + weekid + "&Type=Dept;All&Rule=MQR;&isAll=1&Site=" + site.Trim() + "'>" + totalItem + "</a>";
                }
                else
                {
                    cell.InnerHtml += totalItem;
                }
                row.Cells.Add(cell);

                double failRate = 0;
                if (totalItem > 0)
                {
                    failRate = Convert.ToDouble(totalAlert) / Convert.ToDouble(totalItem);
                }
                failRate = Math.Round(failRate * 100, 2);
                cell = new HtmlTableCell();
                cell.Align = "center";
                cell.InnerText = failRate + "%";
                row.Cells.Add(cell);

            }
            else
            {
                row = new HtmlTableRow();
                cell = new HtmlTableCell();
                cell.ColSpan = dept.Rows.Count + 2;
                cell.Align = "center";
                cell.InnerText = "沒有資料";
                row.Cells.Add(cell);
                rtnHt.Rows.Add(row);
            }
            rtnHt.Rows.Add(row);
            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.Align = "center";
            cell.InnerText = "Remark";
            row.Cells.Add(cell);
            cell = new HtmlTableCell();
            cell.ColSpan = deptCount + 2;
            cell.InnerHtml = "1. 顏色說明: 紅色區塊表示OOC狀況, 黃色區塊表示Alert狀況<br>2. 分母數字: 當月各部門各系統Offline Chart總數量<br>3. 分子數字: 當月有發生 Alert/OOC 的 Chart 數量";
            row.Cells.Add(cell);
            rtnHt.Rows.Add(row);
        }

        else
        {
            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.ColSpan = 5;
            cell.Align = "center";
            cell.InnerText = "沒有資料";
            row.Cells.Add(cell);
            rtnHt.Rows.Add(row);
        }
        #endregion
        return rtnHt;
    }


    public HtmlTable getIMQRMonthHtmlTable(DataView dept, DataTable system, string year, string month, string site)
    {
        HtmlTable rtnHtmlTable = new HtmlTable();
        HtmlTableRow row = default(HtmlTableRow);
        HtmlTableCell cell = default(HtmlTableCell);
        HtmlTableCellCollection cellCollection = default(HtmlTableCellCollection);
        //dept.RowFilter = "DataSource = 'I'  and MainType<>''";

        rtnHtmlTable.Attributes.Add("style", "height: 20px; width: 100%;");
        rtnHtmlTable.Attributes.Add("class", "grida");
        rtnHtmlTable.CellPadding = 0;
        rtnHtmlTable.CellSpacing = 0;
        rtnHtmlTable.Attributes.Add("rules", "all");

        //第一行
        row = new HtmlTableRow();
        cell = new HtmlTableCell();
        cell.Align = "center";
        cell.Attributes.Add("class", "gridhead");
        cell.InnerText = "Date";
        row.Cells.Add(cell);

        HtmlTableCell tempCell = null;
        cell = new HtmlTableCell();
        cell.ColSpan = dept.Count + 2;
        cell.Align = "center";
        cell.Attributes.Add("class", "gridhead");
        cell.InnerText = "IMQR ECOA Summary KPI";
        row.Cells.Add(cell);

        rtnHtmlTable.Rows.Add(row);


        if (dept.Count > 0)
        {
            //第二行
            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.Align = "center";
            cell.InnerText = month + "/" + year;
            row.Cells.Add(cell);

            cell = new HtmlTableCell();
            cell.ColSpan = dept.Count;
            cell.Align = "center";
            cell.InnerText = "Department";
            row.Cells.Add(cell);
            tempCell = cell;

            cell = new HtmlTableCell();
            cell.RowSpan = 2;
            cell.Align = "center";
            cell.InnerText = "Total";
            row.Cells.Add(cell);

            cell = new HtmlTableCell();
            cell.RowSpan = 2;
            cell.Align = "center";
            cell.InnerText = "Fail Rate";
            row.Cells.Add(cell);
            rtnHtmlTable.Rows.Add(row);


            //加上第三行
            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.Align = "center";
            cell.InnerText = "KPI";
            row.Cells.Add(cell);

            //加上SCAD部門
            string deptTemp = "";
            int deptCount = 0;
            for (int i = 0; i < dept.Count; i++)
            {
                if (deptTemp != dept[i]["DeptCode"].ToString())
                {
                    deptTemp = dept[i]["DeptCode"].ToString();
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerHtml = "<font color=blue>" + dept[i]["DeptCode"] + "</font>";
                    row.Cells.Add(cell);
                    deptCount++;
                }

            }
            rtnHtmlTable.Rows.Add(row);
            tempCell.ColSpan = deptCount;

            DataTable dtSCAD = ksh.getSCADRow();
            //開始塞專案tag記錄
            if (system.Rows.Count != 0)
            {
                //拆出專案數目
                for (int i = 0; i < system.Rows.Count; i++)
                {
                    string sSystem = system.Rows[i]["system"].ToString();

                    DataView dv_Data = ksh.getIMQRMonthData(year, month, site, sSystem).DefaultView;

                    double All_Alert = 0,
                        All_Item = 0,
                        All_OOC = 0;
                    All_Item = dv_Data.Count;
                    dv_Data.RowFilter = " alertcount > 0";
                    All_Alert = dv_Data.Count;
                    dv_Data.RowFilter = " ooccount > 0";
                    All_OOC = dv_Data.Count;

                    string Temp_Dept = "";
                    if (All_Item > 0)
                    {
                        row = new HtmlTableRow();
                        cell = new HtmlTableCell();
                        cell.Align = "center";
                        cell.InnerText = sSystem;
                        row.Cells.Add(cell);
                        //填入當天資料
                        for (int k1 = 0; k1 < dept.Count; k1++)
                        {
                            if (Temp_Dept != dept[k1]["dept_no"].ToString())
                            {
                                Temp_Dept = dept[k1]["dept_no"].ToString();


                                string alert = "0", item = "0", ooc = "0";
                                dv_Data.RowFilter = " department = '" + dept[k1]["dept_no"].ToString() + "'";
                                item = dv_Data.Count.ToString();
                                dv_Data.RowFilter = " department = '" + dept[k1]["dept_no"].ToString() + "' and alertcount >  0";
                                alert = dv_Data.Count.ToString();
                                dv_Data.RowFilter = " department = '" + dept[k1]["dept_no"].ToString() + "' and ooccount > 0";
                                ooc = dv_Data.Count.ToString();
                                cell = new HtmlTableCell();
                                cell.Align = "center";
                                if (Convert.ToDouble(ooc) > 0)
                                {
                                    cell.BgColor = "red";
                                    cell.Attributes.Add("style", "color:White");
                                }
                                else if (Convert.ToDouble(alert) > 0)
                                {
                                    cell.BgColor = "yellow";
                                }
                                if (alert == "0")
                                {
                                    cell.InnerText = alert + "/";
                                }
                                else
                                {
                                    cell.InnerHtml = "<a href='IMQRMicro_Summary_Data_Details.aspx?ReportType=S&fromsys=&Dept=" + dept[k1]["dept_no"].ToString().Trim() + "&Date=" + year + month + "&Type=Dept;Alert&Rule=IMQR;" + sSystem.Trim() + "&Site=" + site.Trim() + "'>" + alert + "</a>" + "/";

                                }
                                //如果有item 就要有超連結去看細項資料
                                //因為是從部門的item過去 所以 Type=Dept;All  表示要看部門的全部資料  
                                if (item == "0")
                                {
                                    cell.InnerText += item;
                                }
                                else
                                {
                                    cell.InnerHtml += "<a href='IMQRMicro_Summary_Data_Details.aspx?ReportType=S&fromsys=&Dept=" + dept[k1]["dept_no"].ToString().Trim() + "&Date=" + year + month + "&Type=Dept;All&Rule=IMQR;" + sSystem.Trim() + "&Site=" + site.Trim() + "'>" + item + "</a>";

                                }
                                row.Cells.Add(cell);
                                DataRow rowSCAD = dtSCAD.NewRow();
                                rowSCAD["deptcode"] = Temp_Dept;
                                rowSCAD["alert"] = alert;
                                rowSCAD["item"] = item;
                                dtSCAD.Rows.Add(rowSCAD);
                            }
                        }

                        #region 計算所有部門的資料
                        List<string> lstTotal = new List<string>();
                        cell = new HtmlTableCell();
                        if (All_OOC > 0)
                        {
                            cell.BgColor = "red";

                        }
                        else if (All_Alert > 0)
                        {
                            cell.BgColor = "yellow";

                        }

                        //如果有alert 就要有超連結去看細項資料 
                        //因為是從total的alert過去 所以 Type=Total;Alert  表示要看total的資料 alert的  
                        cell.Align = "center";
                        if (All_Alert == 0)
                        {
                            cell.InnerText = All_Alert + "/";
                        }
                        else
                        {
                            cell.InnerHtml = "<a href='IMQRMicro_Summary_Data_Details.aspx?ReportType=S&fromsys=&Date=" + year + month + "&Type=Total;Alert&Rule=IMQR;" + sSystem + "&Site=" + site + "'>" + All_Alert + "</a>" + "/";
                        }
                        //如果有item 就要有超連結去看細項資料
                        //因為是從total的item過去 所以 Type=Total;All  表示要看total的全部資料  
                        if (All_Item == 0)
                        {
                            cell.InnerText += All_Item;
                        }
                        else
                        {
                            cell.InnerHtml += "<a href='IMQRMicro_Summary_Data_Details.aspx?ReportType=S&fromsys=&Date=" + year + month + "&Type=Total;All&Rule=IMQR;" + sSystem + "&Site=" + site + "'>" + All_Item + "</a>";
                        }
                        row.Cells.Add(cell);
                        lstTotal.Add(All_Alert + "," + All_Item);
                        #endregion

                        #region 計算FailRate

                        double FailRate = 0;
                        if (All_Item > 0)
                        {
                            FailRate = Convert.ToDouble(All_Alert) / Convert.ToDouble(All_Item);
                        }
                        FailRate = Math.Round(FailRate * 100, 2);
                        cell = new HtmlTableCell();
                        cell.Align = "center";
                        cell.InnerText = FailRate + "%";
                        row.Cells.Add(cell);
                    }
                    rtnHtmlTable.Rows.Add(row);

                        #endregion

                }
                //合計
                if (dtSCAD.Rows.Count > 0)
                {
                    int tds = dept.Count + 2;
                    string tempCode = string.Empty;
                    row = new HtmlTableRow();
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerText = "合計";
                    row.Cells.Add(cell);

                    for (int index = 0; index < dept.Count; index++)
                    {
                        if (tempCode != dept[index]["dept_no"].ToString())
                        {
                            tempCode = dept[index]["dept_no"].ToString();
                            cell = new HtmlTableCell();
                            cell.Align = "center";
                            string alertStr = dtSCAD.Compute("sum(alert)", "deptcode ='" + tempCode + "'").ToString();
                            string itemStr = dtSCAD.Compute("sum(item)", "deptcode ='" + tempCode + "'").ToString();
                            if (alertStr != "0")
                            {
                                cell.InnerHtml = "<a href='IMQRMicro_Summary_Data_Details.aspx?ReportType=S&fromsys=&Dept=" + tempCode + "&Date=" + year + month + "&Type=Dept;Alert&Rule=IMQR;&isAll=0&Site=" + site.Trim() + "'>" + alertStr + "</a>" + "/";
                            }
                            else
                            {
                                cell.InnerHtml = alertStr + "/";
                            }
                            if (itemStr != "0")
                            {
                                cell.InnerHtml += "<a href='IMQRMicro_Summary_Data_Details.aspx?ReportType=S&fromsys=&Dept=" + tempCode + "&Date=" + year + month + "&Type=Dept;All&Rule=IMQR;&isAll=0&Site=" + site.Trim() + "'>" + itemStr + "</a>";
                            }
                            else
                            {
                                cell.InnerHtml += itemStr;
                            }

                            row.Cells.Add(cell);
                        }

                    }
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    //cell.InnerText = dtSCAD.Compute("sum(alert) + '/' + sum(item)", "").ToString();

                    double totalItem = double.Parse(dtSCAD.Compute("sum(item)", "").ToString());
                    double totalAlert = double.Parse(dtSCAD.Compute("sum(alert)", "").ToString());

                    if (totalAlert != 0)
                    {
                        cell.InnerHtml = "<a href='IMQRMicro_Summary_Data_Details.aspx?ReportType=S&fromsys=&Date=" + year + month + "&Type=Dept;Alert&Rule=IMQR;&isAll=1&Site=" + site.Trim() + "'>" + totalAlert + "</a>" + "/";
                    }
                    else
                    {
                        cell.InnerHtml = totalAlert + "/";
                    }
                    if (totalItem != 0)
                    {
                        cell.InnerHtml += "<a href='IMQRMicro_Summary_Data_Details.aspx?ReportType=S&fromsys=&Date=" + year + month + "&Type=Dept;All&Rule=IMQR;&isAll=1&Site=" + site.Trim() + "'>" + totalItem + "</a>";
                    }
                    else
                    {
                        cell.InnerHtml += totalItem;
                    }

                    row.Cells.Add(cell);
                    double failRate = 0;
                    if (totalItem > 0)
                    {
                        failRate = Convert.ToDouble(totalAlert) / Convert.ToDouble(totalItem);
                    }
                    failRate = Math.Round(failRate * 100, 2);
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerText = failRate + "%";
                    row.Cells.Add(cell);

                }
                rtnHtmlTable.Rows.Add(row);
                row = new HtmlTableRow();
                cell = new HtmlTableCell();
                cell.Align = "center";
                cell.InnerText = "Remark";
                row.Cells.Add(cell);

                cell = new HtmlTableCell();
                cell.ColSpan = dept.Count + 2;
                cell.InnerHtml = "1. 顏色說明: 紅色區塊表示OOC狀況, 黃色區塊表示Alert狀況<br>2. 分母數字: 當月各部門各系統Offline Chart總數量<br>3. 分子數字: 當月有發生 Alert/OOC 的 Chart 數量";
                row.Cells.Add(cell);
                rtnHtmlTable.Rows.Add(row);

            }
            else
            {
                row = new HtmlTableRow();
                cell = new HtmlTableCell();
                cell.ColSpan = dept.Count + 2;
                cell.Align = "center";
                cell.InnerText = "沒有資料";
                row.Cells.Add(cell);
                rtnHtmlTable.Rows.Add(row);
            }
        }
        else
        {
            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.ColSpan = 5;
            cell.Align = "center";
            cell.InnerText = "沒有資料";
            row.Cells.Add(cell);
            rtnHtmlTable.Rows.Add(row);
        }

        return rtnHtmlTable;
    }

    public HtmlTable getIMQRDayHtmlTable(string date, string date_old, string site)
    {
        HtmlTable rtnHt = new HtmlTable();
        HtmlTableRow row = default(HtmlTableRow);
        HtmlTableCell cell = default(HtmlTableCell);
        HtmlTableCellCollection cellCollection = default(HtmlTableCellCollection);
        #region SCAD Daily

        DataTable dept = ksh.getIMQRDayDepartment(date, site);

        DataTable system = ksh.getIMQRDaySystem(date, site);
        rtnHt.Height = "20px";
        rtnHt.Attributes.Add("style", "height: 20px; width: 100%;");
        rtnHt.Attributes.Add("class", "grida");
        rtnHt.CellSpacing = 0;
        rtnHt.CellPadding = 0;
        rtnHt.Attributes.Add("rules", "all");

        //第一行
        row = new HtmlTableRow();
        cell = new HtmlTableCell();
        cell.Align = "center";
        cell.Attributes.Add("class", "gridhead");
        cell.InnerText = "Date";
        row.Cells.Add(cell);

        cell = new HtmlTableCell();
        cell.ColSpan = dept.Rows.Count + 4;
        cell.Align = "center";
        cell.Attributes.Add("class", "gridhead");
        cell.InnerText = site + " IMQR ECOA system daily Summary";
        row.Cells.Add(cell);
        rtnHt.Rows.Add(row);

        //第二行
        row = new HtmlTableRow();
        cell = new HtmlTableCell();
        cell.Align = "center";
        cell.InnerText = date;
        row.Cells.Add(cell);

        HtmlTableCell tempCell = null;
        cell = new HtmlTableCell();
        cell.ColSpan = dept.Rows.Count;
        cell.Align = "center";
        cell.InnerText = "Department";
        row.Cells.Add(cell);
        tempCell = cell;

        cell = new HtmlTableCell();
        cell.Align = "center";
        cell.InnerText = date.Substring(5);
        cell.ColSpan = 2;
        row.Cells.Add(cell);

        cell = new HtmlTableCell();
        cell.Align = "center";
        cell.InnerText = date_old.Substring(5);
        row.Cells.Add(cell);
        cell.ColSpan = 2;


        rtnHt.Rows.Add(row);

        //加上第三行
        row = new HtmlTableRow();
        cell = new HtmlTableCell();
        cell.Align = "center";
        cell.InnerText = "KPI";
        row.Cells.Add(cell);

        //加上所有部門
        string deptTemp = "";
        int deptCount = 0;
        foreach (DataRow each in dept.Rows)
        {
            if (deptTemp != each["Department"].ToString())
            {
                deptTemp = each["Department"].ToString();
                cell = new HtmlTableCell();
                cell.Align = "center";
                cell.InnerText = each["Department"].ToString();
                row.Cells.Add(cell);
                deptCount++;
            }
        }
        tempCell.ColSpan = deptCount;

        cell = new HtmlTableCell();
        cell.InnerText = "total";
        cell.Align = "center";
        row.Cells.Add(cell);

        cell = new HtmlTableCell();
        cell.InnerText = "Fail Rate";
        cell.Align = "center";
        row.Cells.Add(cell);

        cell = new HtmlTableCell();
        cell.InnerText = "total";
        cell.Align = "center";
        row.Cells.Add(cell);

        cell = new HtmlTableCell();
        cell.InnerText = "Fail Rate";
        cell.Align = "center";
        row.Cells.Add(cell);

        rtnHt.Rows.Add(row);


        DataTable dtDayIMQR = ksh.getSCADRow();
        DataTable dtDayOldIMQR = ksh.getSCADRow();
        //開始塞專案tag記錄
        if (system.Rows.Count != 0)
        {
            //拆出專案數目
            for (int i = 0; i < system.Rows.Count; i++)
            {
                string sRule = system.Rows[i]["system"].ToString(); ;


                //專案名稱
                row = new HtmlTableRow();
                cell = new HtmlTableCell();
                cell.Align = "center";
                cell.InnerText = sRule;
                row.Cells.Add(cell);



                double All_Alert = 0, All_Item = 0, All_OOC = 0;
                string sOld_data = "";
                string[] sOld_data_D;
                DataView dv_Data = ksh.getIMQRDayData(sRule, date, site).DefaultView;

                All_Item = dv_Data.Count;
                dv_Data.RowFilter = " alert > 0";
                All_Alert = dv_Data.Count;
                dv_Data.RowFilter = " ooc > 0";
                All_OOC = dv_Data.Count;
                deptTemp = "";
                //根據部門找出專案裡面符合的項目
                for (int k = 0; k < dept.Rows.Count; k++)
                {

                    if (deptTemp != dept.Rows[k]["dept_no"].ToString())
                    {
                        deptTemp = dept.Rows[k]["dept_no"].ToString();
                        string alert = "0", item = "0", ooc = "0";
                        //填入當天資料



                        dv_Data.RowFilter = " SECTCODE = '" + (dept.Rows.Count == 0 ? "" : dept.Rows[k]["dept_no"].ToString()) + "'";
                        item = dv_Data.Count.ToString();

                        dv_Data.RowFilter = " SECTCODE = '" + (dept.Rows.Count == 0 ? "" : dept.Rows[k]["dept_no"].ToString()) + "' and alert >  0";
                        alert = dv_Data.Count.ToString();

                        dv_Data.RowFilter = " SECTCODE = '" + (dept.Rows.Count == 0 ? "" : dept.Rows[k]["dept_no"].ToString()) + "' and ooc > 0";
                        ooc = dv_Data.Count.ToString();

                        cell = new HtmlTableCell();
                        if (Convert.ToDouble(ooc) > 0)
                        {
                            cell.BgColor = "red";
                        }
                        else if (Convert.ToDouble(alert) > 0)
                        {
                            cell.BgColor = "yellow";
                        }
                        cell.Align = "center";
                        #region 計算每個部門的資料
                        //如果有alert 就要有超連結去看細項資料 
                        //因為是從部門的alert過去 所以 Type=Dept;Alert  表示要看部門的資料 alert的  
                        if (alert == "0")
                        {
                            cell.InnerText = alert + "/";
                        }
                        else
                        {
                            cell.InnerHtml = "<a href='IMQRMicro_Summary_Data_Details.aspx?ReportType=S&pType=0&fromsys=&Dept=" + (dept.Rows.Count == 0 ? "" : dept.Rows[k]["dept_no"].ToString()) + "&system=" + sRule + "&Date=" + date.Replace("-", "").Replace("/", "") + "&Type=Dept;Alert&Rule=IMQR;" + sRule + "&Site=" + site + "'>" + alert + "</a>" + "/";
                        }
                        //如果有item 就要有超連結去看細項資料
                        //因為是從部門的item過去 所以 Type=Dept;All  表示要看部門的全部資料  
                        if (item == "0")
                        {
                            cell.InnerText += item;
                        }
                        else
                        {
                            cell.InnerHtml += "<a href='IMQRMicro_Summary_Data_Details.aspx?ReportType=S&pType=0&fromsys=&Dept=" + dept.Rows[k]["dept_no"] + "&system=" + sRule + "&Date=" + date.Replace("-", "").Replace("/", "") + "&Type=Dept;All&Rule=IMQR;" + sRule + "&Site=" + site + "'>" + item + "</a>";
                        }
                        row.Cells.Add(cell);
                        DataRow rowIMQR = dtDayIMQR.NewRow();
                        rowIMQR["deptcode"] = deptTemp;
                        rowIMQR["alert"] = alert;
                        rowIMQR["item"] = item;
                        dtDayIMQR.Rows.Add(rowIMQR);

                    }

                        #endregion


                }
                #region 計算所有部門的資料
                cell = new HtmlTableCell();
                if (All_OOC > 0)
                {
                    cell.BgColor = "red";
                }
                else if (All_Alert > 0)
                {
                    cell.BgColor = "yellow";
                }
                cell.Align = "center";
                //如果有alert 就要有超連結去看細項資料 
                //因為是從total的alert過去 所以 Type=Total;Alert  表示要看total的資料 alert的  
                if (All_Alert == 0)
                {
                    cell.InnerText = All_Alert + "/";
                }
                else
                {
                    cell.InnerHtml = "<a href='IMQRMicro_Summary_Data_Details.aspx?ReportType=S&pType=0&fromsys=&Date=" + date.Replace("-", "").Replace("/", "") + "&Type=Total;Alert&Rule=IMQR;" + sRule + "&Site=" + site + "'>" + All_Alert + "</a>" + "/";
                }
                //如果有item 就要有超連結去看細項資料
                //因為是從total的item過去 所以 Type=Total;All  表示要看total的全部資料  
                if (All_Item == 0)
                {
                    cell.InnerText += All_Item;
                }
                else
                {
                    cell.InnerHtml += "<a href='IMQRMicro_Summary_Data_Details.aspx?ReportType=S&pType=0&fromsys=&pType=0&Date=" + date.Replace("-", "").Replace("/", "") + "&Type=Total;All&Rule=IMQR;" + sRule + "&Site=" + site + "'>" + All_Item + "</a>";
                }
                row.Cells.Add(cell);

                cell = new HtmlTableCell();
                cell.Align = "center";
                cell.InnerText = double.Parse(All_Alert.ToString()) / double.Parse(All_Item.ToString()) * 100 + "%";
                row.Cells.Add(cell);
                #endregion

                #region 計算所有部門昨天的資料
                //填入昨天資料
                sOld_data = GetIMQR_Old_KPI_data(sRule, date_old, site);
                sOld_data_D = sOld_data.Split(';');
                cell = new HtmlTableCell();
                cell.Align = "center";
                if (Convert.ToDouble(sOld_data_D[2]) > 0)
                {
                    cell.BgColor = "red";
                }
                else if (Convert.ToDouble(sOld_data_D[1]) > 0)
                {
                    cell.BgColor = "yellow";
                }

                //如果有alert 就要有超連結去看細項資料 
                //因為是從total的alert過去 所以 Type=Total;Alert  表示要看total的資料 alert的  
                if (sOld_data_D[1] == "0")
                {
                    cell.InnerText = sOld_data_D[1] + "/";
                }
                else
                {
                    cell.InnerHtml = "<a href='IMQRMicro_Summary_Data_Details.aspx?ReportType=S&fromsys=&pType=0&fromsys=&Date=" + date_old.Replace("-", "").Replace("/", "") + "&Type=Total;Alert&Rule=IMQR;" + sRule + "&Site=" + site + "'>" + sOld_data_D[1] + "</a>" + "/";
                }
                //如果有item 就要有超連結去看細項資料
                //因為是從total的item過去 所以 Type=Total;All  表示要看total的全部資料  
                if (sOld_data_D[0] == "0")
                {
                    cell.InnerText += sOld_data_D[0];

                }
                else
                {
                    cell.InnerHtml += "<a href='IMQRMicro_Summary_Data_Details.aspx?ReportType=S&pType=0&fromsys=&Date=" + date_old.Replace("-", "").Replace("/", "") + "&Type=Total;All&Rule=IMQR;" + sRule + "&Site=" + site + "'>" + sOld_data_D[0] + "</a>";
                }
                #endregion
                row.Cells.Add(cell);
                DataRow rowOldIMQR = dtDayOldIMQR.NewRow();
                rowOldIMQR["deptcode"] = deptTemp;
                rowOldIMQR["alert"] = sOld_data_D[1];
                rowOldIMQR["item"] = sOld_data_D[0];
                dtDayOldIMQR.Rows.Add(rowOldIMQR);

                cell = new HtmlTableCell();
                cell.Align = "center";
                cell.InnerText = double.Parse(sOld_data_D[1]) / double.Parse(sOld_data_D[0]) * 100 + "%";
                row.Cells.Add(cell);
                rtnHt.Rows.Add(row);
            }


            //合計
            if (dtDayIMQR.Rows.Count > 0)
            {
                int tds = deptCount + 2;
                string tempCode = string.Empty;
                row = new HtmlTableRow();
                cell = new HtmlTableCell();
                cell.Align = "center";
                cell.InnerText = "合計";
                row.Cells.Add(cell);
                tempCode = "";
                for (int index = 0; index < dept.Rows.Count; index++)
                {
                    if (tempCode != dept.Rows[index]["dept_no"].ToString())
                    {
                        tempCode = dept.Rows[index]["dept_no"].ToString();
                        cell = new HtmlTableCell();
                        cell.Align = "center";
                        string alertStr = dtDayIMQR.Compute("sum(alert)", "deptcode ='" + tempCode + "'").ToString();
                        string itemStr = dtDayIMQR.Compute("sum(item)", "deptcode ='" + tempCode + "'").ToString();
                        if (alertStr != "0")
                        {
                            cell.InnerHtml = "<a href='IMQRMicro_Summary_Data_Details.aspx?ReportType=S&pType=0&&fromsys=&Dept=" + tempCode + "&Date=" + date.Replace("-", "").Replace("/", "") + "&Type=Dept;Alert&Rule=IMQR;&isAll=0&Site=" + site.Trim() + "'>" + alertStr + "</a>" + "/";
                        }
                        else
                        {
                            cell.InnerHtml = alertStr + "/";
                        }
                        if (itemStr != "0")
                        {
                            cell.InnerHtml += "<a href='IMQRMicro_Summary_Data_Details.aspx?ReportType=S&pType=0&&fromsys=&Dept=" + tempCode + "&Date=" + date.Replace("-", "").Replace("/", "") + "&Type=Dept;All&Rule=IMQR;&isAll=0&Site=" + site.Trim() + "'>" + itemStr + "</a>";
                        }
                        else
                        {
                            cell.InnerHtml += itemStr;
                        }
                        row.Cells.Add(cell);
                    }

                }
                cell = new HtmlTableCell();
                cell.Align = "center";
                //cell.InnerText = dtWeeklyIMQR.Compute("sum(alert) + '/' + sum(item)", "").ToString();

                double totalItem = double.Parse(dtDayIMQR.Compute("sum(item)", "").ToString());
                double totalAlert = double.Parse(dtDayIMQR.Compute("sum(alert)", "").ToString());
                if (totalAlert != 0)
                {
                    cell.InnerHtml = "<a href='IMQRMicro_Summary_Data_Details.aspx?ReportType=S&pType=0&fromsys=&Date=" + date.Replace("-", "").Replace("/", "") + "&Type=Dept;Alert&Rule=IMQR;&isAll=1&Site=" + site.Trim() + "'>" + totalAlert + "</a>" + "/";
                }
                else
                {
                    cell.InnerHtml = totalAlert + "/";
                }
                if (totalItem != 0)
                {
                    cell.InnerHtml += "<a href='IMQRMicro_Summary_Data_Details.aspx?ReportType=S&pType=0&fromsys=&Date=" + date.Replace("-", "").Replace("/", "") + "&Type=Dept;All&Rule=IMQR;&isAll=1&Site=" + site.Trim() + "'>" + totalItem + "</a>";
                }
                else
                {
                    cell.InnerHtml += totalItem;
                }
                row.Cells.Add(cell);

                double failRate = 0;
                if (totalItem > 0)
                {
                    failRate = Convert.ToDouble(totalAlert) / Convert.ToDouble(totalItem);
                }
                failRate = Math.Round(failRate * 100, 2);
                cell = new HtmlTableCell();
                cell.Align = "center";
                cell.InnerText = failRate + "%";
                row.Cells.Add(cell);


                if (dtDayOldIMQR.Rows.Count > 0)
                {
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    //cell.InnerText = dtWeeklyIMQR.Compute("sum(alert) + '/' + sum(item)", "").ToString();

                    double totalItem_old = double.Parse(dtDayOldIMQR.Compute("sum(item)", "").ToString());
                    double totalAlert_old = double.Parse(dtDayOldIMQR.Compute("sum(alert)", "").ToString());
                    if (totalAlert != 0)
                    {
                        cell.InnerHtml = "<a href='IMQRMicro_Summary_Data_Details.aspx?ReportType=S&pType=0&fromsys=&Date=" + date_old.Replace("-", "").Replace("/", "") + "&Type=Dept;Alert&Rule=IMQR;&isAll=1&Site=" + site.Trim() + "'>" + totalAlert_old + "</a>" + "/";
                    }
                    else
                    {
                        cell.InnerHtml = totalAlert_old + "/";
                    }
                    if (totalItem != 0)
                    {
                        cell.InnerHtml += "<a href='IMQRMicro_Summary_Data_Details.aspx?ReportType=S&pType=0&fromsys=&Date=" + date_old.Replace("-", "").Replace("/", "") + "&Type=Dept;All&Rule=IMQR;&isAll=1&Site=" + site.Trim() + "'>" + totalItem_old + "</a>";
                    }
                    else
                    {
                        cell.InnerHtml += totalItem_old;
                    }
                    row.Cells.Add(cell);

                    double failRate_old = 0;
                    if (totalItem > 0)
                    {
                        failRate_old = Convert.ToDouble(totalAlert_old) / Convert.ToDouble(totalItem_old);
                    }
                    failRate = Math.Round(failRate * 100, 2);
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerText = failRate_old + "%";
                    row.Cells.Add(cell);
                }
                else
                {
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerText = "0/0";
                    row.Cells.Add(cell);

                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerText = "0%";
                    row.Cells.Add(cell);
                }

                rtnHt.Rows.Add(row);
            }
            else
            {
                row = new HtmlTableRow();
                cell = new HtmlTableCell();
                cell.ColSpan = dept.Rows.Count + 2;
                cell.Align = "center";
                cell.InnerText = "沒有資料";
                row.Cells.Add(cell);
                rtnHt.Rows.Add(row);
            }


            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.Align = "center";
            cell.InnerText = "Remark";
            row.Cells.Add(cell);

            cell = new HtmlTableCell();
            cell.ColSpan = dept.Rows.Count + 4;
            cell.InnerHtml = "1. 顏色說明: 紅色區塊表示OOC狀況, 黃色區塊表示Alert狀況<br>2. 分母數字: 當日有量測資料的機台x測項總數量<br>3. 分子數字: 當日量測有發生Alert/OOC的機台x測項數量";
            row.Cells.Add(cell);
            rtnHt.Rows.Add(row);

        }
        else
        {
            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.ColSpan = dept.Rows.Count + 5;
            cell.Align = "center";
            cell.InnerText = "沒有資料";
            row.Cells.Add(cell);
            rtnHt.Rows.Add(row);
        }
        #endregion

        return rtnHt;
    }

    public HtmlTable getIMQRWeeklyHtmlTable(string weekNo, string year, string site)
    {
        HtmlTable rtnHt = new HtmlTable();
        HtmlTableRow row = default(HtmlTableRow);
        HtmlTableCell cell = default(HtmlTableCell);
        HtmlTableCellCollection cellCollection = default(HtmlTableCellCollection);

        #region SCAD Weekly_Report

        string weekid = year + weekNo.Substring(2);
        DataTable system = ksh.getIMQRWeeklySystem(weekid, site);
        DataTable dept = ksh.getIMQRWeeklyDepartment(weekid, site);


        rtnHt.Height = "20px";
        rtnHt.Attributes.Add("style", "height: 20px; width: 100%;");
        rtnHt.Attributes.Add("class", "grida");
        rtnHt.CellSpacing = 0;
        rtnHt.CellPadding = 0;
        rtnHt.Attributes.Add("rules", "all");

        //第一行
        row = new HtmlTableRow();
        cell = new HtmlTableCell();
        cell.Align = "center";
        cell.ColSpan = dept.Rows.Count + 3;
        cell.Attributes.Add("class", "gridhead");
        cell.InnerText = site + " IMQR ECOA System Weekly Summary";
        row.Cells.Add(cell);
        rtnHt.Rows.Add(row);

        if (dept.Rows.Count > 0)
        {
            HtmlTableCell tempCell = null;
            //第二行
            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.Align = "center";
            cell.InnerText = "Date";
            row.Cells.Add(cell);

            cell = new HtmlTableCell();
            cell.ColSpan = dept.Rows.Count;
            cell.Align = "center";
            cell.InnerText = "Department";
            row.Cells.Add(cell);
            tempCell = cell;

            cell = new HtmlTableCell();
            cell.RowSpan = 2;
            cell.Align = "center";
            cell.InnerText = "Total";
            row.Cells.Add(cell);

            cell = new HtmlTableCell();
            cell.RowSpan = 2;
            cell.Align = "center";
            cell.InnerText = "Fail Rate";
            row.Cells.Add(cell);
            rtnHt.Rows.Add(row);

            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.Align = "center";
            cell.InnerText = weekNo;
            row.Cells.Add(cell);


            string temp = "";
            int deptCount = 0;
            for (int i = 0; i < dept.Rows.Count; i++)
            {
                if (temp != dept.Rows[i]["Department"].ToString())
                {
                    temp = dept.Rows[i]["Department"].ToString();
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerHtml = "<font color=blue>" + dept.Rows[i]["Department"] + "</font>";
                    row.Cells.Add(cell);
                    deptCount++;
                }

            }
            tempCell.ColSpan = deptCount;
            rtnHt.Rows.Add(row);

            DataTable dtWeeklyIMQR = ksh.getSCADRow();


            //開始塞專案tag記錄
            if (system.Rows.Count != 0)
            {
                //拆出專案數目
                for (int i = 0; i < system.Rows.Count; i++)
                {
                    string sRule = system.Rows[i]["system"].ToString();

                    //專案名稱
                    row = new HtmlTableRow();
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerText = sRule;
                    row.Cells.Add(cell);


                    DataView dv_Data = ksh.getIMQRWeeklyData(weekid, sRule, site).DefaultView;

                    double All_Alert = 0,
                       All_Item = 0,
                       All_OOC = 0;
                    All_Item = dv_Data.Count;
                    dv_Data.RowFilter = " alert > 0";
                    All_Alert = dv_Data.Count;
                    dv_Data.RowFilter = " ooc > 0";
                    All_OOC = dv_Data.Count;

                    //根據部門找出專案裡面符合的項目
                    string tempDept = "";
                    for (int k = 0; k < dept.Rows.Count; k++)
                    {
                        if (tempDept != dept.Rows[k]["dept_no"].ToString())
                        {
                            tempDept = dept.Rows[k]["dept_no"].ToString();
                            string alert = "0", item = "0", ooc = "0";


                            dv_Data.RowFilter = " SECTCODE='" + tempDept + "' ";
                            item = dv_Data.Count.ToString();

                            dv_Data.RowFilter = " SECTCODE='" + tempDept + "' and alert >  0";
                            alert = dv_Data.Count.ToString();

                            dv_Data.RowFilter = " SECTCODE='" + tempDept + "' and ooc > 0";
                            ooc = dv_Data.Count.ToString();

                            cell = new HtmlTableCell();
                            cell.Align = "center";

                            if (Convert.ToDouble(ooc) > 0)
                            {
                                cell.BgColor = "red";
                            }
                            else if (Convert.ToDouble(alert) > 0)
                            {
                                cell.BgColor = "yellow";
                            }


                            if (alert == "0")
                            {

                                cell.InnerText = alert + "/";
                            }
                            else
                            {
                                cell.InnerHtml = "<a href='IMQRMicro_Summary_Data_Details.aspx?ReportType=S&pType=1&fromsys=&Dept=" + sRule + "&Date=" + year + weekNo.Substring(2) + "&Type=Dept;Alert&Rule=IMQR;" + sRule + "&Site=" + site + "'>" + alert + "</a>" + "/";
                            }
                            //如果有item 就要有超連結去看細項資料
                            //因為是從部門的item過去 所以 Type=Dept;All  表示要看部門的全部資料  
                            if (item == "0")
                            {
                                cell.InnerText += item;
                            }
                            else
                            {
                                cell.InnerHtml += "<a href='IMQRMicro_Summary_Data_Details.aspx?ReportType=S&pType=1&fromsys=&Date=" + year + weekNo.Substring(2) + "&Type=Total;All&Rule=IMQR;" + sRule + "&Site=" + site + "'>" + item + "</a>";
                            }
                            row.Cells.Add(cell);
                            DataRow rowIMQR = dtWeeklyIMQR.NewRow();
                            rowIMQR["deptcode"] = tempDept;
                            rowIMQR["alert"] = alert;
                            rowIMQR["item"] = item;
                            dtWeeklyIMQR.Rows.Add(rowIMQR);
                        }
                    }
                    #region 計算所有部門的資料
                    List<string> lstTotal = new List<string>();
                    cell = new HtmlTableCell();
                    if (All_OOC > 0)
                    {
                        cell.BgColor = "red";

                    }
                    else if (All_Alert > 0)
                    {
                        cell.BgColor = "yellow";

                    }

                    //如果有alert 就要有超連結去看細項資料 
                    //因為是從total的alert過去 所以 Type=Total;Alert  表示要看total的資料 alert的  
                    cell.Align = "center";
                    if (All_Alert == 0)
                    {
                        cell.InnerText = All_Alert + "/";
                    }
                    else
                    {
                        cell.InnerHtml = "<a href='IMQRMicro_Summary_Data_Details.aspx?ReportType=S&pType=1&fromsys=&Date=" + weekid + "&Type=Total;Alert&Rule=IMQR;" + sRule + "&Site=" + site + "'>" + All_Alert + "</a>" + "/";
                    }
                    //如果有item 就要有超連結去看細項資料
                    //因為是從total的item過去 所以 Type=Total;All  表示要看total的全部資料  
                    if (All_Item == 0)
                    {
                        cell.InnerText += All_Item;
                    }
                    else
                    {
                        cell.InnerHtml += "<a href='IMQRMicro_Summary_Data_Details.aspx?ReportType=S&pType=1&fromsys=&Date=" + weekid + "&Type=Total;All&Rule=IMQR;" + sRule + "&Site=" + site + "'>" + All_Item + "</a>";
                    }
                    row.Cells.Add(cell);
                    lstTotal.Add(All_Alert + "," + All_Item);
                    #endregion

                    #region 計算FailRate

                    double FailRate = 0;
                    if (All_Item > 0)
                    {
                        FailRate = Convert.ToDouble(All_Alert) / Convert.ToDouble(All_Item);
                    }
                    FailRate = Math.Round(FailRate * 100, 2);
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerText = FailRate + "%";
                    row.Cells.Add(cell);
                    rtnHt.Rows.Add(row);

                    #endregion
                }

                //合計
                if (dtWeeklyIMQR.Rows.Count > 0)
                {
                    int tds = deptCount + 2;
                    string tempCode = string.Empty;
                    row = new HtmlTableRow();
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerText = "合計";
                    row.Cells.Add(cell);
                    tempCode = "";
                    for (int index = 0; index < dept.Rows.Count; index++)
                    {
                        if (tempCode != dept.Rows[index]["dept_no"].ToString())
                        {
                            tempCode = dept.Rows[index]["dept_no"].ToString();
                            cell = new HtmlTableCell();
                            cell.Align = "center";
                            string alertStr = dtWeeklyIMQR.Compute("sum(alert)", "deptcode ='" + tempCode + "'").ToString();
                            string itemStr = dtWeeklyIMQR.Compute("sum(item)", "deptcode ='" + tempCode + "'").ToString();
                            if (alertStr != "0")
                            {
                                cell.InnerHtml = "<a href='IMQRMicro_Summary_Data_Details.aspx?ReportType=S&pType=1&&fromsys=&Dept=" + tempCode + "&Date=" + weekid + "&Type=Dept;Alert&Rule=IMQR;&isAll=0&Site=" + site.Trim() + "'>" + alertStr + "</a>" + "/";
                            }
                            else
                            {
                                cell.InnerHtml = alertStr + "/";
                            }
                            if (itemStr != "0")
                            {
                                cell.InnerHtml += "<a href='IMQRMicro_Summary_Data_Details.aspx?ReportType=S&pType=1&&fromsys=&Dept=" + tempCode + "&Date=" + weekid + "&Type=Dept;All&Rule=IMQR;&isAll=0&Site=" + site.Trim() + "'>" + itemStr + "</a>";
                            }
                            else
                            {
                                cell.InnerHtml += itemStr;
                            }
                            row.Cells.Add(cell);
                        }

                    }
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    //cell.InnerText = dtWeeklyIMQR.Compute("sum(alert) + '/' + sum(item)", "").ToString();

                    double totalItem = double.Parse(dtWeeklyIMQR.Compute("sum(item)", "").ToString());
                    double totalAlert = double.Parse(dtWeeklyIMQR.Compute("sum(alert)", "").ToString());
                    if (totalAlert != 0)
                    {
                        cell.InnerHtml = "<a href='IMQRMicro_Summary_Data_Details.aspx?ReportType=S&pType=1&fromsys=&Date=" + weekid + "&Type=Dept;Alert&Rule=IMQR;&isAll=1&Site=" + site.Trim() + "'>" + totalAlert + "</a>" + "/";
                    }
                    else
                    {
                        cell.InnerHtml = totalAlert + "/";
                    }
                    if (totalItem != 0)
                    {
                        cell.InnerHtml += "<a href='IMQRMicro_Summary_Data_Details.aspx?ReportType=S&pType=1&fromsys=&Date=" + weekid + "&Type=Dept;All&Rule=IMQR;&isAll=1&Site=" + site.Trim() + "'>" + totalItem + "</a>";
                    }
                    else
                    {
                        cell.InnerHtml += totalItem;
                    }
                    row.Cells.Add(cell);

                    double failRate = 0;
                    if (totalItem > 0)
                    {
                        failRate = Convert.ToDouble(totalAlert) / Convert.ToDouble(totalItem);
                    }
                    failRate = Math.Round(failRate * 100, 2);
                    cell = new HtmlTableCell();
                    cell.Align = "center";
                    cell.InnerText = failRate + "%";
                    row.Cells.Add(cell);
                    rtnHt.Rows.Add(row);
                }
                else
                {
                    row = new HtmlTableRow();
                    cell = new HtmlTableCell();
                    cell.ColSpan = dept.Rows.Count + 2;
                    cell.Align = "center";
                    cell.InnerText = "沒有資料";
                    row.Cells.Add(cell);
                    rtnHt.Rows.Add(row);
                }

                row = new HtmlTableRow();
                cell = new HtmlTableCell();
                cell.Align = "center";
                cell.InnerText = "Remark";
                row.Cells.Add(cell);
                cell = new HtmlTableCell();
                cell.ColSpan = deptCount + 2;
                cell.InnerHtml = "1. 顏色說明: 紅色區塊表示OOC狀況, 黃色區塊表示Alert狀況<br>2. 分母數字: 當月各部門各系統Offline Chart總數量<br>3. 分子數字: 當月有發生 Alert/OOC 的 Chart 數量";
                row.Cells.Add(cell);
                rtnHt.Rows.Add(row);
            }
        }
        else
        {
            row = new HtmlTableRow();
            cell = new HtmlTableCell();
            cell.ColSpan = 5;
            cell.Align = "center";
            cell.InnerText = "沒有資料";
            row.Cells.Add(cell);
            rtnHt.Rows.Add(row);
        }
        #endregion
        return rtnHt;
    }


    protected string Get_Old_KPI_data(string system, string date, string site)
    {
        string sReturn = "";
        int sitem = 0, salert = 0, socc = 0;

        DataView dv_Data = ksh.getSCADDayData(system, date, site).DefaultView;

        sitem = dv_Data.Count;
        dv_Data.RowFilter = " alert > 0";
        salert = dv_Data.Count;
        dv_Data.RowFilter = " ooc > 0";
        socc = dv_Data.Count;

        sReturn = sitem.ToString() + ";" + salert.ToString() + ";" + socc.ToString();

        return sReturn;
    }

    protected string GetMQR_Old_KPI_data(string system, string date, string site)
    {
        string sReturn = "";
        int sitem = 0, salert = 0, socc = 0;

        DataView dv_Data = ksh.getMQRDayData(date, site, system).DefaultView;

        sitem = dv_Data.Count;
        dv_Data.RowFilter = " alert > 0";
        salert = dv_Data.Count;
        dv_Data.RowFilter = " ooc > 0";
        socc = dv_Data.Count;

        sReturn = sitem.ToString() + ";" + salert.ToString() + ";" + socc.ToString();

        return sReturn;
    }

    protected string GetAMC_Old_KPI_data(string dayId, string site, string toolType)
    {
        string sReturn = "";
        int sitem = 0, salert = 0, socc = 0;

        DataView dv_Data = ksh.getAMCDayData(dayId, site, toolType).DefaultView;

        sitem = dv_Data.Count;
        dv_Data.RowFilter = " alert > 0";
        salert = dv_Data.Count;
        dv_Data.RowFilter = " ooc > 0";
        socc = dv_Data.Count;

        sReturn = sitem.ToString() + ";" + salert.ToString() + ";" + socc.ToString();

        return sReturn;
    }

    protected string GetIMQR_Old_KPI_data(string system, string date, string site)
    {
        string sReturn = "";
        int sitem = 0, salert = 0, socc = 0;

        DataView dv_Data = ksh.getIMQRDayData(system, date, site).DefaultView;

        sitem = dv_Data.Count;
        dv_Data.RowFilter = " alert > 0";
        salert = dv_Data.Count;
        dv_Data.RowFilter = " ooc > 0";
        socc = dv_Data.Count;

        sReturn = sitem.ToString() + ";" + salert.ToString() + ";" + socc.ToString();

        return sReturn;
    }
}
