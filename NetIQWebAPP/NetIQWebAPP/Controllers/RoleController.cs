using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.Mvc;
using NetIQWebAPP.ViewModels;
using TSMC.Models;
using TSMC.Repository;
using TSMC.ViewModels;

namespace NetIQWebAPP.Controllers
{
    [Authorize(Roles = "MaillistAdm")]
    public class RoleController : Controller
    {
        //
        // GET: /Role/
        private TSMCRepository _tsmcRepo = new TSMCRepository();

        private RoleRepository _roleRepo = new RoleRepository();

        public ActionResult Index()
        {
            if (!_tsmcRepo.IsUserInRole(User.Identity.Name, "MaillistAdm"))
            {
                //Denied.
                return new RedirectResult("~/Home/Denied");
            }

            ViewBag.isAdmin = _tsmcRepo.IsUserInRole(User.Identity.Name, "MaillistAdm");
            return View();
        }

        public ActionResult Rolelist(JQueryDataTableParamModel param)
        {
            //http://www.codeproject.com/Articles/155422/jQuery-DataTables-and-ASP-NET-MVC-Integration-Part
            var _allRoles = _roleRepo.GetAllRole();

            IEnumerable<ViewRole> filteredRoles;

            if (!string.IsNullOrEmpty(param.sSearch))
            {
                filteredRoles = _allRoles.Where(r =>
                                        r.Role.RoleName.ToLower().Contains(param.sSearch.ToLower())
                                        || r.Root.Name.ToLower().Contains(param.sSearch.ToLower())
                                        || param.sSearch == ((r.Role.active) ? "啟用" : "停用")
                    );
            }
            else
            {
                filteredRoles = _allRoles;
            }
            var sortColumnIndex = Convert.ToInt32(Request["iSortCol_0"]);
            Func<ViewRole, string> orderingFunction = (r => sortColumnIndex == 1 ? r.Role.RoleName :
                                                                sortColumnIndex == 2 ? r.Root.Name :
                                                                (r.Role.active) ? "1" : "0");
            var sortDirection = Request["sSortDir_0"]; // asc or desc
            if (sortDirection == "asc")
            {
                filteredRoles = filteredRoles.OrderBy(orderingFunction);
            }
            else
            {
                filteredRoles = filteredRoles.OrderByDescending(orderingFunction);
            }

            var displayedRoles = filteredRoles;

            if (param.iDisplayLength > 0)
            {
                displayedRoles = displayedRoles
                                                .Skip(param.iDisplayStart)
                                                .Take(param.iDisplayLength);
            }

            var result = displayedRoles.Select(r => new string[] {
                                                                                        r.Role.RoleId.ToString()
                                                                                        ,r.Role.RoleName
                                                                                        , r.Root.Name
                                                                                        ,(r.Role.active)? "啟用":"停用"
            });

            return Json(new
            {
                sEcho = param.sEcho,
                iTotalRecords = _allRoles.Count(),
                iTotalDisplayRecords = filteredRoles.Count(),
                aaData = result
            },
                    JsonRequestBehavior.AllowGet);
        }

        [HttpPost]
        public ActionResult MemberUpdate(int roleid, string deptid, string empid, Boolean ischeck)
        {
            if (!_tsmcRepo.IsUserInRole(User.Identity.Name, "MaillistAdm"))
            {
                //Denied.
                return new RedirectResult("~/Home/Denied");
            }
            var _optStatus = _roleRepo.MemberUpdate(roleid, deptid, empid, ischeck);
            return Json(_optStatus, JsonRequestBehavior.AllowGet);
        }

        public ActionResult TSMCEMP(int roleid, string deptid)
        {
            if (!_tsmcRepo.IsUserInRole(User.Identity.Name, "MaillistAdm"))
            {
                //Denied.
                return new RedirectResult("~/Home/Denied");
            }
            var role = _roleRepo.GetRole(roleid);
            var member = new List<ViewMembers>();
            if (role != null)
            {
                ViewBag.RoleName = role.RoleName;
                ViewBag.RoleId = roleid;
                ViewBag.DeptID = deptid;

                member = _roleRepo.GetTSMCEmp(roleid, deptid);
            }
            return PartialView(member);
        }

        public ActionResult TSMCDEPT(int roleid)
        {
            if (!_tsmcRepo.IsUserInRole(User.Identity.Name, "MaillistAdm"))
            {
                //Denied.
                return new RedirectResult("~/Home/Denied");
            }
            var role = _roleRepo.GetRole(roleid);

            var dep = new List<ViewMembers>();
            if (role != null)
            {
                ViewBag.RoleName = role.RoleName;
                ViewBag.RoleId = roleid;

                dep = _roleRepo.GetTSMCDept(roleid);
            }

            return PartialView(dep);
        }

        #region Role actions

        [HttpPost]
        public JsonResult GetRootList()
        {
            //http://gunbladeiv.blogspot.tw/2011/06/part-2-mvc-3-and-datatables-with-inline.html
            try
            {
                var rootids = _roleRepo.GetGroupList().Groups.Select(
                    r => new string[] { r.ObjID.ToString(), r.Name.ToString() });
                return Json(rootids);
            }
            catch (Exception ex)
            {
                Response.Write("Error with Message : " + ex.Message);
                Response.StatusCode = 404;
                Response.End();
                return Json(new { Result = "ERROR", Message = ex.Message });
            }
        }

        [HttpPost]
        public JsonResult GetRootIdOptions()
        {
            try
            {
                var rootids = _roleRepo.GetGroupList().Groups.Select(
                    r => new { DisplayText = r.Name, Value = r.ObjID });
                return Json(new { Result = "OK", Options = rootids });
            }
            catch (Exception ex)
            {
                return Json(new { Result = "ERROR", Message = ex.Message });
            }
        }

        [HttpPost]
        public JsonResult UpdateRole(Role role)
        {
            try
            {
                if (!ModelState.IsValid)
                {
                    return Json(new { Result = "ERROR", Message = "Form is not valid! Please correct it and try again." });
                }

                var addedRole = _roleRepo.AddRole(role);
                return Json(new { Result = "OK", Record = addedRole.OperationID });
            }
            catch (Exception ex)
            {
                return Json(new { Result = "ERROR", Message = ex.Message });
            }
        }

        #endregion Role actions

        #region "CRUD operations"

        /// <summary>
        /// Method called but plugin when a row is deleted
        /// </summary>
        /// <param name="id">Id of the row</param>
        /// <returns>"ok" if delete is successfully performed - any other value will be considered as an error mesage on the client-side</returns>
        public string DeleteData(int id)
        {
            try
            {
                var role = _roleRepo.GetAllRole().FirstOrDefault(r => r.Role.rootid == id);
                if (role == null)
                    return "Role cannot be found";
                _roleRepo.GetAllRole().Remove(role);

                return "ok";
            }
            catch (Exception ex)
            {
                return ex.Message;
            }
        }

        /// <summary>
        /// Action that updates data
        /// </summary>
        /// <param name="id">Id of the record</param>
        /// <param name="value">Value that shoudl be set</param>
        /// <param name="rowId">Id of the row</param>
        /// <param name="columnPosition">Position of the column(hidden columns are not counted)</param>
        /// <param name="columnId">Position of the column(hidden columns are counted)</param>
        /// <param name="columnName">Name of the column</param>
        /// <returns>value if update suceed - any other value will be considered as an error message on the client-side</returns>
        public string UpdateData(int id, string value, int? rowId, int? columnPosition, int? columnId, string columnName)
        {
            if (!_tsmcRepo.IsUserInRole(User.Identity.Name, "MaillistAdm"))
            {
                //Denied.
                return "No Permission  to do this";
            }
            var roles = _roleRepo.GetAllRole();

            if (columnName == "RoleName" && roles.Any(r => r.Role.RoleName.ToLower().Equals(value.ToLower())))
                return "Role with a name '" + value + "' already exists";
            var role = roles.FirstOrDefault(r => r.Role.RoleId == id).Role;
            if (role == null)
            {
                return "Role with an id = " + id + " does not exists";
            }
            TSMC.Models.OperationStatus _optState = new TSMC.Models.OperationStatus { Status = true };
            string returnVar = String.Empty;

            switch (columnName)
            {
                case "RoleName":
                    role.RoleName = value;
                    _optState = _roleRepo.AddRole(role);
                    returnVar = role.RoleName;
                    break;

                case "rootid":
                    role.rootid = Convert.ToInt32(value);
                    _optState = _roleRepo.AddRole(role);
                    returnVar = _roleRepo.GetQDBObject(role.rootid).Name;
                    break;

                case "active":
                    role.active = (value == "0") ? false : true;
                    _optState = _roleRepo.AddRole(role);
                    returnVar = (role.active) ? "啟用" : "停用";
                    break;

                default:
                    break;
            }

            if (!_optState.Status)
            {
                returnVar = _optState.Message;
            }
            return returnVar;
        }

        public int AddData(Role _role)
        {
            //_role.active = (_role.active == "1") ? true : false;
            if (!_tsmcRepo.IsUserInRole(User.Identity.Name, "MaillistAdm"))
            {
                //Denied.
                Response.Write("No Permission");
                Response.StatusCode = 404;
                Response.End();
                return -1;
            }
            OperationStatus optStatus = _roleRepo.AddRole(_role);
            if (!optStatus.Status)
            {
                Response.Write("Error with Message : " + optStatus.Message);
                Response.StatusCode = 404;
                Response.End();
                return -1;
            }
            Role addRole = (Role)optStatus.OperationID;
            return addRole.RoleId;
        }

        #endregion "CRUD operations"
    }
}