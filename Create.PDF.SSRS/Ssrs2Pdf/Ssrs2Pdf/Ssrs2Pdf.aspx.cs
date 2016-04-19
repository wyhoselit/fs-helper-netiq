using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.Web.Services.Protocols;
using Rse2005 = ReportExecution2005;

public partial class Ssrs2Pdf : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        
    }
    protected void BtnPdf_Click(object sender, EventArgs e)
    {
        RenderPdf();
    }
    //Call Reporting service to render PDF
    private void RenderPdf()
    {

        // Prepare Render arguments
        string historyID = null;
        string deviceInfo = null;
        string format = "PDF";
        Byte[] results;
        string encoding = String.Empty;
        string mimeType = String.Empty;
        string extension = String.Empty;
        Rse2005.Warning[] warnings = null;
        string[] streamIDs = null;


        Rse2005.ReportExecutionService rsExec = new Rse2005.ReportExecutionService();
        rsExec.Credentials = System.Net.CredentialCache.DefaultCredentials;
        //rsExec.Credentials = new NetworkCredential(username, password, domain);

        
        Rse2005.ExecutionInfo ei = rsExec.LoadReport("/ssrs2pdf/Rpt01", historyID);
        Rse2005.ParameterValue[] rptParameters = new Rse2005.ParameterValue[1];

        rptParameters[0] = new Rse2005.ParameterValue();
        rptParameters[0].Name = "TxtInput";
        //just in case: we don't want any SQL injection strings
        rptParameters[0].Value = TxtInput.Text.Replace("%", "-").Replace("<","-").Replace(">","-");

        //render the PDF
        rsExec.SetExecutionParameters(rptParameters, "en-us");
        results = rsExec.Render(format, deviceInfo, out extension, out encoding, out mimeType, out warnings, out streamIDs);

        Response.ContentType = "Application/pdf";
        Response.AddHeader("content-disposition", "attachment; filename=pdf01.pdf");
        Response.OutputStream.Write(results, 0, results.Length);

        //This is very important if you want to directly download from stream instead of file
        Response.End();

    }
}