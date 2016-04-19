using System.Collections.Generic;
using System.Net;
using System.Net.Mail;

namespace MailingReport
{
    public class Maillist
    {
        public Maillist()
        {
            this.SMTPCredentical = new NetworkCredential();
            this.ReportCredentical = new NetworkCredential();
            this.Mailtos = new List<MailAddress>();
        }

        public string SMTPServer { get; set; }

        public int SMTPPort { get; set; }

        public NetworkCredential SMTPCredentical { get; set; }

        public string ReportUrl { get; set; }

        public NetworkCredential ReportCredentical { get; set; }

        public string SQLServer { get; set; }

        public string SQLUser { get; set; }

        public string SQLPassword { get; set; }

        public MailAddress MailFrom { get; set; }

        public MailAddress Mailto { get; set; }

        public List<MailAddress> Mailtos { get; set; }

        public string Subject { get; set; }
    }
}