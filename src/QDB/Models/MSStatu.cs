using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class MSStatu
    {
        public int MSID { get; set; }
        public int MachineObjID { get; set; }
        public byte[] UUID { get; set; }
        public Nullable<int> ModificationTime { get; set; }
    }
}
