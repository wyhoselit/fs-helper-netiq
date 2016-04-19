using System;
using System.Web.Mvc;
using System.Web.Security;
using TSMC.Repository;

namespace NetIQWebAPP.Models.Membership
{

    public class TSMCRoleProvider : RoleProvider
    {
        private readonly TSMCRepository _tsmcRepo = new TSMCRepository();

        public TSMCRoleProvider()
        {
            ApplicationName = "TSMC";
        }

        public override string[] GetRolesForUser(string username)
        {
            //get all of the roles for a particular user
            //return DependencyResolver.Current.GetService<IRoleProvider>().GetRolesForUser(username);
            return  _tsmcRepo.GetRoleForUser(username);
        }

        public override bool IsUserInRole(string username, string roleName)
        {
            //if user is a WebAdmin
            //else if user is a SystemAdmin
            //return true or false based on matching role
            //return DependencyResolver.Current.GetService<IRoleProvider>().IsUserInRole(username, roleName);
            return _tsmcRepo.IsUserInRole(username, roleName);
        }

        public override void AddUsersToRoles(string[] usernames, string[] roleNames)
        {
            throw new NotImplementedException();
        }

        public override sealed string ApplicationName { get; set; }

        public override void CreateRole(string roleName)
        {
            throw new NotImplementedException();
        }

        public override bool DeleteRole(string roleName, bool throwOnPopulatedRole)
        {
            throw new NotImplementedException();
        }

        public override string[] FindUsersInRole(string roleName, string usernameToMatch)
        {
            throw new NotImplementedException();
        }

        public override string[] GetAllRoles()
        {
            //get all of the available roles in the system
            //currently this is only a WebAdmin or a SystemAdmin
            throw new NotImplementedException();
        }

        public override string[] GetUsersInRole(string roleName)
        {
            throw new NotImplementedException();
        }

        public override void RemoveUsersFromRoles(string[] usernames, string[] roleNames)
        {
            throw new NotImplementedException();
        }

        public override bool RoleExists(string roleName)
        {
            throw new NotImplementedException();
        }
    }
}