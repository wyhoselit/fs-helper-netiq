using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class vDataHeaderXML
    {
        public int DataID { get; set; }
        public int JobID { get; set; }
        public string RawKSName { get; set; }
        public string ModKSName { get; set; }
        public string ModLegend { get; set; }
        public string KSLegend { get; set; }
        public string Units { get; set; }
        public string MachineName { get; set; }
        public string ServerName { get; set; }
        public string ObjectName { get; set; }
        public int MachineObjID { get; set; }
        public Nullable<int> ServerObjID { get; set; }
        public Nullable<int> ObjID { get; set; }
        public string DynamicLegendXML { get; set; }
        public string SchemaXML { get; set; }
        public int ModificationTime { get; set; }
    }
}
