using NetIQWebAPP.Models;
using TSMC.Models;

namespace TSMC.ViewModels
{
    public class ViewRole
    {
        private Role _role;

        private QDBObject _rootObj;

        public Role Role
        {
            get { return _role; }
            set { _role = value; }
        }
        public QDBObject Root
        {
            get { return _rootObj; }
            set { _rootObj = value; }
        }
    }
}