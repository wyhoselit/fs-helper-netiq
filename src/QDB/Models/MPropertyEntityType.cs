using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class MPropertyEntityType
    {
        public MPropertyEntityType()
        {
            this.MProperties = new List<MProperty>();
        }

        public int PropEntityType { get; set; }
        public string PropEntityName { get; set; }
        public virtual ICollection<MProperty> MProperties { get; set; }
    }
}
