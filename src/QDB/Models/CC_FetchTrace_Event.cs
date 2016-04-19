using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class CC_FetchTrace_Event
    {
        public System.DateTime Time { get; set; }
        public string SP_Name { get; set; }
        public int Spot { get; set; }
        public string Status { get; set; }
        public Nullable<int> LocalMGID { get; set; }
        public Nullable<int> MGServerRepopulationNeeded { get; set; }
        public Nullable<int> LastRetrievalTime_Event { get; set; }
        public Nullable<int> FullRetrievalRequired_Event { get; set; }
        public Nullable<int> MyLastVSGModRefreshTime_Event { get; set; }
        public Nullable<int> MAX_ModificationTime_Event { get; set; }
        public Nullable<int> Additiontime_Server { get; set; }
        public Nullable<int> Retrievalmode { get; set; }
    }
}
