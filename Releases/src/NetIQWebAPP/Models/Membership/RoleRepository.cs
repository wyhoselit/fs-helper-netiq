using TSMC.Repository;

namespace NetIQWebAPP.Models.Membership
{
    public class RoleRepository : IRoleProvider
    {
        private readonly TSMCRepository _tsmcRepo = new TSMCRepository();

        public bool IsUserInRole(string username, string roleName)
        {
            return _tsmcRepo.IsUserInRole(username, roleName);
        }

        public string[] GetRolesForUser(string username)
        {
            return _tsmcRepo.GetRoleForUser(username);
        }
    }
}