using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class MSDesignation
    {
        public int MCID { get; set; }
        public int MachineObjID { get; set; }
        public Nullable<int> PrimaryMSID { get; set; }
        public Nullable<int> SecondaryMSID { get; set; }
    }
}
