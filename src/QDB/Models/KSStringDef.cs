using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class KSStringDef
    {
        public int KSID { get; set; }
        public int LocaleID { get; set; }
        public Nullable<int> KSStringDefXMLPt { get; set; }
        public virtual K K { get; set; }
    }
}
