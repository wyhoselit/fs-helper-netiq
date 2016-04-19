using System;

public partial class Client : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btnShowReport_Click(object sender, EventArgs e)
    {
        try
        {           
            repViewer.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Remote;
            repViewer.ServerReport.ReportServerUrl = new Uri("http://niladri-pc/ReportServer_NILADRIDENALI");
            repViewer.ServerReport.ReportPath = "/BasicSSRSReport_Part1/Player Report";           
            repViewer.ServerReport.Refresh();
        }
        catch (Exception ex)
        {
            throw ex;
        }
    }
}