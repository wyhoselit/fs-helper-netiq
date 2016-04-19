using TSMC.Models;

namespace TSMC.ViewModels
{
    public class ViewMaillist
    {
        private Department _dept = new Department();
        private Employee _employee = new Employee();
        private Maillist _maillist = new Maillist();

        public virtual Department department
        {
            get { return _dept; }
            set { _dept = value; }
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
    }
}