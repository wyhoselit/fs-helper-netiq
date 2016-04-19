using System;
using System.Collections;
using System.Diagnostics;
using System.IO;
using System.Net;
using System.Web;
using System.Windows.Forms;

namespace Foreshow.Reports.QDB.Install
{
    public partial class Form1 : Form
    {
        #region [Private Variables]

        private string hostname = string.Empty;
        /// <summary>
        /// Variable to hold the ConnectionString for each report.
        /// </summary>
        private string _connectString = string.Empty;
        private string _serverName = string.Empty;
        private string _uid = string.Empty;
        private string _auth = string.Empty;

        private string _pwd = string.Empty;

        private string _qdb = string.Empty;
        private string _dbport = string.Empty;

        private Boolean _error = false;
        private string _errmsg = string.Empty;

        private string _reportFolder = string.Empty;
        private string _dataSource = string.Empty;

        const string LOG_NAME = "Foreshow.Reports.NETIQ.Install";
        private LogString myLogger = LogString.GetLogString(LOG_NAME);

        #endregion [Private Variables]

        public Form1()
        {
            InitializeComponent();
            this.Text += " ( version: " + this.GetType().Assembly.GetName().Version.ToString() + ")";
            myLogger.ReverseOrder = false;      // Append new items
            myLogger.Timestamp = false;         // No timestamp

            //txtLog.ScrollBars = ScrollBars.Both; // use scroll bars; no text wrapping
            txtLog.MaxLength = myLogger.MaxChars + 100;
            // Add update callback delegate
            myLogger.OnLogUpdate += new LogString.LogUpdateDelegate(this.LogUpdate);
        }

        private delegate void UpdateDelegate();

        private void LogUpdate()
        {
            Invoke(new UpdateDelegate(
                delegate
                {
                    txtLog.Text = myLogger.Log;
                    txtLog.SelectionStart = txtLog.TextLength;
                    txtLog.ScrollToCaret();
                })
            );
        }

        private void Form1_Load(object sender, EventArgs e)
        {
            myLogger.Clear();
            //StartThreads();

            txtLog.Text = myLogger.Log;

            hostname = Dns.GetHostName();

            DBServer.Text = hostname;

            RSServer.Text = hostname;

            if (!_error) statusmsg.Text = "";

            ArrayList Auth = new ArrayList();
            Auth.Add(new Auth("Windows 驗證", "Windows"));
            Auth.Add(new Auth("SQL Server 驗證", "SQL"));

            autentication.DataSource = Auth;
            autentication.DisplayMember = "Label";
            autentication.ValueMember = "Value";
            autentication.SelectedValueChanged += new EventHandler(autentication_SelectedValueChanged);

            ArrayList RSAuth = new ArrayList();
            RSAuth.Add(new Auth("Windows 驗證", "Windows"));
            RSAuth.Add(new Auth("基本驗證", "WEB"));
            RSautentication.DataSource = RSAuth;
            RSautentication.DisplayMember = "Label";
            RSautentication.ValueMember = "Value";
            RSautentication.SelectedValueChanged += new EventHandler(RSautentication_SelectedValueChanged);

            _dataSource = "FSQDB";
        }

        #region [Autentication]

        private class Auth
        {
            private string label;
            private string value;

            public Auth(String strLabel, string strValue)
            {
                this.label = strLabel;
                this.value = strValue;
            }

            public string Label
            {
                get
                {
                    return label;
                }
            }

            public string Value
            {
                get
                {
                    return value;
                }
            }
        }

        private void RSautentication_SelectedValueChanged(object sender, EventArgs e)
        {
            if (RSautentication.SelectedValue.ToString() == "WEB")
            {
                statusmsg.Text = "選取Rerporting Services Web 驗證 ";

                RSPassword.Enabled = true;
                RSUser.Enabled = true;
                RSPasswordLabel.Enabled = true;
                RSUserLabel.Enabled = true;
                RSUser.Select();
            }
            else
            {
                statusmsg.Text = "選取Rerporting Services Windows 驗證";
                RSUser.Text = "";
                RSPassword.Text = "";
                RSPassword.Enabled = false;
                RSUser.Enabled = false;
                RSPasswordLabel.Enabled = false;
                RSUserLabel.Enabled = false;
            }
        }

        private void autentication_SelectedValueChanged(object sender, EventArgs e)
        {
            if (autentication.SelectedValue.ToString() == "SQL")
            {
                statusmsg.Text = "選取 QDB SQL Server 驗證 ";

                DBPassword.Enabled = true;
                DBUser.Enabled = true;
                DBPasswordLabel.Enabled = true;
                DBUserlabel.Enabled = true;
                DBUser.Select();
            }
            else
            {
                statusmsg.Text = "選取 QDB Windows 驗證";
                DBUser.Text = "";
                DBPassword.Text = "";
                DBPassword.Enabled = false;
                DBUser.Enabled = false;
                DBPasswordLabel.Enabled = false;
                DBUserlabel.Enabled = false;
            }
        }

        #endregion [Autentication]

        private void InstallReport_Click(object sender, EventArgs e)
        {
            //reset
            this._errmsg = "";
            this._error = false;

            Exit.Enabled = false;
            InstallReport.Enabled = false;
            UninstallReport.Enabled = false;

            string msg = "QDB:\t\t\t" + DBServer.Text;
            msg += "\nReporting Service:\t\t" + RSServer.Text;
            /*
             * Build: 10.50.1092	File version: 2009.100.1092.20
             * Microsoft SQL Server 2008 R2 August Community Technology Preview (CTP)
             * June 30, 2009
             */

            string _rsVersion = ReportingServiceVersion();
            //if (Regex.Match(_reportName, "SubReport-", RegexOptions.IgnoreCase).Success)
            if (!_error)
            {
                int versionYear = Convert.ToInt16(_rsVersion.Substring(0, 4));

                if (versionYear < 2009)
                {
                    _error = true;
                    _errmsg += "Reporting Service 伺服器需 2008 R2\n\n";
                    myLogger.Add("\tReporting Service 伺服器需 2008 R2\n\n ");
                    myLogger.Add("Reporting Service Version: " + _rsVersion + " \n");
                    Exit.Enabled = true;

                    return;
                }
            }
            else
            {
                // _errmsg += "Cant get Reporting Service Version.";
                MessageBox.Show(_errmsg);

                myLogger.Add("Cant get Reporting Service Version");
                Exit.Enabled = true;

                return;
            }

            DialogResult dlgResult = MessageBox.Show(msg, "安裝 FS NETIQ 報表？", MessageBoxButtons.YesNo, MessageBoxIcon.Question);
            if (dlgResult == DialogResult.No)
            {
                Exit.Enabled = true;
                InstallReport.Enabled = true;
                UninstallReport.Enabled = true;
                return;
            }
            myLogger.Clear();

            myLogger.Add("開始安裝...\n");

            myLogger.Add("===========================================================");

            //// get parameters for custom install of data source and report
            this._serverName = DBServer.Text;
            this._dbport = DBServerPort.Text;

            this._qdb = QDB.Text;
            _auth = autentication.SelectedValue.ToString();

            this._uid = DBUser.Text;
            this._pwd = DBPassword.Text;
            this._reportFolder = reportFolder.Text;

            myLogger.Add("QDB");
            myLogger.Add("\t伺服器：" + _serverName + "," + _dbport);

            myLogger.Add("\tQDB資料庫:" + _qdb);

            if (_uid.Length != 0)
                myLogger.Add("\t使用者名稱：" + _uid);
            else
                myLogger.Add("\t使用 Windows 認證.");

            statusmsg.Text = "Installing QDB SP";
            myLogger.Add("開始建立預存程序");
            myLogger.Persist();

            Install_QDB();

            myLogger.Add("預存程序建立完成 @ " + _serverName);

            myLogger.Add("===========================================================");

            myLogger.Add("Create Reporting Services DataSource...");

            CreateDataSource(_dataSource);

            myLogger.Add("Reporting Services DataSource Created...");
            myLogger.Add("===========================================================");

            if (!_error)
            {
                string _exePath = Path.GetDirectoryName(Application.ExecutablePath);

                try
                {
                    DeployResourceReport(Properties.Resources.FSPerformanceSummaryRDL, "主機效能季報表", _reportFolder, _dataSource);

                    //import other Reports
                    if (Directory.Exists(_exePath + @"\" + "Reports"))
                    {
                        DirectoryInfo _reportsDir = new DirectoryInfo(_exePath + @"\" + "Reports");
                        FileInfo[] _reportsList = _reportsDir.GetFiles();

                        myLogger.Add("開始匯入報表@ " + _exePath + @"\" + "Reports");

                        foreach (FileInfo _report in _reportsList)
                        {
                            if (!_error)
                            {
                                myLogger.Add("匯入報表@ " + _report);
                                DeployReport(_report.FullName, _reportFolder, _dataSource);
                            }
                        }

                        if (!_error)
                        {
                            myLogger.Add("Reporting Services DataSource Created...");
                            myLogger.Add("===========================================================");
                        }
                    }
                }
                catch (DirectoryNotFoundException _e)
                {
                    _error = true;
                    statusmsg.Text = "Error:" + _e.Message;
                    myLogger.Add("Import Reports Error. \n" + _e.Message);
                    myLogger.Add("===========================================================");
                }
            }

            if (_error)
            {
                MessageBox.Show("安裝錯誤\n" + _errmsg, "Error", MessageBoxButtons.OK, MessageBoxIcon.Error);
                myLogger.Add("安裝錯誤");
            }
            else
            {
                MessageBox.Show("已完成安裝", "Installed", MessageBoxButtons.OK, MessageBoxIcon.Information);
                myLogger.Add("===========================================================");
                myLogger.Add("Report Link: ");
                myLogger.Add("http://" + RSServer.Text + "/reports/Pages/Report.aspx?ItemPath=/" + reportFolder.Text + "/" + HttpUtility.UrlEncode("主機效能季報表"));
                myLogger.Add("===========================================================");
                myLogger.Add("已完成安裝");
            }

            Exit.Enabled = true;
            InstallReport.Enabled = true;
            UninstallReport.Enabled = true;
            myLogger.Add("===========================================================");
        }

        private void Exit_Click(object sender, EventArgs e)
        {
            Application.Exit();
        }

        #region [Uninstall]

        private void UninstallReport_Click(object sender, EventArgs e)
        {
            Exit.Enabled = false;
            InstallReport.Enabled = false;
            UninstallReport.Enabled = false;

            string msg = "QDB:\t\t\t" + DBServer.Text;
            msg += "\nReporting Service:\t\t" + RSServer.Text;

            DialogResult dlgResult = MessageBox.Show(msg, "解除安裝 FS NETIQ 報表？", MessageBoxButtons.YesNo, MessageBoxIcon.Question);
            if (dlgResult == DialogResult.No)
            {
                Exit.Enabled = true;
                InstallReport.Enabled = true;
                UninstallReport.Enabled = true;
                return;
            }

            //// get parameters for custom install of data source and report
            this._serverName = DBServer.Text;
            this._dbport = DBServerPort.Text;

            this._qdb = QDB.Text;

            this._uid = DBUser.Text;
            this._pwd = DBPassword.Text;

            this._reportFolder = reportFolder.Text;

            myLogger.Add("QDB");
            myLogger.Add("\t伺服器：" + _serverName + "," + _dbport);

            myLogger.Add("\tQDB資料庫:" + _qdb);

            if (_uid.Length != 0)
                myLogger.Add("\t使用者名稱：" + _uid);
            else
                myLogger.Add("\t使用 Windows 認證.");

            statusmsg.Text = "Deleting Stored Procedure on QDB";
            myLogger.Add("Deleting Stored Procedure on " + _serverName);
            deleteStoredProcedure();
            myLogger.Add("===========================================================");

            myLogger.Add("Deleting Datasource ");
            deleteRSDS(this._dataSource);
            myLogger.Add("Datasource Deleted");

            myLogger.Add("Deleting Reports");
            deleteRSResource(Foreshow.Reports.QDB.Install.ReportService2005.ItemTypeEnum.Folder, "/", _reportFolder);

            myLogger.Add("===========================================================");

            if (!_error)
            {
                MessageBox.Show("已完成解除安裝");
                myLogger.Add("已完成解除安裝");
            }
            else
            {
                myLogger.Add("解除安裝錯誤");
                MessageBox.Show("解除安裝錯誤\n\n" + _errmsg, "Error", MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
            myLogger.Add("===========================================================");
            Exit.Enabled = true;
            InstallReport.Enabled = true;
            UninstallReport.Enabled = true;
        }

        #endregion [Uninstall]

        #region [UIEffect]

        private void DBServer_TextChanged(object sender, EventArgs e)
        {
            statusmsg.Text = "QDB 伺服器名稱變更";
            InstallReport.Enabled = true;
            UninstallReport.Enabled = true;
        }

        private void DBServerPort_TextChanged(object sender, EventArgs e)
        {
            statusmsg.Text = "QDB Port變更";
            InstallReport.Enabled = true;
            UninstallReport.Enabled = true;
        }

        private void ACSDB_TextChanged(object sender, EventArgs e)
        {
            statusmsg.Text = "QDB 資料庫變更";
            InstallReport.Enabled = true;
            UninstallReport.Enabled = true;
        }

        private void DBUser_TextChanged(object sender, EventArgs e)
        {
            statusmsg.Text = "QDB 使用者名稱變更";
            InstallReport.Enabled = true;
            UninstallReport.Enabled = true;
        }

        private void DBPassword_TextChanged(object sender, EventArgs e)
        {
            statusmsg.Text = "QDB 密碼變更";
            InstallReport.Enabled = true;
            UninstallReport.Enabled = true;
        }

        private void RSServer_TextChanged(object sender, EventArgs e)
        {
            statusmsg.Text = "Reporting Service 伺服器名稱變更";
            InstallReport.Enabled = true;
            UninstallReport.Enabled = true;
        }

        private void RSUser_TextChanged(object sender, EventArgs e)
        {
            statusmsg.Text = "Reporting Service 使用者名稱變更";
            InstallReport.Enabled = true;
            UninstallReport.Enabled = true;
        }

        private void RSPassword_TextChanged(object sender, EventArgs e)
        {
            statusmsg.Text = "Reporting Service 密碼變更";
            InstallReport.Enabled = true;
            UninstallReport.Enabled = true;
        }

        #endregion [UIEffect]

        private void Form1_FormClosing(object sender, FormClosingEventArgs e)
        {
            //StopThreads();
            // Remove my update delegate
            myLogger.OnLogUpdate -= new LogString.LogUpdateDelegate(this.LogUpdate);
            // Save all logs.
            LogString.PersistAll();
        }

        private void RunReport_Click(object sender, EventArgs e)
        {
            Process p = new Process();
            p.StartInfo.FileName = "iexplore.exe";
            p.StartInfo.Arguments = "http://" + RSServer.Text + "/reports/Pages/Report.aspx?ItemPath=/" + reportFolder.Text + "/" + HttpUtility.UrlEncode("主機效能季報表");
            p.Start();
            //http://10.0.0.115/Reports/Pages/Report.aspx?ItemPath=/FSReports/FSPerformanceSummary
        }
    }
}