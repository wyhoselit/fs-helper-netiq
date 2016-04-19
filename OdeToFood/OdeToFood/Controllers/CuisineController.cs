using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using OdeToFood.Infrastructure;

namespace OdeToFood.Controllers
{
    //[Authorize]
    [Log]
    public class CuisineController : Controller
    {
        //
        // GET: /Cuisine/
        //[HttpPost]
        //[Authorize]
        [HttpGet]
       
        public ActionResult Search(string name = "*") // <- 
        {

            throw new Exception("Oops!");

            if (name == "*")
            {
                //return RedirectToAction("Index", "Home");
                //return RedirectToRoute("cuisine", new { name = "Test" });
                //return Json(new { cuisineName=name}, JsonRequestBehavior.AllowGet);
            }
            
            name = Server.HtmlEncode(name);
            return Content("Yeah You're in cuisine, "  +name);

        }

    }
}
