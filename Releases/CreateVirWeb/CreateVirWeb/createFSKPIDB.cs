using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Text;
using System.Windows.Forms;
using System.Xml;
using System.Data.SqlClient;
using System.IO;
using System.Collections;
using System.Text.RegularExpressions;
using System.Threading;

namespace InstallFSKPI
{
    public partial class createFSKPIDB : Form
    {
        string cs;
        XmlDocument config;
        public createFSKPIDB(XmlDocument thisconfig)
        {
            InitializeComponent();

            config = thisconfig;
            dbserver.Text = config.SelectSingleNode("/config/db/server").InnerText;
            dbport.Text = config.SelectSingleNode("/config/db/port").InnerText;
            fskpidb.Text = config.SelectSingleNode("/config/db/fskpi").InnerText;
            netiqdb.Text = config.SelectSingleNode("/config/db/qdb").InnerText;

            dbuser.Text = config.SelectSingleNode("/config/db/username").FirstChild.Value;
            dbpassword.Text = config.SelectSingleNode("/config/db/password").FirstChild.Value;

            dbfolder.Text = config.SelectSingleNode("/config/installation/database/datafolder").FirstChild.Value;
            updateCS();

        }
        private void create_fskpidb()
        {

            SqlConnection fssqlcon = new SqlConnection(cs);

            try
            {
                fssqlcon.Open();

            }
            catch (SqlException se)
            {
                string errormsg = "SQL Connection Error";
                //errormsg += "\ncs: " + cs ;
                errormsg += "\n\nException:\n\n";
                errormsg += se.Message;
                MessageBox.Show(errormsg);
                //return false;
            }
            string batchfile = "install.sql";
            bool iserr = false;

            if (File.Exists(batchfile))
            {
                StreamReader SR;
                string S;
                SR = File.OpenText(batchfile);
                S = SR.ReadToEnd();
                SR.Close();

                string[] sqlcmd = Regex.Split(S, "GO");

                int numcmd = sqlcmd.Length;
                this.fskpiprogress.Maximum = numcmd;

                for (int i = 0; i < numcmd; i++)
                {
                    if (sqlcmd[i].Trim().Length > 0)
                    {
                        string thiscmd = sqlcmd[i].Trim();
                        if (thiscmd.Length > 0)
                        {
                            try
                            {

                                // sql cmd here.
                                //Console.WriteLine("cmd:" + thiscmd);
                                SqlCommand command = new SqlCommand();
                                thiscmd = thiscmd.Replace("*FSKPI*", fskpidb.Text);
                                thiscmd = thiscmd.Replace("*QDB*", netiqdb.Text);
                                thiscmd = thiscmd.Replace(@"D:\", dbfolder.Text+"\\");

                                command.CommandText = thiscmd;
                                command.CommandTimeout = 0;
                                command.CommandType = CommandType.Text;
                                command.Connection = fssqlcon;

                                this.runningState.Text = thiscmd;

                                command.ExecuteNonQuery();
                                this.fskpiprogress.Value = i;

                            }
                            catch (SqlException e)
                            {
                                string err = "error in: " + thiscmd;
                                err += "\n" + e.Message;
                                MessageBox.Show(err);
                                iserr = true;
                                SqlCommand com = new SqlCommand();
                                com.CommandText = "IF DB_ID (N'" + fskpidb.Text + "') IS NOT NULL DROP DATABASE " + fskpidb.Text;
                                com.Connection = fssqlcon;
                                com.ExecuteNonQuery();
                                i = numcmd;
                            }
                        }
                    }
                }


            }
            else
            {
                MessageBox.Show("Can't find install.sql.");
                iserr = true;
            }
            fssqlcon.Close();
            if (!iserr)
            {
                runningState.Text = "FSKPI DB create completed.";
                MessageBox.Show("FSKPI DB create completed.");
                createdb.Enabled = true;
                dbuser.Enabled = true;
                dbpassword.Enabled = true;
                dbfolder.Enabled = true; 
                createdb.Text = "Close";
                waitmsg.Text = "Done...";
                //return true;
            }
            else
            {
            //    return false;
            }
        }

        private void selectFolder_Click(object sender, EventArgs e)
        {
            FolderBrowserDialog fbd = new FolderBrowserDialog();


            if (fbd.ShowDialog() == DialogResult.OK)
            {
                dbfolder.Text = fbd.SelectedPath;
            }
        }

        private void dbuser_TextChanged(object sender, EventArgs e)
        {
            updateCS();
        }

        private void dbpassword_TextAlignChanged(object sender, EventArgs e)
        {
            updateCS();
        }

        private void updateCS()
        {
            if (authsspi.Checked)
            {
                cs = "Data Source=" + dbserver.Text + "," + dbport.Text + "; Integrated Security=SSPI;Trusted_Connection=true;";
            }
            else
            {
                cs = "Data Source=" + dbserver.Text + "," + dbport.Text + "; User ID=" + dbuser.Text + ";Password=" + dbpassword.Text + ";Trusted_Connection=false;";
            }
        }

        private void createdb_Click(object sender, EventArgs e)
        {
            if(createdb.Text == "Create")
            {
                waitmsg.Text = "Please wait....";
            createdb.Enabled = false;
            dbuser.Enabled = false;
            dbpassword.Enabled = false;
            dbfolder.Enabled = false;
            //http://www.bokebb.com/dev/english/1957/posts/195744748.shtml
            (new Thread(new ThreadStart(create_fskpidb))).Start();
            }
            else
            {
                this.Close();
            }
        } 

        private void createFSKPIDB_Load(object sender, EventArgs e)
        {
            CheckForIllegalCrossThreadCalls = false;
        }

        private void authsspi_CheckedChanged(object sender, EventArgs e)
        {
            if (authsspi.Checked)
            {
                dbuser.Enabled = false;
                dbpassword.Enabled = false;

            }
            else
            {
                dbuser.Enabled = true;
                dbpassword.Enabled = true;
            }
        }
    }
}