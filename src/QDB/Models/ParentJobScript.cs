using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class ParentJobScript
    {
        public int JobID { get; set; }
        public int VersID { get; set; }
        public int LangID { get; set; }
        public int JobScriptXMLPt { get; set; }
        public virtual ParentJobProperty ParentJobProperty { get; set; }
    }
}
