using System;

namespace NetIQWebAPP.Models
{
    public class EventDetail
    {
        public EventDetail()
        {
        }

        public Nullable<int> AckTime { get; set; }

        public byte[] AckUserID { get; set; }

        public string ActionIdxString { get; set; }

        public string AgentMsglong { get; set; }

        public string AgentMsgshort { get; set; }

        public Nullable<int> AJobID { get; set; }

        public string Comment { get; set; }

        public Nullable<int> DropKPObjID { get; set; }

        public virtual Event Event { get; set; }

        public int EventID { get; set; }
        public int FirstOccurTime { get; set; }

        public Nullable<int> ReservedInteger1 { get; set; }

        public Nullable<int> ReservedInteger2 { get; set; }

        public string ReservedVarchar1 { get; set; }

        public string TypeObjName { get; set; }

        public Nullable<int> UserStatusID { get; set; }
    }
}