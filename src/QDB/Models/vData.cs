using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class vData
    {
        public int DataID { get; set; }
        public double Value { get; set; }
        public Nullable<int> BiasedTime { get; set; }
        public int Time { get; set; }
        public string Detail { get; set; }
        public Nullable<System.DateTime> AgentTime { get; set; }
        public Nullable<System.DateTime> AgentHour { get; set; }
        public Nullable<System.DateTime> AgentDate { get; set; }
        public Nullable<System.DateTime> AgentMonth { get; set; }
        public string AgentYear { get; set; }
    }
}
