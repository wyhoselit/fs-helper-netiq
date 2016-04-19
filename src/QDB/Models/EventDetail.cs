using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class EventDetail
    {
        public EventDetail()
        {
            this.EventDetailActions = new List<EventDetailAction>();
        }

        public int EventID { get; set; }
        public Nullable<int> DropKPObjID { get; set; }
        public int FirstOccurTime { get; set; }
        public Nullable<int> UserStatusID { get; set; }
        public string TypeObjName { get; set; }
        public string Comment { get; set; }
        public string AgentMsgshort { get; set; }
        public string AgentMsglong { get; set; }
        public Nullable<int> AckTime { get; set; }
        public byte[] AckUserID { get; set; }
        public Nullable<int> AJobID { get; set; }
        public string ActionIdxString { get; set; }
        public Nullable<int> ReservedInteger1 { get; set; }
        public Nullable<int> ReservedInteger2 { get; set; }
        public string ReservedVarchar1 { get; set; }
        public virtual Event Event { get; set; }
        public virtual ICollection<EventDetailAction> EventDetailActions { get; set; }
    }
}
