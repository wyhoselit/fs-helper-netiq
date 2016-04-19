using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class PortalMasterEventSummary
    {
        public int RootSrvObjID { get; set; }
        public Nullable<int> MachineObjID { get; set; }
        public Nullable<int> TotOpenEvent { get; set; }
        public Nullable<int> TotAckedEvent { get; set; }
        public Nullable<int> TotClosedEvent { get; set; }
        public Nullable<int> TotTot { get; set; }
    }
}
