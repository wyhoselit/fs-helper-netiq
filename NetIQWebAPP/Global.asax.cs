using System;
using System.Web;
using System.Web.Mvc;
using System.Web.Routing;
using Unity.Mvc3;

namespace NetIQWebAPP
{
    // Note: For instructions on enabling IIS6 or IIS7 classic mode,
    // visit http://go.microsoft.com/?LinkId=9394801

    public class MvcApplication : System.Web.HttpApplication
    {
        public static void RegisterGlobalFilters(GlobalFilterCollection filters)
        {
            filters.Add(new HandleErrorAttribute());
        }

        public static void RegisterRoutes(RouteCollection routes)
        {
            routes.IgnoreRoute("{resource}.axd/{*pathInfo}");

            routes.MapRoute(
                "Default", // Route name
                "{controller}/{action}/{id}", // URL with parameters
                new { controller = "Home", action = "Index", id = UrlParameter.Optional } // Parameter defaults
            );
        }

        protected void Application_Start()
        {
            AreaRegistration.RegisterAllAreas();

            RegisterGlobalFilters(GlobalFilters.Filters);
            RegisterRoutes(RouteTable.Routes);

            var tsmcContainer = TSMC.Models.ModelContainer.Instance;

            //var netiqWebappContainer = NetIQWebAPP.Models.ModelContainer.Instance;

            DependencyResolver.SetResolver(new UnityDependencyResolver(tsmcContainer));

            //DependencyResolver.SetResolver(new UnityDependencyResolver(netiqWebappContainer));
        }

        protected void Application_EndRequest(object sender, EventArgs e)
        {
            HttpContext context = HttpContext.Current;
            if (context.Response.Status.Substring(0, 3).Equals("401"))
            {
                context.Response.ClearContent();
                context.Response.Write("<h1>抱歉，您沒有權限進入此網站，請先登入TSMC網域。 </h1>");
                context.Response.Write("聯絡人: 史玉琴 732-4268 / 林威志 722-3214 ");
            }

        }
    }
}