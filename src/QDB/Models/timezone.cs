using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class timezone
    {
        public int id { get; set; }
        public int objid { get; set; }
        public int time { get; set; }
        public int bias { get; set; }
        public int activebias { get; set; }
        public int mt { get; set; }
        public virtual QDBObject Object { get; set; }
    }
}
