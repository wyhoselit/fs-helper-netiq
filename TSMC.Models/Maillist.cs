using System;
using System.ComponentModel.DataAnnotations;

namespace TSMC.Models
{
    public class Maillist
    {
        public Boolean active { get; set; }

        public Boolean DailyReport { get; set; }

        [StringLength(30)]
        public string DEPTID { get; set; }

        [StringLength(33)]
        public string EMPLID { get; set; }

        public int ID { get; set; }

        public Boolean IsManager { get; set; }

        public Nullable<System.DateTime> LastMail { get; set; }

        public Boolean MonthlyReport { get; set; }

        public Boolean WeeklyReport { get; set; }
    }
}