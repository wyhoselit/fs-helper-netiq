using System;
using System.IO;
using System.Text.RegularExpressions;
using Foreshow.Reports.QDB.Install.ReportService2005;

namespace Foreshow.Reports.QDB.Install
{
    partial class Form1
    {
        /// <summary>
        /// Variable to hold the webservice client to access the reporting server.
        /// </summary>
        private ReportingService2005 _rs = new ReportingService2005();

        /// <summary>
        /// Variable to hold the properties of finditems.
        /// </summary>
        private CatalogItem[] _returnedItems;

        #region [Create RS DataSource]

        private string ReportingServiceVersion()
        {
            try
            {
                //http://msdn.microsoft.com/en-us/library/aa258542(v=sql.80).aspx
                ConnectReportingService();

                //set server info header
                _rs.ServerInfoHeaderValue = new ServerInfoHeader();

                //make a call to the webservice
                CatalogItem[] items = _rs.ListChildren("/", false);
                return _rs.ServerInfoHeaderValue.ReportServerVersionNumber;
            }
            catch (System.Web.Services.Protocols.SoapException _exception)
            {
                _error = true;
                //MessageBox.Show("Connect Reporting Service Error \n\n" + _exception.Message, "Error", MessageBoxButtons.OK, MessageBoxIcon.Error);
                _errmsg += "Get Version  Failed \n\n" + _exception.Message + "\n\n";
                // throw new Exception("Create Datasource \n\n" + _exception);
                myLogger.Add("Get SSRS Version Failed \n\n" + _exception.Message + "\n\n");

                return "00000";
            }
            catch (Exception _e)
            {
                _error = true;
                myLogger.Add("Exception @Version in Reporting Service.\n\n" + _e.Message + "\n\n");
                return "00000";
            }
        }

        private void ConnectReportingService()
        {
            try
            {
                if (RSServer.Text.Length == 0) return;
                else
                    _rs.Url = "http://" + RSServer.Text + "/ReportServer/ReportService2005.asmx";
                myLogger.Add("Connect to Reporting Service " + "http://" + RSServer.Text + "/ReportServer/ReportService2005.asmx");

                if (RSautentication.SelectedValue.ToString() == "WEB")
                {
                    myLogger.Add("使用者名稱：" + RSUser.Text + " 登入");
                    _rs.Credentials = new System.Net.NetworkCredential(RSUser.Text, RSPassword.Text);
                }
                else
                {
                    myLogger.Add("Windows 認證登入");
                    _rs.Credentials = System.Net.CredentialCache.DefaultCredentials;
                }
            }
            catch (System.Web.Services.Protocols.SoapException _exception)
            {
                _error = true;
                //MessageBox.Show("Connect Reporting Service Error \n\n" + _exception.Message, "Error", MessageBoxButtons.OK, MessageBoxIcon.Error);
                _errmsg += "Connect Reporting Service Failed \n\n" + _exception.Message + "\n\n";
                // throw new Exception("Create Datasource \n\n" + _exception);
                myLogger.Add("Connect Reporting Service Failed \n\n" + _exception.Message + "\n\n");

                return;
            }
            catch (Exception _e)
            {
                _error = true;
                myLogger.Add("Exception in Reporting Service.\n\n" + _e.Message + "\n\n");
                return;
            }
        }

        private void CreateDataSource(string dsName)
        {
            if (_error) return;
            ConnectReportingService();

            /*
            if (RSServer.Text.Length == 0) return;
            else
                _rs.Url = "http://" + RSServer.Text + "/ReportServer/ReportService2005.asmx";
            myLogger.Add("Connect to Reporting Service " + "http://" + RSServer.Text + "/ReportServer/ReportService2005.asmx");

            if (RSautentication.SelectedValue.ToString() == "WEB")
            {
                myLogger.Add("使用者名稱：" + RSUser.Text + " 登入");
                _rs.Credentials = new System.Net.NetworkCredential(RSUser.Text, RSPassword.Text);
            }
            else
            {
                myLogger.Add("Windows 認證登入");
                _rs.Credentials = System.Net.CredentialCache.DefaultCredentials;
            }
            */

            // Create datasource for the report.
            DataSource dSource = new DataSource();
            DataSourceDefinition dDefinition = new DataSourceDefinition();
            dSource.Item = dDefinition;
            dDefinition.Extension = "SQL";

            dDefinition.ImpersonateUserSpecified = true;
            dDefinition.Prompt = null;

            if (_auth == "Windows")
            {
                dDefinition.ConnectString = _connectString;

                //              dDefinition.CredentialRetrieval = CredentialRetrievalEnum.Integrated;
                //                dDefinition.WindowsCredentials = true;
                dDefinition.CredentialRetrieval = CredentialRetrievalEnum.Integrated;
            }
            else
            {
                dDefinition.ConnectString = "Data Source=" + this._serverName + "," + _dbport + "; Initial Catalog=" + _qdb + ";Trusted_Connection=false;";
                dDefinition.CredentialRetrieval = CredentialRetrievalEnum.Store;
                dDefinition.ImpersonateUser = false;
                dDefinition.UserName = this._uid;
                dDefinition.Password = this._pwd;
                dDefinition.WindowsCredentials = false;
            }

            //dDefinition.UseOriginalConnectString = true;
            dSource.Name = dsName;
            string _parent = @"/";
            myLogger.Add("Create Datasource: " + dsName);
            try
            {
                /*
                // Create Data sources folder if not exists.
                if (this.CheckExist(ItemTypeEnum.Folder,
                    _parent, this._datasourceLocation) == false)
                {
                    _rs.CreateFolder(this._datasourceLocation, this._parent, null);
                }
                */

                //if (this.CheckExist(ItemTypeEnum.DataSource, _parent, dsName) == false)
                //{
                //deleteRSDS(dsName);
                Property[] props = new Property[1];
                Property setProp = new Property();
                setProp.Name = "Hidden";
                setProp.Value = "true";
                props[0] = setProp;
                //_rs.SetProperties(_parent + dsName, props);

                _rs.CreateDataSource(dsName, _parent, true, dDefinition, props);
                //statusmsg.Text = "建立" + dsName;

                myLogger.Add("已建立 Datasource " + _parent + dsName);

                statusmsg.Text = "已建立 Datasource " + _parent + dsName;
                //    MessageBox.Show("已建立 Datasource "+ _parent + dsName);
                //}
            }
            catch (System.Web.Services.Protocols.SoapException _exception)
            {
                _error = true;
                //MessageBox.Show("建立 Datasource Error \n\n" + _exception.Message, "Error", MessageBoxButtons.OK, MessageBoxIcon.Error);
                _errmsg += "建立 Datasource Failed \n\n" + _exception.Message + "\n\n";
                // throw new Exception("Create Datasource \n\n" + _exception);
                myLogger.Add("建立 Datasource Failed \n\n" + _exception.Message + "\n\n");

                return;
            }
            catch (Exception _e)
            {
                _error = true;
                myLogger.Add("Exception in Reporting Service.\n\n" + _e.Message + "\n\n");
                return;
            }
        }

        #endregion [Create RS DataSource]

        #region Delete Datasource

        private void deleteRSDS(string dsName)
        {
            if (_error) return;

            if (RSServer.Text.Length == 0) return;
            else
                _rs.Url = "http://" + RSServer.Text + "/ReportServer/ReportService2005.asmx";
            myLogger.Add("Connect to Reporting Service " + "http://" + RSServer.Text + "/ReportServer/ReportService2005.asmx");

            if (RSautentication.SelectedValue.ToString() == "WEB")
            {
                myLogger.Add("使用者名稱：" + RSUser.Text + " 登入");
                _rs.Credentials = new System.Net.NetworkCredential(RSUser.Text, RSPassword.Text);
            }
            else
            {
                myLogger.Add("Windows 認證登入");
                _rs.Credentials = System.Net.CredentialCache.DefaultCredentials;
            }

            try
            {
                if (this.CheckExist(ItemTypeEnum.DataSource, "/", dsName))
                {
                    myLogger.Add("刪除Datasource /" + dsName);

                    _rs.DeleteItem("/" + dsName);
                    statusmsg.Text = "刪除Datasource /" + dsName;
                }
                else
                {
                    statusmsg.Text = "找不到 /" + dsName;
                    myLogger.Add("找不到 /" + dsName);
                }
            }
            catch (System.Web.Services.Protocols.SoapException _exception)
            {
                _error = true;
                //MessageBox.Show("刪除 Datasource Error \n\n" + _exception.Message, "Error", MessageBoxButtons.OK, MessageBoxIcon.Error);
                _errmsg += "刪除 Datasource Error \n\n" + _exception.Message + "\n\n";
                myLogger.Add("刪除 Datasource Error \n\n" + _exception.Message + "\n\n");
                return;
                // throw new Exception("Create Datasource \n\n" + _exception);
            }
        }

        private void deleteRSResource(ItemTypeEnum RStype, string path, string reportName)
        {
            if (RSServer.Text.Length == 0) return;
            else
                _rs.Url = "http://" + RSServer.Text + "/ReportServer/ReportService2005.asmx";
            myLogger.Add("Connect to Reporting Service " + "http://" + RSServer.Text + "/ReportServer/ReportService2005.asmx");

            if (RSautentication.SelectedValue.ToString() == "WEB")
            {
                myLogger.Add("使用者名稱：" + RSUser.Text + " 登入");
                _rs.Credentials = new System.Net.NetworkCredential(RSUser.Text, RSPassword.Text);
            }
            else
            {
                myLogger.Add("Windows 認證登入");
                _rs.Credentials = System.Net.CredentialCache.DefaultCredentials;
            }

            try
            {
                if (this.CheckExist(RStype, path, reportName))
                {
                    myLogger.Add("刪除 Report " + path + reportName);

                    _rs.DeleteItem(path + reportName);
                    statusmsg.Text = "刪除 Reports " + path + reportName;
                }
                else
                {
                    statusmsg.Text = "找不到 " + path + reportName;
                    myLogger.Add("找不到 " + path + reportName);
                }
            }
            catch (System.Web.Services.Protocols.SoapException _exception)
            {
                _error = true;
                //MessageBox.Show("刪除 Datasource Error \n\n" + _exception.Message, "Error", MessageBoxButtons.OK, MessageBoxIcon.Error);
                _errmsg += "刪除 Reports Error \n\n" + _exception.Message + "\n\n";
                myLogger.Add("刪除 Reports Error \n\n" + _exception.Message + "\n\n");
                return;
                // throw new Exception("Create Datasource \n\n" + _exception);
            }
            catch (Exception _e)
            {
                _error = true;
                myLogger.Add("Exception in Reporting Service.\n\n" + _e.Message + "\n\n");
                return;
            }
        }

        #endregion Delete Datasource

        private string MimeType(string Filename)
        {
            //http://www.csharpfriends.com/Forums/ShowPost.aspx?PostID=46068
            //http://petrocel.wordpress.com/2008/01/09/how-to-get-the-content-typemimetype-of-a-file-c/
            string mime = "application/octetstream";
            string ext = System.IO.Path.GetExtension(Filename).ToLower();
            Microsoft.Win32.RegistryKey rk = Microsoft.Win32.Registry.ClassesRoot.OpenSubKey(ext);
            if (rk != null && rk.GetValue("Content Type") != null)
                mime = rk.GetValue("Content Type").ToString();
            return mime;
        }

        #region [CheckFolder]

        /// <summary>
        /// Checks if the folder exists or not.
        /// </summary>
        /// <param name="path">Parent folder path</param>
        /// <param name="folderName">Name of the folder to search</param>
        /// <returns>True if found, else false.</returns>
        private bool CheckExist(ItemTypeEnum type, string path, string folderName)
        {
            string _path = path + folderName;

            myLogger.Add("Check Reporting service " + _path);

            // Condition criteria.
            SearchCondition[] conditions;

            // Condition criteria.
            SearchCondition condition = new SearchCondition();
            condition.Condition = ConditionEnum.Contains;
            condition.ConditionSpecified = true;
            condition.Name = "Name";
            condition.Value = folderName;
            conditions = new SearchCondition[1];
            conditions[0] = condition;

            this._returnedItems = _rs.FindItems(path, BooleanOperatorEnum.Or,
                conditions);

            // Iterate thro' each report properties to get the path.
            foreach (CatalogItem item in _returnedItems)
            {
                if (item.Type == type)
                {
                    if (item.Path == _path)
                    {
                        myLogger.Add("Found " + _path);
                        return true;
                    }
                }
            }
            myLogger.Add("Not Found " + _path);
            return false;
        }

        #endregion [CheckFolder]

        #region [DeployReport]

        private void DeployResourceReport(byte[] _reportDefinition, string _reportName, string _folder, string _ds)
        {
            Warning[] _warnings;
            string _parent = @"/";

            try
            {
                // Create Data sources folder if not exists.
                if (this.CheckExist(ItemTypeEnum.Folder,
                    _parent, _folder) == false)
                {
                    myLogger.Add("Create Folder:" + _folder + "\n\n");
                    _rs.CreateFolder(_folder, _parent, null);
                }

                myLogger.Add("Create Report:" + _reportName + "\n\n");
                _warnings = (Warning[])_rs.CreateReport(_reportName, _parent + _folder, true,
                    _reportDefinition, null);

                // Report and Datasource created, now fix up datasource reference to
                // make sure report points at correct dataset.

                DataSourceReference reference = new DataSourceReference();
                DataSource ds = new DataSource();
                reference.Reference = _parent + _ds; // use split name_datasource
                DataSource[] dsarray = _rs.GetItemDataSources(_parent +
                    _folder + "/" + _reportName);
                ds = dsarray[0];
                ds.Item = (DataSourceReference)reference;
                _rs.SetItemDataSources(_parent +
                    _folder + "/" + _reportName, dsarray);
            }
            catch (Exception _e)
            {
                _error = true;
                myLogger.Add("Deploy Report Error: \n\n" + _e.Message + "\n\n");
                return;
            }
        }

        /// <summary>
        /// Deploys the report to the reporting server.
        /// </summary>
        private void DeployReport(string fileName, string _folder, string _ds)
        {
            // Open the report (rdl) file and read the data into the stream.
            byte[] _reportDefinition;
            string _reportName = String.Empty;
            string _type = String.Empty;
            Warning[] _warnings;
            string _parent = @"/";
            try
            {
                FileStream _stream = File.OpenRead(fileName);
                _reportDefinition = new Byte[_stream.Length];
                _stream.Read(_reportDefinition, 0, (int)_stream.Length);
                _stream.Close();
            }
            catch (FileNotFoundException _e)
            {
                _error = true;
                myLogger.Add("Exception in Load Report.\n\n" + _e.Message + "\n\n");
                return;
            }
            // Create the report into the server.
            string delimStr = "_.";
            char[] delimiter = delimStr.ToCharArray();
            string[] _orgName = null;

            string _orgFileName = fileName.Substring(
                fileName.LastIndexOf("\\") + 1);
            _orgName = _orgFileName.Split(delimiter);
            _reportName = _orgName[0];
            _type = _orgName[_orgName.Length - 1];

            //this.CreateDataSource();
            try
            {
                if (Regex.Match(_type, "rdl", RegexOptions.IgnoreCase).Length > 0)
                {
                    // Create Data sources folder if not exists.
                    if (this.CheckExist(ItemTypeEnum.Folder,
                        _parent, _folder) == false)
                    {
                        myLogger.Add("Create Folder:" + _folder + "\n\n");
                        _rs.CreateFolder(_folder, _parent, null);
                    }

                    myLogger.Add("Create Report:" + _reportName + "\n\n");
                    _warnings = (Warning[])_rs.CreateReport(_reportName, _parent + _folder, true,
                        _reportDefinition, null);

                    // Report and Datasource created, now fix up datasource reference to
                    // make sure report points at correct dataset.

                    DataSourceReference reference = new DataSourceReference();
                    DataSource ds = new DataSource();
                    reference.Reference = _parent + _ds; // use split name_datasource
                    DataSource[] dsarray = _rs.GetItemDataSources(_parent +
                        _folder + "/" + _reportName);
                    ds = dsarray[0];
                    ds.Item = (DataSourceReference)reference;
                    _rs.SetItemDataSources(_parent +
                        _folder + "/" + _reportName, dsarray);

                    if (Regex.Match(_reportName, "SubReport-", RegexOptions.IgnoreCase).Success)
                    {
                        Property[] props = new Property[1];
                        Property setProp = new Property();
                        setProp.Name = "Hidden";
                        setProp.Value = "true";
                        props[0] = setProp;
                        _rs.SetProperties(_parent +
                            _folder + "/" + _reportName, props);
                    }
                }
                else
                {
                    //http://weblogs.sqlteam.com/tarad/archive/2005/01/05/3944.aspx
                    _rs.CreateResource(_orgFileName, _parent + _folder, true, _reportDefinition, MimeType(_orgFileName), null);
                }
            }
            catch (Exception _e)
            {
                _error = true;
                myLogger.Add("Deploy Report Error: \n\n" + _e.Message + "\n\n");
                return;
            }
        }

        #endregion [DeployReport]
    }
}