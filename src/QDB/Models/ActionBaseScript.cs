using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class ActionBaseScript
    {
        public int ActionID { get; set; }
        public int VersID { get; set; }
        public int LangID { get; set; }
        public int ActionScriptXMLPt { get; set; }
        public virtual ActionTmpl ActionTmpl { get; set; }
    }
}
