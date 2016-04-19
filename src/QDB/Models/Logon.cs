using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class Logon
    {
        public byte[] UserID { get; set; }
        public int ViewID { get; set; }
        public string MachineName { get; set; }
        public int Type { get; set; }
        public int LogonTime { get; set; }
        public Nullable<int> EndPoint { get; set; }
    }
}
