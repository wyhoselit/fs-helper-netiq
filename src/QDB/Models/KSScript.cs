using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class KSScript
    {
        public int KSID { get; set; }
        public string Name { get; set; }
        public int VersID { get; set; }
        public int LangID { get; set; }
        public byte[] CreateUserID { get; set; }
        public int CreateTime { get; set; }
        public Nullable<int> KSScriptXMLPt { get; set; }
        public virtual K K { get; set; }
    }
}
