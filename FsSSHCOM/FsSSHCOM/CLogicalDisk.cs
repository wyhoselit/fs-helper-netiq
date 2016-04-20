using System;
using System.Collections.Generic;
using System.Text;

namespace FsSSHCOM
{
    class CLogicalDisk
    {
        string this_name;
        string this_mountpt;
        string this_fsys;
        string this_size;

        public CLogicalDisk(){}

        public string Name
        {
            get { return this_name; }
            set { this_name = value; }
        }
        public string Mountpt
        {
            get { return this_mountpt; }
            set { this_mountpt = value; }
        }
        public string Fsys
        {
            get { return this_fsys; }
            set { this_fsys = value; }
        }
        public string Size
        {
            get { return this_size; }
            set { this_size = value; }
        }
    }
}
