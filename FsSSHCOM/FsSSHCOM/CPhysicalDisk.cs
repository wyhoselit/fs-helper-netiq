using System;
using System.Collections.Generic;
using System.Text;

namespace FsSSHCOM
{
    class CPhysicalDisk
    {
        string this_model;
        string this_name;
        string this_head;
        string this_sector;
        string this_cylinder;
        int this_psize;
 
        public CPhysicalDisk()
        {

        }

        public string Model{
            get{ return this.this_model;}
            set { this.this_model = value; }
        }
        public string Name{
            get { return this_name; }
            set { this_name = value; }
        }
        public string Head{
            get { return this_head; }
            set { this_head = value; }
        }
        public string Sector{
            get { return this_sector; }
            set { this_sector = value; }
        }
        public string Cylinder{
            get { return this_cylinder; }
            set { this_cylinder = value; }
        }
        public int PSize
        {
            get { return this_psize; }
            set { this_psize = value; }
        }
    }
}
