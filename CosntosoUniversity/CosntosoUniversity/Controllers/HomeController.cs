using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;

using CosntosoUniversity.DAL;
using CosntosoUniversity.Models;
using CosntosoUniversity.ViewModels;

namespace CosntosoUniversity.Controllers
{
    public class HomeController : Controller
    {
        private SchoolContext db = new SchoolContext();

        public ActionResult Index()
        {
            ViewBag.Message = "Welcome to Foreshow University!";

            return View();
        }

        public ActionResult About()
        {
            //The LINQ statement groups the student entities by enrollment date, 
            //calculates the number of entities in each group, 
            //and stores the results in a collection of EnrollmentDateGroup view model objects.

            //var data = from student in db.Students
            //           group student by student.EnrollmentDate into dateGroup
            //           select new EnrollmentDateGroup()
            //           {
            //               EnrollmentDate = dateGroup.Key,
            //               StudentCount = dateGroup.Count()
            //           };

            //return View(data);
            var query = "SELECT EnrollmentDate, Count(*) AS StudentCount"
                + " From PERSON "
                + " WHERE EnrollmentDate IS NOT NULL "
                + " GROUP BY EnrollmentDate";
            return View( db.Database.SqlQuery<EnrollmentDateGroup>(query));
        }
    }
}
