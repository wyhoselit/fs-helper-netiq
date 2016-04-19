using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using NetIQWebAPP.Models;
using NetIQWebAPP.ViewModels;

namespace NetIQWebAPP.Controllers
{
    public class HomeController : Controller
    {
        QDBEntities netIQDB = new QDBEntities();

        public ActionResult Index(int? rootid )
        {

            if (!rootid.HasValue)
            {
                rootid = 1;
            }
            var topGroup = from vh in netIQDB.ViewHierarchies
                           .Include("Object")
                           where vh.ParentObjID == rootid
                                 && vh.ViewID == 0
                                 && (vh.Object.ObjID != vh.Object.RootMachineObjID
                                    || vh.Object.RootMachineObjID.HasValue == false
                                 )
                                 select vh;
            List<TopGroup> topGroups = new List<TopGroup>();

            foreach (var item in topGroup)
            {
                topGroups.Add(
                        new TopGroup{
                           ObjID = item.ObjID,
                           Name =  item.Object.Name,
                           Machines =  GetMachine(new TopGroup { 
                                            ObjID= item.ObjID, 
                                            Name = item.Object.Name })
                        }
                );

                
            }

            ViewBag.Message += "NetIQ Group List";

            return View(topGroups);
        }
        public ActionResult Browse()
        {
            return View();
        }

        private List<Machine> GetMachine(TopGroup g)
        {
            
            var lists = from vh in netIQDB.ViewHierarchies
                           .Include("Object")
                        where vh.ParentObjID == g.ObjID
                                && vh.ViewID == 0
                                &&
                                (
                                vh.Object.ObjID == vh.Object.RootMachineObjID
                                || vh.Object.RootMachineObjID.HasValue == false
                                )

                          select vh;

            List<Machine> servers = new List<Machine>();
            foreach (var item in lists)
            {
                if (item.Object.ObjID == item.Object.RootMachineObjID)
                {
                    Machine m = new Machine
                    {
                        MachObjID = item.Object.ObjID,
                        Name = item.Object.Name,
                        TopGroupID = g.ObjID,
                        TopGroupName = g.Name
                    };
                    servers.Add(m);

                }
                else
                {
                    servers.AddRange( GetMachine(new TopGroup {  ObjID = item.Object.ObjID, Name =item.Object.Name }));
                }
                
            }
            return servers;

        }


        public ActionResult About()
        {
            return View();
        }
    }
}
