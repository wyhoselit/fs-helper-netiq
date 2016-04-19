using System;
using System.DirectoryServices;
using System.Collections;

namespace InstallFSKPI
{
	/// <summary>
	/// Summary description for IISManager.
	/// </summary>
	public class IISManager
	{
		/// <summary>
		///		Constructor
		/// </summary>
		/// <param name="serverName">Name of the IIS Server</param>
		public IISManager(string serverName)
		{
			_serverName = serverName;
		}
		/// <summary>
		///		Default constructor uses localhost as default server
		/// </summary>
		public IISManager()
		{
			_serverName = "localhost";
		}
	
		/// <summary>
		///		Connect to IISServer
		/// </summary>
		public void Connect()
		{
            try
			{
				_iisServer = new DirectoryEntry("IIS://" + _serverName + "/W3SVC/1");
			}
			catch (Exception e)
			{
				throw new Exception("Could not connect to: " + _serverName,e);
			}
		}

        public Hashtable GetDetail()
        {
            //http://www.dotnetjunkies.com/WebLog/razor/archive/2004/12/15/37118.aspx
            DirectoryEntry folderRoot = _iisServer.Children.Find("Root", VirDirSchemaName);
            DirectoryEntries ent =  folderRoot.Children;

            Hashtable fskpi = new Hashtable ();

            foreach (DirectoryEntry d in ent)
            {
                switch  (d.Name)
                {
                    case "fskpi":
                    case "kpi":
                            fskpi.Add("virtualdir", d.Name);
                            fskpi.Add("path", d.Properties["Path"][0]);
                        break;
                }
            }
            return fskpi;
        }
		/// <summary>
		///		Create a virtual directory
		/// </summary>
		/// <param name="nameDirectory">Name of the new virtual directory</param>
		/// <param name="realPath">Path of the directory</param>
		public void CreateVirtualDirectory(string nameDirectory,string realPath)
		{	
			DirectoryEntry folderRoot = _iisServer.Children.Find("Root",VirDirSchemaName);
			try
			{

				DirectoryEntry newVirDir = folderRoot.Children.Add(nameDirectory,VirDirSchemaName);
                

                // Set Properties
                newVirDir.Properties["AccessRead"][0] = true; //.Add(true);
                newVirDir.Properties["Path"][0] = realPath; // .Add(realPath);
                newVirDir.Properties["AccessScript"][0] = true;
                //http://michaelsync.net/2005/12/01/iis-6-virtual-directories-management-with-c
//                newVirDir.Properties["DefaultDoc"].Add("default.htm,default.aspx,default.asp,default.html,index.html");
                // Save Changes
                newVirDir.CommitChanges();
                // Create a Application
				newVirDir.Invoke("AppCreate",true);

				folderRoot.CommitChanges();
				_iisServer.CommitChanges();
               
			}
			catch (Exception e)
			{
                throw new Exception("Virtual Directory " + nameDirectory + " Already Exists" + "\n Path: " + realPath + "\n" + e.Message, e);
			}
		}
		
		#region Properties
		public string ServerName
		{
			get
			{
				return _serverName;
			}
			set
			{
				_serverName = value;
			}
		}

        #endregion
		
		public static string VirDirSchemaName = "IIsWebVirtualDir";
		
		#region Private Members	
        private string _serverName;
		private DirectoryEntry _iisServer;

		#endregion
	}


}
