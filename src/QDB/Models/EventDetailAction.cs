using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class EventDetailAction
    {
        public int EventID { get; set; }
        public int ActionIdx { get; set; }
        public string AKPName { get; set; }
        public string ActionMsg { get; set; }
        public int Status { get; set; }
        public Nullable<int> ActionStartTime { get; set; }
        public Nullable<int> ActionEndTime { get; set; }
        public virtual EventDetail EventDetail { get; set; }
    }
}
