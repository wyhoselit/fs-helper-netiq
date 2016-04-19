using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class JobErrorCount
    {
        public int JobID { get; set; }
        public int ErrorCount { get; set; }
        public bool HasBeenPolled { get; set; }
    }
}
