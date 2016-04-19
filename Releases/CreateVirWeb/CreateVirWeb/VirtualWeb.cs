using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Text;
using System.Windows.Forms;
using ICSharpCode.SharpZipLib.Zip;
using ICSharpCode.SharpZipLib.Zip.Compression.Streams;
using System.IO;
using System.Collections;
using System.Xml;
using Microsoft.Win32;
using System.Data.SqlClient;
using System.Threading;
using System.Text.RegularExpressions;

namespace InstallFSKPI
{
    public partial class VirtualWeb : Form
    {

        XmlDocument config = new XmlDocument();
        //http://www.megasolutions.net/cSharp/c--cannot-change-registry-value-16471.aspx
        RegistryKey fskpikey = Registry.LocalMachine.OpenSubKey("SOFTWARE\\Foreshow\\FSKPI", true);
        bool isnetiqdb = false;
        bool isfskpidb = false;
        bool isdbsetting = false;

        string cs;


        private void LoadConfig()
        {
            string configfile = "config.sample.xml";

            try
            {
                if (fskpikey != null)
                {
                    //get config.xml
                    //http://forums.microsoft.com/MSDN/ShowPost.aspx?PostID=1160975&SiteID=1
                    //http://en.csharp-online.net/Write_a_Registry_key
                    string installpath = fskpikey.GetValue("installpath").ToString();
                    if (File.Exists(installpath + "/config.xml"))
                        configfile = installpath + "/config.xml";

                }
            }
            catch (Exception e)
            {
                MessageBox.Show(e.Message + "\n" + e.Source);
            }
            config.Load(configfile);

        }

        public VirtualWeb()
        {
            InitializeComponent();
            CheckForIllegalCrossThreadCalls = false;

            btnInstall.Enabled = false;
            LoadConfig();


            //http://bytes.com/forum/thread176071.html
            //http://support.microsoft.com/kb/301233
            try
            {
                txtName.Text = config.SelectSingleNode("/config/installation/web/virtualweb").FirstChild.Value;
                txtPath.Text = config.SelectSingleNode("/config/installation/web/installfolder").FirstChild.Value;


                dbserver.Text = config.SelectSingleNode("/config/db/server").FirstChild.Value;
                dbport.Text = config.SelectSingleNode("/config/db/port").FirstChild.Value;
                
                if (config.SelectSingleNode("/config/db/username").InnerText.Length > 0)
                {
                    dbuser.Text = config.SelectSingleNode("/config/db/username").FirstChild.Value;
                }
                else
                    dbuser.Text = "";
                if (config.SelectSingleNode("/config/db/password").InnerText.Length > 0)
                {
                    dbpassword.Text = config.SelectSingleNode("/config/db/password").FirstChild.Value;
                }
                else
                    dbpassword.Text = "";
                netiqdb.Text = config.SelectSingleNode("/config/db/qdb").FirstChild.Value;
                fskpidb.Text = config.SelectSingleNode("/config/db/fskpi").FirstChild.Value;
                if (dbuser.Text == "")
                {
                    isdbsetting = false;
                    dbuserproblem.Visible = true;
                    if (dbpassword.Text.Length == 0) dbpwdproblem.Visible = true;
                    
                    cs = "Data Source=" + dbserver.Text + "," + dbport.Text + "; Integrated Security=SSPI;Trusted_Connection=true;";
                }
                else
                {
                    isdbsetting = true;
                    dbuserproblem.Visible = false;
                    if (dbpassword.Text.Length == 0) dbpwdproblem.Visible = true;
                    else
                        dbpwdproblem.Visible = false;

                    cs = "Data Source=" + dbserver.Text + "," + dbport.Text + "; User ID=" + dbuser.Text + ";Password=" + dbpassword.Text + ";Trusted_Connection=false;";
                }

                (new Thread(new ThreadStart(updateDBlist))).Start();
            RegistryKey netiqkey = Registry.LocalMachine.OpenSubKey("SOFTWARE\\NetIQ");
            if (netiqkey != null)
            {
                string netiqfolder = (string)netiqkey.GetValue("InstallPath");
                if (File.Exists(netiqfolder + @"\AppManager\web"))
                {
                    MessageBox.Show("Copy Netiq");
                   // fz.ExtractZip("netiqav.zip", netiqfolder + @"\AppManager\web", "");
                }
            }
        }
        catch (Exception e)
        {
            MessageBox.Show(e.Message + "\n" + e.StackTrace);
        }


        }

        private void button1_Click(object sender, EventArgs e)
        {
            FolderBrowserDialog fbd = new FolderBrowserDialog();

            if (fbd.ShowDialog() == DialogResult.OK)
            {
                txtPath.Text = fbd.SelectedPath;
            }
        }

        private void txtName_TextChanged(object sender, EventArgs e)
        {
            linksite.Text = "http://localhost/" + txtName.Text;
            config.SelectSingleNode("/config/installation/web/virtualweb").InnerText = txtName.Text;

        }

        private void btnClose_Click(object sender, EventArgs e)
        {
            Application.Exit();
        }

        private void updateConfig()
        {
            config.SelectSingleNode("/config/db/server").InnerText = dbserver.Text;
            config.SelectSingleNode("/config/db/port").InnerText = dbport.Text;
            config.SelectSingleNode("/config/db/username").InnerText = dbuser.Text;
            config.SelectSingleNode("/config/db/password").InnerText = dbpassword.Text;
            config.SelectSingleNode("/config/db/qdb").InnerText = netiqdb.Text;
            config.SelectSingleNode("/config/db/fskpi").InnerText = fskpidb.Text;

            config.SelectSingleNode("/config/installation/web/installfolder").InnerText = txtPath.Text;
            config.SelectSingleNode("/config/installation/web/virtualweb").InnerText = txtName.Text;
            if (dbuser.Text == "")
            {
                isdbsetting = false;
                dbuserproblem.Visible = true;
                if (dbpassword.Text.Length == 0) dbpwdproblem.Visible = true;

                cs = "Data Source=" + dbserver.Text + "," + dbport.Text + "; Integrated Security=SSPI;Trusted_Connection=true;";
            }
            else
            {
                isdbsetting = true;
                dbuserproblem.Visible = false;
                if (dbpassword.Text.Length == 0) dbpwdproblem.Visible = true;
                else
                    dbpwdproblem.Visible = false;

                cs = "Data Source=" + dbserver.Text + "," + dbport.Text + "; User ID=" + dbuser.Text + ";Password=" + dbpassword.Text + ";Trusted_Connection=false;";
            }


            if (isFSKPI(config.SelectSingleNode("/config/db/fskpi").InnerText))
            {
                isfskpidb = true;
                FskpiProblem.Visible = false;
            }
            else
            {
                isfskpidb = false;
                FskpiProblem.Visible = true;
            }
            if (isQDB(config.SelectSingleNode("/config/db/qdb").InnerText))
            {
                isnetiqdb = true;
                qdbProblem.Visible = false;
            }
            else
            {
                isnetiqdb = false;
                qdbProblem.Visible = true;
            }
            if (isfskpidb && isnetiqdb && isdbsetting) btnInstall.Enabled = true;
        }

        private void btnCreate_Click(object sender, EventArgs e)
        {
            IISManager isMang = new IISManager();
            isMang.Connect();
            updateConfig();
            try
            {
                if (cbInstallsrc.Checked)
                {
                    FastZip fz = new FastZip();
                    fz.ExtractZip("fskpi.zip", txtPath.Text, "");
                    RegistryKey netiqkey = Registry.LocalMachine.OpenSubKey("SOFTWARE\\NetIQ");
                    if (netiqkey != null)
                    {
                       string netiqfolder =  (string) netiqkey.GetValue("InstallPath");
                       //MessageBox.Show(netiqfolder);


                       if (File.Exists(netiqfolder + @"\AppManager\web\default.asp"))
                       {
                           fz.ExtractZip("netiqav.zip", netiqfolder + @"\AppManager\web", "");
                       }
                    }

                }

                config.Save(txtPath.Text + "/config.xml");
                if (fskpikey == null)
                {
                    fskpikey = Registry.LocalMachine.CreateSubKey("SOFTWARE\\Foreshow\\FSKPI");
                    fskpikey.SetValue("installpath", txtPath.Text);
                }else
                {
                    fskpikey.SetValue("installpath",txtPath.Text);
                }
                                    
                
                isMang.CreateVirtualDirectory(txtName.Text, txtPath.Text);
                MessageBox.Show("http://localhost/" + txtName.Text + " have been created.");


                System.Diagnostics.Process.Start(linksite.Text);

            }
            catch (Exception ex)
            {
                MessageBox.Show(ex.Message);
            }
        }

        private void linksite_LinkClicked(object sender, LinkLabelLinkClickedEventArgs e)
        {
             System.Diagnostics.Process.Start(linksite.Text);
        }
        
        public class AddValue
        {
            private string m_Display;
            private string m_Value;
            public AddValue(string Display, string Value)
            {
                m_Display = Display;
                m_Value = Value;
            }
            public string Display
            {
                get { return m_Display; }
            }
            public string Value
            {
                get { return m_Value; }
            }
        }

        private Boolean isQDB(string thisdb)
        {
            if (thisdb.Length == 0)
            {
                return false;
            }
            try
            {
                if (dbuser.Text == "")
                {
                    isdbsetting = false;
                    dbuserproblem.Visible = true;
                    if (dbpassword.Text.Length == 0) dbpwdproblem.Visible = true;

                    cs = "Data Source=" + dbserver.Text + "," + dbport.Text + "; Integrated Security=SSPI;Trusted_Connection=true;";
                }
                else
                {
                    isdbsetting = true;
                    dbuserproblem.Visible = false;
                    if (dbpassword.Text.Length == 0) dbpwdproblem.Visible = true;
                    else
                        dbpwdproblem.Visible = false;

                    cs = "Data Source=" + dbserver.Text + "," + dbport.Text + "; User ID=" + dbuser.Text + ";Password=" + dbpassword.Text + ";Trusted_Connection=false;";
                }

                SqlCommand thisdblist = new SqlCommand();
                SqlConnection sqlcon2 = new SqlConnection(cs);
                sqlcon2.Open();
                //http://www.experts-exchange.com/Databases/Microsoft_SQL_Server/Q_21602458.html
                thisdblist.CommandText = "Select count(*) as total from [" + thisdb + "].information_schema.tables where table_type = 'base table' and table_name IN('ArchiveData' ,'Data' , 'DataHeader')";
                thisdblist.Connection = sqlcon2;

                //MessageBox.Show(thisdblist.CommandText);
                SqlDataReader checktable = thisdblist.ExecuteReader();
                checktable.Read();

                int num = Convert.ToInt32(checktable["total"].ToString());

                checktable.Close();
                sqlcon2.Close();
                if (num >= 3)
                {
                    return true;
                }
                else
                    return false;
           }
            catch (SqlException se2)
            {
                string err = "There is no " + thisdb + '\n';  // + se2.Message + "\n\n";
                //dberrormsg.Text +=  err;
                return false;
            }
        }

        private Boolean isFSKPI(string thisdb)
        {
            if (thisdb.Length == 0)
            {
                return false;
            }
            try
            {
                if (dbuser.Text == "")
                {
                    isdbsetting = false;
                    dbuserproblem.Visible = true;
                    if (dbpassword.Text.Length == 0) dbpwdproblem.Visible = true;

                    cs = "Data Source=" + dbserver.Text + "," + dbport.Text + "; Integrated Security=SSPI;Trusted_Connection=true;";
                }
                else
                {
                    isdbsetting = true;
                    dbuserproblem.Visible = false;
                    if (dbpassword.Text.Length == 0) dbpwdproblem.Visible = true;
                    else
                        dbpwdproblem.Visible = false;

                    cs = "Data Source=" + dbserver.Text + "," + dbport.Text + "; User ID=" + dbuser.Text + ";Password=" + dbpassword.Text + ";Trusted_Connection=false;";
                }

                SqlCommand thisdblist = new SqlCommand();
                SqlConnection sqlcon2 = new SqlConnection(cs);
                sqlcon2.Open();
                thisdblist.CommandText = "Select count(*) as total from [" + thisdb + "].information_schema.tables where table_type = 'base table' and table_name IN('kpi_setting','group_setting','group_kpi')";
                thisdblist.Connection = sqlcon2;

                //MessageBox.Show(thisdblist.CommandText);
                SqlDataReader checktable = thisdblist.ExecuteReader();
                checktable.Read();

                int num = Convert.ToInt32(checktable["total"].ToString());

                checktable.Close();
                sqlcon2.Close();
                if (num >= 3)
                {
                    return true;
                }
                else
                    return false;
            }
            catch (SqlException se2)
            {
                string err = "There is no " + thisdb + '\n'; // + se2.Message + "\n\n";

                //dberrormsg.Text += err;
                return false;
            }
        }


        private void updateDBlist()
        {
            SqlConnection sqlconn;
            btnInstall.Enabled = false;
            dberrormsg.Text = "";

            if (dbuser.Text == "")
            {
                isdbsetting = false;
                dbuserproblem.Visible = true;
                if (dbpassword.Text.Length == 0) dbpwdproblem.Visible = true;

                cs = "Data Source=" + dbserver.Text + "," + dbport.Text + "; Integrated Security=SSPI;Trusted_Connection=true;";
            }
            else
            {
                isdbsetting = true;
                dbuserproblem.Visible = false;
                if (dbpassword.Text.Length == 0) dbpwdproblem.Visible = true;
                else
                    dbpwdproblem.Visible = false;

                cs = "Data Source=" + dbserver.Text + "," + dbport.Text + "; User ID=" + dbuser.Text + ";Password=" + dbpassword.Text + ";Trusted_Connection=false;";
            }
            try
            {
                sqlconn = new SqlConnection(cs);
                sqlconn.Open();
                SqlCommand sqlcmd = new SqlCommand();
                //http://www.microsoft.com/technet/scriptcenter/resources/qanda/sept06/hey0914.mspx
                sqlcmd.CommandText = "Select Name From master.dbo.SysDatabases order by name";
                sqlcmd.Connection = sqlconn;
                SqlDataReader sqldblist = sqlcmd.ExecuteReader();
                //http://www.codeproject.com/KB/combobox/valuemembersample.aspx
                ArrayList adblists = new ArrayList();
                ArrayList fsdblist = new ArrayList();



                while (sqldblist.Read())
                {

                        string thisdb = sqldblist.GetString(0);
                        if(isQDB(thisdb))

                        adblists.Add(new AddValue(thisdb, thisdb));

                        if (isFSKPI(thisdb))
                        {
                            fsdblist.Add(new AddValue(thisdb, thisdb));
                        }


               
                }
                sqldblist.Close();
                sqlconn.Close();
                if (adblists.Count > 0)
                {
                    netiqdb.DataSource = adblists;
                    netiqdb.DisplayMember = "Display";
                    netiqdb.ValueMember = "Value";
                }
                if (fsdblist.Count > 0)
                {
                    fskpidb.DataSource = fsdblist;
                    fskpidb.DisplayMember = "Display";
                    fskpidb.ValueMember = "Value";
                }
                
                netiqdb.Text = config.SelectSingleNode("/config/db/qdb").FirstChild.Value;
                fskpidb.Text = config.SelectSingleNode("/config/db/fskpi").FirstChild.Value;
                

                if (isfskpidb && isnetiqdb && isdbsetting) btnInstall.Enabled = true;
                updateConfig();
            }
            catch (SqlException se)
            {
                string errormsg = "SQL Connection Error";
                //errormsg += "\ncs: " + cs ;
                errormsg += "\n\nException:\n\n";
                errormsg += se.Message;
                MessageBox.Show(errormsg);
            }
        }
        private void checkdb(bool msgbox)
        {
            if (dbuser.Text.Length == 0 || dbpassword.Text.Length == 0)
            {
                MessageBox.Show("DB username or password can't blank.\n Please set username and password.");
            }

            if (isQDB(netiqdb.Text))
            {
                    MessageBox.Show("NetIQ Setting OK.");
            }
            else
            {
                MessageBox.Show(netiqdb.Text +" is not NetIQ DB.");
            }

            if (isFSKPI(fskpidb.Text))
            {
                MessageBox.Show("FSKPI Setting OK.");
            }
            else
            {
                MessageBox.Show(fskpidb.Text + " is not FSKPI DB.");
            }
            
            

        }

        private void btnCheckdb_Click(object sender, EventArgs e)
        {
            checkdb(true);
        }

        private void dbserver_Leave(object sender, EventArgs e)
        {
            (new Thread(new ThreadStart(updateDBlist))).Start();
        }

        private void dbuser_Leave(object sender, EventArgs e)
        {
            (new Thread(new ThreadStart(updateDBlist))).Start();
        }

        private void dbpassword_Leave(object sender, EventArgs e)
        {
            (new Thread(new ThreadStart(updateDBlist))).Start();
        }

        private void dbport_Leave(object sender, EventArgs e)
        {
            (new Thread(new ThreadStart(updateDBlist))).Start();
        }

        private void netiqdb_Leave(object sender, EventArgs e)
        {
            updateConfig();
            if (!isQDB(netiqdb.Text))
            {
                MessageBox.Show(netiqdb.Text + " is not NetIQ DB. Please Checkagain");
                isnetiqdb = false;
            }
            (new Thread(new ThreadStart(updateDBlist))).Start();
        }

        private void fskpidb_Leave(object sender, EventArgs e)
        {
            updateConfig();


            if (!isFSKPI(fskpidb.Text) && isnetiqdb)
            {

                isfskpidb = false;
                // Initializes the variables to pass to the MessageBox.Show method.
                //http://msdn.microsoft.com/en-us/library/system.windows.forms.messagebox.show(VS.71).aspx
                string message = "There is no FSKPI tables in " + fskpidb.Text +". Do you want to install?";
                string caption = "No FSKPI Database";
                MessageBoxButtons buttons = MessageBoxButtons.YesNo;
                DialogResult result;

                // Displays the MessageBox.

                result = MessageBox.Show(this, message, caption, buttons,
                    MessageBoxIcon.Question, MessageBoxDefaultButton.Button1, 
                    MessageBoxOptions.RightAlign);

                if(result == DialogResult.Yes)
                {
                    createFSKPIDB createdb = new createFSKPIDB(config);
                    createdb.ShowDialog();

                }

            }
            (new Thread(new ThreadStart(updateDBlist))).Start();
  
        }

        private void dbserver_TextChanged(object sender, EventArgs e)
        {
            config.SelectSingleNode("/config/db/server").InnerText = dbserver.Text;
        }

        private void dbport_TextChanged(object sender, EventArgs e)
        {

            config.SelectSingleNode("/config/db/port").InnerText = dbport.Text;
        }

        private void dbuser_TextChanged(object sender, EventArgs e)
        {

            config.SelectSingleNode("/config/db/username").InnerText = dbuser.Text;
        }

        private void dbpassword_TextChanged(object sender, EventArgs e)
        {

            config.SelectSingleNode("/config/db/password").InnerText = dbpassword.Text; 
        }

        private void txtPath_TextChanged(object sender, EventArgs e)
        {
            config.SelectSingleNode("/config/installation/web/installfolder").InnerText = txtPath.Text;

        }

        private void VirtualWeb_Load(object sender, EventArgs e)
        {
            CheckForIllegalCrossThreadCalls = false;
        }






    }
}