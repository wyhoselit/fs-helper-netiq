using System;
using System.Collections.Generic;
using System.Data;
using System.Data.Entity;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using CosntosoUniversity.Models;
using PagedList;
using CosntosoUniversity.DAL;

namespace CosntosoUniversity.Controllers
{ 
    public class StudentController : Controller
    {
        //private SchoolContext db = new SchoolContext();
        //private IStudentRepository studentRepository;
        private IStudentRepository studentRepository;

        //The default constructor creates a new context instance, 
        //and an optional constructor allows the caller to pass in a context instance.

        // (If you were using dependency injection, or DI, 
        // you wouldn't need the default constructor 
        // because the DI software would ensure 
        // that the correct repository object would always be provided.)
        public StudentController()
        {
            this.studentRepository = new StudentRepository(new SchoolContext());
              //this.studentRepository = new StudentRepository(new SchoolContext());
        }

        public StudentController(IStudentRepository studentRepository)
        {
            this.studentRepository = studentRepository;
        }

        //
        // GET: /Student/

        public ViewResult Index(
            string sortOrder, 
            string searchString
            , string currentFilter
            ,int? page)
        {
            ViewBag.CurrentSort = sortOrder;
            ViewBag.NameSortParm = String.IsNullOrEmpty(sortOrder) ? "Name desc" : "";
            ViewBag.DateSortParm = sortOrder == "Date" ? "Date desc" : "Date";

            if (Request.HttpMethod == "GET")
            {
                searchString = currentFilter;
            }
            else
            {
                page = 1;
            }
            ViewBag.CurrentFilter = searchString;

            var students = from s in studentRepository.GetStudents()
                           select s;

            //Note The .NET Framework implementation of the Contains method 
            //returns all rows when you pass an empty string to it, 
            //but the Entity Framework provider for SQL Server Compact 4.0 
            //returns zero rows for empty strings. 
            //Therefore the code in the example 
            //(putting the Where statement inside an if statement) 
            //makes sure that you get the same results for all versions of SQL Server. 


            if (!String.IsNullOrEmpty(searchString))
            {
                students = students.Where(
                    s=> s.LastName.ToUpper().Contains(searchString.ToUpper())
                        || s.FirstMidName.ToUpper().Contains(searchString.ToUpper())
                       // || String.IsNullOrEmpty(searchString) == null
                    );

            }

            switch (sortOrder)
            {
                case "Name desc":
                    students = students.OrderByDescending(s => s.LastName);
                    break;
                case "Date":
                    students = students.OrderBy(s => s.EnrollmentDate);
                    break;
                case "Date desc":
                    students = students.OrderByDescending(s => s.EnrollmentDate);
                    break;
                default:
                    students = students.OrderBy(s => s.LastName);
                    break;

            }

            //The method uses LINQ to Entities to specify the column to sort by. 
            //The code creates an IQueryable variable before the switch statement,
            //modifies it in the switch statement, and calls the ToList method 
            //after the switch statement. 
            //When you create and modify IQueryable variables, 
            //no query is sent to the database. The query is not executed 
            //until you convert the IQueryable object into a collection 
            //by calling a method such as ToList. 
            //Therefore, this code results in a single query 
            //that is not executed until the return View statement.
            int pageSize = 3;
            int pageNumber = (page ?? 1);

            return View(students.ToPagedList(pageNumber,pageSize) );
        }

        //
        // GET: /Student/Details/5

        public ViewResult Details(int id)
        {
            //The code uses the Find method to retrieve a single Student entity corresponding 
            //to the key value that's passed to the method as the id parameter. 

            Student student = studentRepository.GetStudentByID(id); //db.Students.Find(id);
            return View(student);
        }

        //
        // GET: /Student/Create

        public ActionResult Create()
        {
            return View();
        } 

        //
        // POST: /Student/Create

        [HttpPost]
        public ActionResult Create(Student student)
        {
           // the following code to add a try-catch block to the scaffolded method:
            try {

                if (ModelState.IsValid)
                {
                    studentRepository.InsertStudent(student); //db.Students.Add(student);
                    studentRepository.Save(); //db.SaveChanges();
                    return RedirectToAction("Index");
                }
            
            }
            catch (DataException) { 
                //Log the error (add a variable name after DataException)
                ModelState.AddModelError("", "Unable to save changes. Try again, and if the problem persists see your system administrator.");

            }


            return View(student);
        }
        
        //
        // GET: /Student/Edit/5
 
        public ActionResult Edit(int id)
        {
            //Student student = db.Students.Find(id);
            Student student = studentRepository.GetStudentByID(id);
            return View(student);
        }

        //
        // POST: /Student/Edit/5

        [HttpPost]
        public ActionResult Edit(Student student)
        {
            try
            {


                if (ModelState.IsValid)
                {
                    //db.Entry(student).State = EntityState.Modified;
                    //db.SaveChanges();
                    studentRepository.UpdateStudent(student);
                    studentRepository.Save();
                    return RedirectToAction("Index");
                }
            }
            catch (DataException)
            {
                //Log the error (add a variable name after DataException)
                ModelState.AddModelError("", "Unable to save changes. Try again, and if the problem perists see your system administrator.");
            }
            return View(student);
        }

        //
        // GET: /Student/Delete/5
 
        public ActionResult Delete(int id, bool? saveChangesError)
        {
            if (saveChangesError.GetValueOrDefault())
            {
                ViewBag.ErrorMessage = "Unable to save changes. Try again, and if the problem perists see your system administrator.";
            }
            Student student = studentRepository.GetStudentByID(id); //db.Students.Find(id);
            return View(student);
        }

        //
        // POST: /Student/Delete/5

        [HttpPost, ActionName("Delete")]
        public ActionResult DeleteConfirmed(int id)
        {
            try
            {
                Student student = studentRepository.GetStudentByID(id); //db.Students.Find(id);
                //db.Students.Remove(student);
                //db.SaveChanges();
                studentRepository.DeleteStudent(id);
                studentRepository.Save();
            }
            catch (DataException)
            { 
                //Log the error (add a variable name after DataException
                return RedirectToAction("Delete",
                    new System.Web.Routing.RouteValueDictionary { 
                    {"id",id},
                    {"saveChangesError", true}
                    });
            }

            return RedirectToAction("Index");
        }

        protected override void Dispose(bool disposing)
        {
            //db.Dispose();
            studentRepository.Dispose();
            base.Dispose(disposing);
        }
    }
}