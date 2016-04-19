using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class CC_CMMGLastRetrievalTimeProfile
    {
        public System.DateTime SQLTime { get; set; }
        public int LocalMGID { get; set; }
        public Nullable<int> OldServerTime { get; set; }
        public Nullable<int> NewServerTime { get; set; }
        public Nullable<int> OldEventTime { get; set; }
        public Nullable<int> NewEventTime { get; set; }
        public Nullable<int> OldJobTime { get; set; }
        public Nullable<int> NewJobTime { get; set; }
        public string ApplicationName { get; set; }
        public string UserName { get; set; }
    }
}
