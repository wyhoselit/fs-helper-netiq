using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class Component
    {
        public Component()
        {
            this.ObjectTypes = new List<ObjectType>();
        }

        public int ComponentID { get; set; }
        public string Name { get; set; }
        public virtual ICollection<ObjectType> ObjectTypes { get; set; }
    }
}
