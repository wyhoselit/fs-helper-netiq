using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using TSMC.Models;
using NetIQWebAPP.Models;

namespace TSMC.ViewModels
{
    public class ViewRole
    {
        private Role _role;

        public Role Role
        {
            get { return _role; }
            set { _role = value; }
        }
        private QDBObject _rootObj;

        public QDBObject Root
        {
            get { return _rootObj; }
            set { _rootObj = value; }
        }

        
    }
}
