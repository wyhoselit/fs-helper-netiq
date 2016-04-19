using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class CC_CommandExecuted
    {
        public System.Guid CommandID { get; set; }
        public System.DateTime ModificationTime { get; set; }
        public string ReservedChar1 { get; set; }
        public Nullable<int> ReservedInteger1 { get; set; }
    }
}
