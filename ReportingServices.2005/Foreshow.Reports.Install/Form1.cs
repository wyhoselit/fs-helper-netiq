using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Text;
using System.Windows.Forms;
using System.Collections;
using System.Text.RegularExpressions;


using System.Net;

using System.Threading;

using Foreshow.Reports.QDB.Install;
using Microsoft.Win32;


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



        const string LOG_NAME = "Foreshow.Reports.NETIQ.Install";
        private LogString myLogger = LogString.GetLogString(LOG_NAME);


        #endregion [Private Variables]

        
        public Form1()
        {
            InitializeComponent();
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

           

            DBServer.Text = hostname ;
            
            RSServer.Text = hostname ;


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
            Exit.Enabled = false;
            InstallReport.Enabled = false;
            UninstallReport.Enabled = false;

            string msg = "QDB:\t\t\t" + DBServer.Text;
            msg += "\nReporting Service:\t\t" + RSServer.Text;

            DialogResult dlgResult = MessageBox.Show(msg, "安裝 FS NETIQ 報表？", MessageBoxButtons.YesNo, MessageBoxIcon.Question);
            if (dlgResult == DialogResult.No)
            {
                Exit.Enabled = true;
                InstallReport.Enabled = true;
                UninstallReport.Enabled = true;
                return;
            }
                myLogger.Clear();

                
                myLogger.Add( "開始安裝...\n");

                myLogger.Add("===========================================================");


            //// get parameters for custom install of data source and report
            this._serverName = DBServer.Text;
            this._dbport = DBServerPort.Text;


            this._qdb = QDB.Text;
            _auth = autentication.SelectedValue.ToString();

            this._uid = DBUser.Text;
            this._pwd = DBPassword.Text;

            
                myLogger.Add( "QDB");
                myLogger.Add("\t伺服器：" + _serverName + "," + _dbport );

                myLogger.Add( "\tACS資料庫:" + _qdb );

                if (_uid.Length != 0)
                    myLogger.Add ("\t使用者名稱：" + _uid);
                else
                    myLogger.Add( "\t使用 Windows 認證." );



                statusmsg.Text = "Installing ACS DB";
                myLogger.Add("開始建立預存程序");
                myLogger.Persist();

            Install_QDB();

                myLogger.Add("預存程序建立完成 @ " + _serverName);

                myLogger.Add("===========================================================");


                myLogger.Add("Create Reporting Services DataSource...");

            CreateDataSource("QDB");
                myLogger.Add("Reporting Services DataSource Created...");
                myLogger.Add("===========================================================");

 

            if (_error)
            {
                MessageBox.Show("安裝錯誤\n" + _errmsg,"Error",MessageBoxButtons.OK, MessageBoxIcon.Error);
                myLogger.Add("安裝錯誤");
            }
            else
            {
                MessageBox.Show("已完成安裝","Installed",MessageBoxButtons.OK, MessageBoxIcon.Information);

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

            DialogResult dlgResult = MessageBox.Show(msg , "解除安裝 FS NETIQ 報表？", MessageBoxButtons.YesNo, MessageBoxIcon.Question);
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

                myLogger.Add("QDB");
                myLogger.Add("\t伺服器：" + _serverName + "," + _dbport);

                myLogger.Add("\tQDB資料庫:" + _qdb);

                if (_uid.Length != 0)
                    myLogger.Add("\t使用者名稱：" + _uid);
                else
                    myLogger.Add("\t使用 Windows 認證.");

                statusmsg.Text = "Deleting Stored Procedure on QDB";
                myLogger.Add("Deleting Stored Procedure on "+ _serverName );
            deleteStoredProcedure();
                myLogger.Add("===========================================================");

                myLogger.Add("Deleting Datasource " );
            deleteRSDS("QDB");
              myLogger.Add("Datasource Deleted");

    

                myLogger.Add("Deleting FSNetIQ Reports");
                deleteRSResource(Foreshow.Reports.QDB.Install.ReportService2005.ItemTypeEnum.Folder, "/", "FSNetIQ");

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
        }

        private void DBServerPort_TextChanged(object sender, EventArgs e)
        {
            statusmsg.Text = "QDB Port變更";
        }

        private void ACSDB_TextChanged(object sender, EventArgs e)
        {
            statusmsg.Text = "QDB 資料庫變更";
        }

        private void DBUser_TextChanged(object sender, EventArgs e)
        {
            statusmsg.Text = "QDB 使用者名稱變更";
        }

        private void DBPassword_TextChanged(object sender, EventArgs e)
        {
            statusmsg.Text = "QDB 密碼變更";
        }



        private void RSServer_TextChanged(object sender, EventArgs e)
        {
            statusmsg.Text = "Reporting Service 伺服器名稱變更";
        }

        private void RSUser_TextChanged(object sender, EventArgs e)
        {
            statusmsg.Text = "Reporting Service 使用者名稱變更";
        }

        private void RSPassword_TextChanged(object sender, EventArgs e)
        {
            statusmsg.Text = "Reporting Service 密碼變更";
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

    }
}