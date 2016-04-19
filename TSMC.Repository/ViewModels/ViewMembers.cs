using TSMC.Models;

namespace TSMC.ViewModels
{
    public class ViewMembers
    {
        private RoleMember _roleMember = new RoleMember();
        private Role _role = new Role();
        private Employee _employee = new Employee();
        private Department _dept = new Department();

        public virtual RoleMember roleMember
        {
            get
            {
                return _roleMember ?? new RoleMember();
            }
            set
            {
                _roleMember = value;
            }
        }

        public virtual Role Role
        {
            get
            {
                return _role ?? new Role();
            }
            set
            {
                _role = value;
            }
        }

        public virtual Employee employee
        {
            get
            {
                return _employee;
            }
            set
            {
                _employee = value;
            }
        }

        public virtual Department department
        {
            get { return _dept; }
            set { _dept = value; }
        }
    }
}