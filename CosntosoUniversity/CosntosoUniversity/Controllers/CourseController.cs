using System;
using System.Collections.Generic;
using System.Data;
using System.Data.Entity;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using CosntosoUniversity.Models;
using CosntosoUniversity.DAL;

namespace CosntosoUniversity.Controllers
{ 
    public class CourseController : Controller
    {
        //private SchoolContext db = new SchoolContext();
        private UnitOfWork unitOfWork = new UnitOfWork();
        //
        // GET: /Course/

        //public ViewResult Index()
        //{
        //    //var courses = db.Courses.Include(c => c.Department);
        //    //var courses = unitOfWork.CourseRepository.Get(inclueProperties: "Department");
        //    var courses = unitOfWork.CourseRepository.Get();
        //    return View(courses.ToList());
        //}

        public ActionResult Index(int? SelectedDepartment)
        {
            var departments = unitOfWork.DepartmentRepository.Get(
            orderBy: q => q.OrderBy(d=> d.Name)
                );
            ViewBag.SelectedDepartment = new SelectList(departments,
                "DepartmentID"
                , "Name", SelectedDepartment);
            int departmentID = SelectedDepartment.GetValueOrDefault();

            return View(
                unitOfWork.CourseRepository.Get(
                filter: d =>!SelectedDepartment.HasValue || d.DepartmentID == departmentID,
                orderBy: q => q.OrderBy(d=> d.CourseID),
                inclueProperties: "Department")
                );
        }

        //
        // GET: /Course/Details/5

        public ViewResult Details(int id)
        {
            //Course course = db.Courses.Find(id);
            //Course course = unitOfWork.CourseRepository.GetByID(id);;
            //return View(course);

            var query = "SELECT * FROM Course WHERE CourseID=@p0";
            return View(unitOfWork.CourseRepository.GetWithRawSql(query, id).Single());
        }

        //
        // GET: /Course/Create

        public ActionResult Create()
        {
            PopulateDepartmentsDropDownList();
            return View();
        }

        //
        // POST: /Course/Create

        [HttpPost]
        public ActionResult Create(Course course)
        {
            try
            {
                if (ModelState.IsValid)
                {
                    unitOfWork.CourseRepository.Insert(course); //db.Courses.Add(course);
                    unitOfWork.Save(); //db.SaveChanges();
                    return RedirectToAction("Index");
                }
            }
            catch (DataException)
            {
                
                //Log the error (add a virable name after DataExeption
                ModelState.AddModelError("",
                    "Unable to save changes. Try Again, and if the problem persists, contact to system admin");

            }
            PopulateDepartmentsDropDownList(course.DepartmentID);
            return View(course);
        }
        
        //
        // GET: /Course/Edit/5
 
        public ActionResult Edit(int id)
        {
            Course course = unitOfWork.CourseRepository.GetByID(id); // db.Courses.Find(id);
            PopulateDepartmentsDropDownList(course.DepartmentID);
            return View(course);
        }

        //
        // POST: /Course/Edit/5

        [HttpPost]
        public ActionResult Edit(Course course)
        {
            try
            {
                if (ModelState.IsValid)
                {
                    //db.Entry(course).State = EntityState.Modified;
                    //db.SaveChanges();
                    unitOfWork.CourseRepository.Update(course);
                    unitOfWork.Save();
                    return RedirectToAction("Index");
                }

            }
            catch (DataException)
            {
                //Log the error (add a virable name after DataExeption
                ModelState.AddModelError("",
                    "Unable to save changes. Try Again, and if the problem persists, contact to system admin");
            }

            PopulateDepartmentsDropDownList(course.DepartmentID);
            return View(course);
        }
        
        //The PopulateDepartmentsDropDownList method 
        //gets a list of all departments sorted by name,
        //creates a SelectList collection for a drop-down list, 
        //and passes the collection to the view 
        //in a ViewBag property. 

        private void PopulateDepartmentsDropDownList(object selectedDepartment = null)
        {
        //    var departmentsQuery = from d in db.Departments
        //                           orderby d.Name
        //                           select d;
            var departmentsQuery = unitOfWork.DepartmentRepository
                .Get(orderBy: q=> q.OrderBy(d=>d.Name));

            ViewBag.DepartmentID = new SelectList(departmentsQuery, "DepartmentID", "Name", selectedDepartment);
        } 



        //
        // GET: /Course/Delete/5
 
        public ActionResult Delete(int id)
        {
            Course course = unitOfWork.CourseRepository.GetByID(id); // db.Courses.Find(id);
            return View(course);
        }

        //
        // POST: /Course/Delete/5

        [HttpPost, ActionName("Delete")]
        public ActionResult DeleteConfirmed(int id)
        {
            Course course = unitOfWork.CourseRepository.GetByID(id);  // db.Courses.Find(id);
            //db.Courses.Remove(course);
            //db.SaveChanges();
            unitOfWork.CourseRepository.Delete(id);
            unitOfWork.Save();
            return RedirectToAction("Index");
        }


        public ActionResult UpdateCourseCredits(int? multiplier)
        {
            if (multiplier != null)
            {
                ViewBag.RowsAffected = unitOfWork.CourseRepository.UpdateCourseCredits(multiplier.Value);
            }
            return View();
        }

        protected override void Dispose(bool disposing)
        {
            unitOfWork.Dispose(); //db.Dispose();
            base.Dispose(disposing);
        }
    }
}