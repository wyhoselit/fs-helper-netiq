using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class WebRunningJobForView
    {
        public int ViewID { get; set; }
        public int RunningJobCount { get; set; }
        public int ModificationTime { get; set; }
    }
}
