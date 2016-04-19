using TSMC.Models;

namespace TSMC.ViewModels
{
    public class ViewMaillist
    {
        private Maillist _maillist = new Maillist();
        private Employee _employee = new Employee();
        private Department _dept = new Department();

        public virtual Maillist maillist
        {
            get
            {
                return _maillist ?? new Maillist();
            }
            set
            {
                _maillist = value;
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