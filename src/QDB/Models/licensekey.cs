using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class licensekey
    {
        public int lid { get; set; }
        public byte[] lickey { get; set; }
        public int submittime { get; set; }
        public int status { get; set; }
    }
}
