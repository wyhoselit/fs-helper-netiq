using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class QLogonoffHistory
    {
        public int QLogHID { get; set; }
        public byte[] UserID { get; set; }
        public int Type { get; set; }
        public string MachineName { get; set; }
        public Nullable<int> OnoffType { get; set; }
        public Nullable<int> LogTime { get; set; }
    }
}
