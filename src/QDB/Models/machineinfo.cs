using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class machineinfo
    {
        public int objid { get; set; }
        public int msobjid { get; set; }
        public int daylight { get; set; }
        public int status { get; set; }
        public Nullable<int> modificationtime { get; set; }
        public Nullable<int> ms2objid { get; set; }
        public virtual QDBObject Object { get; set; }
    }
}
