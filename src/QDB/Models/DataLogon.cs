using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class DataLogon
    {
        public string MachineName { get; set; }
        public Nullable<int> EndPoint { get; set; }
        public int DataID { get; set; }
        public virtual DataHeader DataHeader { get; set; }
    }
}
