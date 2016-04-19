using System.ComponentModel.DataAnnotations;

namespace TSMC.Models
{
    public class Maillog
    {
        public string Body { get; set; }

        public string ExceptionInnerMessage { get; set; }

        public string ExceptionInnerStackTrace { get; set; }

        public string ExceptionMessage { get; set; }

        public string ExceptionStackTrace { get; set; }

        public int ID { get; set; }

        public System.DateTime MailTime { get; set; }

        [Required]
        public string MailTos { get; set; }

        public string Message { get; set; }

        public string Subject { get; set; }
    }
}