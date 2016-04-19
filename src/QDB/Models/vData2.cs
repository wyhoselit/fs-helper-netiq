using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class vData2
    {
        public int DataID { get; set; }
        public double Value { get; set; }
        public Nullable<System.DateTime> AgentTime { get; set; }
        public string DayOfWeek { get; set; }
        public Nullable<int> Hour { get; set; }
        public Nullable<int> Week { get; set; }
        public Nullable<int> DayOfYear { get; set; }
        public Nullable<int> Year { get; set; }
    }
}
