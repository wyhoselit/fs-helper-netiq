using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace NetIQWebAPP.ViewModels
{
    public class TopGroups
    {
        public List<TopGroup> Groups { get; set; }

    }

 

    public class TopGroup
    {
        public int ObjID { get; set; }
        public string Name { get; set; }

        public List<Machine> Machines { get; set; }
        //http://stackoverflow.com/questions/732281/expressing-recursion-in-linq



    }

    public class Machine
    {
        public int MachObjID { get; set; }
        public string Name { get; set; }
        public int TopGroupID { get; set; }
        public string TopGroupName { get; set; }
    }


}