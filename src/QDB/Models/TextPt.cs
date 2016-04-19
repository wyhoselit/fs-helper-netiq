using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class TextPt
    {
        public int TextPointerID { get; set; }
        public string TextField { get; set; }
        public int CreateTime { get; set; }
        public int ModificationTime { get; set; }
        public Nullable<byte> QDW_Flag { get; set; }
    }
}
