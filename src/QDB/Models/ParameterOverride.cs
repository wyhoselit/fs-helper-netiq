using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class ParameterOverride
    {
        public int overrideid { get; set; }
        public int entityid { get; set; }
        public int entitytype { get; set; }
        public int versid { get; set; }
        public string actionkp { get; set; }
        public string ksname { get; set; }
        public string propname { get; set; }
        public string proptype { get; set; }
        public Nullable<int> objid { get; set; }
        public int status { get; set; }
        public byte[] valuestamp { get; set; }
        public Nullable<int> parentjobid { get; set; }
        public int paramindex { get; set; }
        public string ksgname { get; set; }
        public byte[] rowstamp { get; set; }
        public int ismsaction { get; set; }
    }
}
