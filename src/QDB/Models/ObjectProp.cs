using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class ObjectProp
    {
        public int ObjID { get; set; }
        public string Name { get; set; }
        public string Format { get; set; }
        public string ValueStr { get; set; }
        public Nullable<int> ValueInt { get; set; }
        public Nullable<double> ValueFloat { get; set; }
        public Nullable<int> ValueDatetime { get; set; }
        public int Status { get; set; }
        public Nullable<int> ViewID { get; set; }
        public Nullable<int> MachineObjID { get; set; }
    }
}
