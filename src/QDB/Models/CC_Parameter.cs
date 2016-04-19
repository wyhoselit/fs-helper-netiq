using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class CC_Parameter
    {
        public int ParamID { get; set; }
        public string ParamName { get; set; }
        public string Format { get; set; }
        public string ValueStr { get; set; }
        public Nullable<int> ValueInt { get; set; }
        public Nullable<double> ValueFloat { get; set; }
        public Nullable<int> ValueDatetime { get; set; }
    }
}
