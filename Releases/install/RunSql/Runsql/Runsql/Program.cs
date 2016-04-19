using System;
using System.Collections.Generic;

using System.Text;
using System.IO;

using System.Data.SqlClient;
using System.Data;

using System.Text.RegularExpressions;
using System.Xml;


namespace RunsqlBatch
{
    class Program
    {

        static void Main(string[] args)
        {
            string  batchfile = "install.sql";
            string configfile = "../config.xml";
            String[] cmdline = Environment.GetCommandLineArgs(); // Get the command line parameter
            


            if (cmdline.Length > 1) // If no parameter is given will show user the usage
            {

                if(cmdline[1].Length > 0)
                configfile = cmdline[1];
                if(cmdline[2].Length > 0 )
                batchfile = cmdline[2];
            }

            if(!(File.Exists(configfile) && File.Exists(batchfile)))
            {
                string missing = "" ;
                if (!File.Exists(configfile)) missing = configfile;
                if (!File.Exists(batchfile)) missing += ((missing.Length > 0) ? "," : "") + batchfile;
                Console.WriteLine(missing + ": not found. Please use [" + cmdline[0] + " config.xml " +" <sql.batch.file>]");
                Console.ReadLine();
                return;

            }

            FileStream fs = new FileStream(configfile, FileMode.Open, FileAccess.Read,
                               FileShare.ReadWrite);
            XmlDocument xmldoc = new XmlDocument();
            xmldoc.Load(fs);

            XmlElement edoc = xmldoc.DocumentElement;
            string dbserver = edoc.SelectSingleNode("/config/db/server").InnerXml.Trim();

            string dbport = edoc.SelectSingleNode("/config/db/port").InnerXml.Trim();
            string dbusername = edoc.SelectSingleNode("/config/db/username").InnerXml.Trim(); 
            string dbpassword = edoc.SelectSingleNode("/config/db/password").InnerXml.Trim();


            string fskpi = edoc.SelectSingleNode("/config/db/fskpi").InnerXml.Trim();
            string qdb = edoc.SelectSingleNode("/config/db/qdb").InnerXml.Trim();

            string cs;

            if (dbusername == "")
            {
                cs = "Data Source=" + dbserver + "," + dbport + "; Initial Catalog=" + qdb + ";Integrated Security=SSPI;Trusted_Connection=true;";
            }
            else
            {
                cs = "Data Source=" + dbserver + "," + dbport + "; Initial Catalog=" + qdb + ";User ID=" + dbusername + ";Password=" + dbpassword + ";Trusted_Connection=false;";
            }

            SqlConnection sqlconn;
           
            
            
            try
            {
                sqlconn = new SqlConnection(cs);
                sqlconn.Open();
            }
            catch (SqlException e)
            {
                Console.WriteLine("SQL Connection Error");
                Console.WriteLine("cs: " + cs);
                Console.WriteLine("Exception:");
                Console.WriteLine(e.ToString());
                return;

            }


            if (File.Exists(batchfile))
            {
                StreamReader SR;
                string S;
                SR = File.OpenText(batchfile);
                Console.WriteLine("Reading... UnInstall SQL Batch file.");
                S = SR.ReadToEnd();
                SR.Close();

                string[] sqlcmd = Regex.Split(S, "GO");

                int numcmd = sqlcmd.Length;

                for (int i = 0; i < numcmd; i++)
                {
                    if (sqlcmd[i].Trim().Length > 0 )
                    {
                        string thiscmd = sqlcmd[i].Trim();
                        if (thiscmd.Length > 0)
                        {
                            try
                            {
                                // sql cmd here.
                                //Console.WriteLine("cmd:" + thiscmd);
                                SqlCommand command = new SqlCommand();
                                thiscmd = thiscmd.Replace("FSKPI", fskpi);
                                thiscmd = thiscmd.Replace("QDB", qdb);

                                Console.WriteLine("Running: " + thiscmd);
                                Console.ReadKey();
/*
                                command.CommandText = thiscmd;
                                command.CommandTimeout = 15;
                                command.CommandType = CommandType.Text;
                                command.Connection = sqlconn;

                                command.ExecuteNonQuery();
 */
                            }
                            catch (SqlException e)
                            {
                                Console.WriteLine("error in: " + thiscmd);
                                Console.WriteLine("**" + e.ToString());
                                return;
                            }
                            //Console.ReadLine();
                        }
                    }
                }


            }
            sqlconn.Close();
            Console.WriteLine("Installation Complete. Please Press ENTER to Continuse......");
            Console.ReadLine();
        }

    }
}
