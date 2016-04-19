using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class blob
    {
        public int blobid { get; set; }
        public string comment { get; set; }
        public byte[] image { get; set; }
    }
}
