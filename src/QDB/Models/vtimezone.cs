using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class vtimezone
    {
        public int id { get; set; }
        public int objid { get; set; }
        public int time { get; set; }
        public int bias { get; set; }
        public int activebias { get; set; }
        public int mt { get; set; }
    }
}
