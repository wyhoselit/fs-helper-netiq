using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class ArchiveData
    {
        public int DataID { get; set; }
        public double Value { get; set; }
        public int Time { get; set; }
        public string Detailshort { get; set; }
        public string Detaillong { get; set; }
        public Nullable<int> BiasedTime { get; set; }
        public Nullable<byte> QDW_Flag { get; set; }
    }
}
