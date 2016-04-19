using System.Collections.Generic;
using System.Net;
using System.Net.Mail;
using TSMC.Models;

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

        public List<Employee> Employees { get; set; }

        public MailAddress MailFrom { get; set; }

        public MailAddress Mailto { get; set; }

        public List<MailAddress> Mailtos { get; set; }

        public NetworkCredential ReportCredentical { get; set; }

        public string ReportData { get; set; }

        public string ReportUrl { get; set; }

        public Role Role { get; set; }

        public NetworkCredential SMTPCredentical { get; set; }

        public int SMTPPort { get; set; }

        public string SMTPServer { get; set; }
        public string SQLPassword { get; set; }

        public string SQLServer { get; set; }

        public string SQLUser { get; set; }
        public string Subject { get; set; }
    }
}