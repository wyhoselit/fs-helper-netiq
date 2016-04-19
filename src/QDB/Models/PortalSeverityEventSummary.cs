using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class PortalSeverityEventSummary
    {
        public int RootSrvObjID { get; set; }
        public Nullable<int> SeverityLevel { get; set; }
        public Nullable<int> SeverityCount { get; set; }
    }
}
