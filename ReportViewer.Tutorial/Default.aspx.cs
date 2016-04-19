using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class _Default : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        //http://www.codeproject.com/Articles/11494/Integrate-Reporting-Services-with-VS-NET-pages-and

        this.ReportViewer1.ShowParameterPrompts = false;
        //ShowPortal();
    }

    
    protected void Button1_Click(object sender, EventArgs e)
    {
        ShowPortal();
    }

    protected void ShowPortal()
    {
        this.ReportViewer1.Reset();

        //http://www.codeproject.com/Articles/15469/Integrating-Reporting-Services-2005-Into-a-Web-App

        this.ReportViewer1.ServerReport.ReportServerUrl = new System.Uri("http://localhost/reportserver");
        //while (this.ReportViewer1.ServerReport.IsDrillthroughReport)
        //{
        //    this.ReportViewer1.PerformBack();
        //}

        string strReport = "/Reports/Portal.Test";
        this.ReportViewer1.ServerReport.ReportPath = strReport;

        //parameters
        Microsoft.Reporting.WebForms.ReportParameter[] RptParemeters =
            new Microsoft.Reporting.WebForms.ReportParameter[2];
        //In this case, we only need one parameter.
        //Next, assign the first index (0) of the RptParameters array to a new ReportParameter object where the constructor function takes the syntax:

        string strTime = System.DateTime.Now.ToShortTimeString();

        RptParemeters[0] = new Microsoft.Reporting.WebForms.ReportParameter("startDate", strTime);
        RptParemeters[1] = new Microsoft.Reporting.WebForms.ReportParameter("endDate", strTime);

        this.ReportViewer1.ServerReport.SetParameters(RptParemeters);

        this.ReportViewer1.ServerReport.Refresh();
    }
}
