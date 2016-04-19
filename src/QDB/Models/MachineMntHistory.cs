using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class MachineMntHistory
    {
        public int MntHID { get; set; }
        public int MCMachineObjID { get; set; }
        public byte[] UserID { get; set; }
        public string MCMachineName { get; set; }
        public string Operation { get; set; }
        public Nullable<int> LogTime { get; set; }
        public int MntType { get; set; }
        public int MntLevel { get; set; }
    }
}
