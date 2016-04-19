using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class Datum
    {
        public int DataID { get; set; }
        public double Value { get; set; }
        public int Time { get; set; }
        public string Detailshort { get; set; }
        public string Detaillong { get; set; }
        public int ModificationTime { get; set; }
        public Nullable<int> BiasedTime { get; set; }
        public Nullable<byte> QDW_Flag { get; set; }
        public Nullable<int> ReservedInteger1 { get; set; }
        public Nullable<int> ReservedInteger2 { get; set; }
        public string ReservedVarchar1 { get; set; }
        public virtual DataHeader DataHeader { get; set; }
    }
}
