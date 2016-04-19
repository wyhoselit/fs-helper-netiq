using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class MPropertyValueDatetime
    {
        public System.Guid PropID { get; set; }
        public Nullable<System.Guid> PropValueID { get; set; }
        public int PropEntityID { get; set; }
        public System.DateTime PropValue { get; set; }
        public int Status { get; set; }
        public bool ValueSynced { get; set; }
        public Nullable<System.DateTime> ModTime { get; set; }
        public byte[] RowStamp { get; set; }
        public Nullable<int> Reserved1 { get; set; }
        public string Reserved2 { get; set; }
        public virtual MProperty MProperty { get; set; }
    }
}
