using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class MProperty
    {
        public MProperty()
        {
            this.MPropertyValueBinaries = new List<MPropertyValueBinary>();
            this.MPropertyValueDatetimes = new List<MPropertyValueDatetime>();
            this.MPropertyValueFloats = new List<MPropertyValueFloat>();
            this.MPropertyValueInts = new List<MPropertyValueInt>();
            this.MPropertyValueStrings = new List<MPropertyValueString>();
            this.MPropertyValueTexts = new List<MPropertyValueText>();
        }

        public System.Guid PropID { get; set; }
        public string PropUName { get; set; }
        public string PropName { get; set; }
        public string PropDesc { get; set; }
        public int PropEntityType { get; set; }
        public int PropValueType { get; set; }
        public int Status { get; set; }
        public string PropValidation { get; set; }
        public Nullable<System.DateTime> ModTime { get; set; }
        public byte[] RowStamp { get; set; }
        public Nullable<int> Reserved1 { get; set; }
        public string Reserved2 { get; set; }
        public virtual MPropertyEntityType MPropertyEntityType { get; set; }
        public virtual ICollection<MPropertyValueBinary> MPropertyValueBinaries { get; set; }
        public virtual ICollection<MPropertyValueDatetime> MPropertyValueDatetimes { get; set; }
        public virtual ICollection<MPropertyValueFloat> MPropertyValueFloats { get; set; }
        public virtual ICollection<MPropertyValueInt> MPropertyValueInts { get; set; }
        public virtual ICollection<MPropertyValueString> MPropertyValueStrings { get; set; }
        public virtual ICollection<MPropertyValueText> MPropertyValueTexts { get; set; }
        public virtual MPropertyValueType MPropertyValueType { get; set; }
    }
}
