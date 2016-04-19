using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class MPropertyValueType
    {
        public MPropertyValueType()
        {
            this.MProperties = new List<MProperty>();
        }

        public int PropValueType { get; set; }
        public string PropValueName { get; set; }
        public virtual ICollection<MProperty> MProperties { get; set; }
    }
}
