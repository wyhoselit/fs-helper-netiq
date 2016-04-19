using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class ArchiveDataPreserveList
    {
        public int DataID { get; set; }
        public string HiddenLegend { get; set; }
        public Nullable<bool> Preserve { get; set; }
    }
}
