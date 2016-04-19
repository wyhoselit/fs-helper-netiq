using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class PortalJobSummary
    {
        public int RootSrvObjID { get; set; }
        public int MachineObjID { get; set; }
        public int TotJob { get; set; }
        public int TotRunning { get; set; }
        public int TotPending { get; set; }
        public int TotStopped { get; set; }
        public int TotError { get; set; }
        public Nullable<int> ModificationTime { get; set; }
    }
}
