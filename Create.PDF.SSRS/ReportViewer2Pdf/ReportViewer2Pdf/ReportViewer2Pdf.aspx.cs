using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class ReportViewer2Pdf : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void BtnPdf_Click(object sender, EventArgs e)
    {
        RenderPdf();
    }
    private void RenderPdf()
    {
        RptVr.LocalReport.ReportPath = "Rpt01.rdlc";
        RptVr.LocalReport.EnableExternalImages = true;
        Microsoft.Reporting.WebForms.ReportParameter webInput = new Microsoft.Reporting.WebForms.ReportParameter();
        webInput.Name = "TxtInput";
        webInput.Values.Add(TxtInput.Text.Replace("%", "-").Replace("<", "-").Replace(">", "-"));
        RptVr.LocalReport.SetParameters(webInput);

        Byte[] results = RptVr.LocalReport.Render("PDF");

        Response.ContentType = "Application/pdf";
        Response.AddHeader("content-disposition", "attachment; filename=pdf01.pdf");
        Response.OutputStream.Write(results, 0, results.Length);

        //This is very important if you want to directly download from stream instead of file
        Response.End();
    }
}