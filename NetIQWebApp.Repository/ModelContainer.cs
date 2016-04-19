using Microsoft.Practices.Unity;
using NetIQWebAPP.Repository;

namespace NetIQWebAPP.Models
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
                _Instance.RegisterType<IQDBRepository, QDBRepository>(new HierarchicalLifetimeManager());
                return _Instance;
            }
        }
    }
}