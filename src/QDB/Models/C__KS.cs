using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class C__KS
    {
        public int KSID { get; set; }
        public string Name { get; set; }
        public string OriginKSName { get; set; }
        public Nullable<int> VersID { get; set; }
        public Nullable<int> LangID { get; set; }
        public int Status { get; set; }
        public int Platform { get; set; }
        public int CreateTime { get; set; }
        public byte[] CreateUserID { get; set; }
        public string Comment { get; set; }
        public int ModificationTime { get; set; }
        public Nullable<int> SourceID { get; set; }
        public string BuildID { get; set; }
        public Nullable<int> VirtualKSID { get; set; }
        public string Description { get; set; }
        public string Help { get; set; }
        public string Delimiter { get; set; }
        public string PathDelimiter { get; set; }
        public Nullable<int> KSDataSourceXMLPt { get; set; }
        public Nullable<int> KSParameterXMLPt { get; set; }
        public Nullable<int> KSScheduleXMLPt { get; set; }
        public Nullable<int> KSActionXMLPt { get; set; }
        public Nullable<int> KSAdvancedXMLPt { get; set; }
        public Nullable<int> KSObjListXMLPt { get; set; }
        public Nullable<int> ReservedInteger1 { get; set; }
        public Nullable<int> ReservedInteger2 { get; set; }
        public string ReservedVarchar { get; set; }
    }
}
