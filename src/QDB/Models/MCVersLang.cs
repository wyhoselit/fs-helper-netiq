using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class MCVersLang
    {
        public int MCMachineObjID { get; set; }
        public int VersID { get; set; }
        public int LangID { get; set; }
        public int ModificationTime { get; set; }
        public virtual QDBObject Object { get; set; }
    }
}
