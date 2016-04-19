using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class EventTransition
    {
        public int EventID { get; set; }
        public Nullable<int> JobID { get; set; }
        public string EventMsg { get; set; }
        public virtual Event Event { get; set; }
        public virtual Job Job { get; set; }
    }
}
