using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;

namespace NetIQ.Portal.MVC3.Controllers
{
    public class HelloWorldController : Controller
    {
        //
        // GET: /HelloWorld/

        //public ActionResult Index()
        //{
        //    return View();
           
        //}

        public string Index()
        {
            return "This is my <B>default</b> action...";
        }
        public string Welcome()
        {
            return "This is the Welcome action method...";
        }
    }
}
