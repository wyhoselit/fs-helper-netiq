using Microsoft.Practices.Unity;
using TSMC.Repository;
namespace TSMC.Models
{
    public static class ModelContainer
    {
        private static IUnityContainer _Instance;

        static ModelContainer()
        {
            _Instance = new UnityContainer();
        }

        public static IUnityContainer Instance
        {
            get
            {
                _Instance.RegisterType<ITSMCRepository, TSMCRepository>(new HierarchicalLifetimeManager());
                _Instance.RegisterType<IRoleRepository, RoleRepository>(new HierarchicalLifetimeManager());
                _Instance.RegisterType<NetIQWebAPP.Repository.IQDBRepository, NetIQWebAPP.Repository.QDBRepository>(new HierarchicalLifetimeManager()); 
                return _Instance;
            }
        }
    }
}