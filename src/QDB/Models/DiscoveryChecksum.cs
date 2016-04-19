using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class DiscoveryChecksum
    {
        public int DiscoveryCheckID { get; set; }
        public string ViewName { get; set; }
        public string Version { get; set; }
        public int DiscoveryChecksum1 { get; set; }
        public int RootMachineObjID { get; set; }
        public string ServerName { get; set; }
        public int TotalCount { get; set; }
    }
}
