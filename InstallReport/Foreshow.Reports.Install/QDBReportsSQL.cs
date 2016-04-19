using System.Data.SqlClient;
using System.Drawing;

namespace Foreshow.Reports.QDB.Install
{
    partial class Form1
    {
        #region [InstallQDB_SP]

        private void Install_QDB()
        {
            if (_serverName.Length == 0 && _qdb.Length == 0) return;

            if (_auth == "Windows")
            {
                this._connectString = "Data Source=" + this._serverName + "," + _dbport + "; Initial Catalog=" + _qdb + ";Integrated Security=SSPI;Trusted_Connection=true;";
            }
            else
            {
                this._connectString = "Data Source=" + this._serverName + "," + _dbport + "; Initial Catalog=" + _qdb + ";User ID=" + _uid + ";Password=" + _pwd + ";Trusted_Connection=false;";
            }
            myLogger.Add("Connecting to " + _serverName);

            statusmsg.Text = "Connecting to " + _serverName;

            sqlserverconnect();

            if (!_error)
            {
                myLogger.Add("----------------------------------------");
                myLogger.Add("Created Procedure and Function.");

                myLogger.Add("\tcreate fn_ParseText2Table");
                create_fn_ParseText2Table();

                myLogger.Add("\tcreate_FSPerformanceSummary");
                create_FSPerformanceSummary();

                myLogger.Add("\tcreate_FSPerformanceGroupHourly");
                create_FSPerformanceGroupHourly();
            }
            if (!_error)
            {
                myLogger.Add("Check Created Procedure.");

                SqlCommand cmd = new SqlCommand(@"SELECT name,Type FROM sysobjects
WHERE (type = 'P' AND name like 'FS_Domain%') or
(
	Type in ('TF','FN','IF','P')
	and
	(
		name in( 'fn_ParseText2Table' , 'FSPerformanceSummary', 'FSPerformanceGroupHourly')
		)
)
                                            ", _sqlconn);

                SqlDataReader rdr = cmd.ExecuteReader();
                int num = 0;
                string msg = string.Empty;
                while (rdr.Read())
                {
                    msg += "\t" + rdr[0] + "\n";
                    num++;
                    myLogger.Add("\t " + rdr[0]);
                }
                if (num == 3)
                {
                    statusmsg.Text = "預存程序建立完成 @ " + _serverName;
                    statusmsg.ForeColor = Color.CadetBlue;
                    // MessageBox.Show("預存程序建立完成\n\n" + _serverName +"\n\n" + msg);
                    myLogger.Add("預存程序建立完成 @ " + _serverName);
                }
                else
                {
                    myLogger.Add("預存程序建立不完整 @ " + _serverName);

                    statusmsg.Text = "預存程序建立不完整 @ " + _serverName;
                    statusmsg.ForeColor = Color.DarkRed;
                    //MessageBox.Show("預存程序建立不完整\n" + _serverName + "\n\n" + msg);
                }
                rdr.Close();

                myLogger.Add("----------------------------------------");
            }
            //statusmsg.Text = "Disconnect: " + _serverName;
            if (_sqlconn != null)
                _sqlconn.Close();
            myLogger.Add("Disconnected:  " + _serverName);
            //statusmsg.Text = "Connection State: " + _sqlconn.State.ToString();
        }

        #endregion [InstallQDB_SP]

        #region UninstallQDB_SP

        private void deleteStoredProcedure()
        {
            if (_serverName.Length == 0 && _qdb.Length == 0) return;

            if (autentication.SelectedValue.ToString() == "Windows")
            {
                this._connectString = "Data Source=" + this._serverName + "," + _dbport + "; Initial Catalog=" + _qdb + ";Integrated Security=SSPI;Trusted_Connection=true;";
            }
            else
            {
                this._connectString = "Data Source=" + this._serverName + "," + _dbport + "; Initial Catalog=" + _qdb + ";User ID=" + _uid + ";Password=" + _pwd + ";Trusted_Connection=false;";
            }
            statusmsg.Text = "Connecting to " + _serverName;
            myLogger.Add("Connecting to " + _serverName);

            sqlserverconnect();
            myLogger.Add("Connected to " + _serverName);
            if (!_error)
            {
                myLogger.Add("Delete FSPerformanceGroupHourly");
                sqlCmd(@"
                IF OBJECT_ID ( 'dbo.FSPerformanceGroupHourly', 'P' ) IS NOT NULL
                    DROP PROCEDURE dbo.FSPerformanceGroupHourly;
                ");

                myLogger.Add("Delete FSPerformanceSummary");
                sqlCmd(@"
                IF OBJECT_ID ( 'dbo.FSPerformanceSummary', 'P' ) IS NOT NULL
                    DROP PROCEDURE dbo.FSPerformanceSummary;
                ");

                myLogger.Add("Delete fn_ParseText2Table");
                sqlCmd(@"
                 IF OBJECT_ID('dbo.fn_ParseText2Table') IS NOT NULL
	                DROP FUNCTION dbo.fn_ParseText2Table
                ");
            }
            //statusmsg.Text = "Disconnect: " + _serverName;
            if (_sqlconn != null)
                this._sqlconn.Close();

            myLogger.Add("Disconnect: " + _serverName);
        }

        #endregion UninstallQDB_SP

        #region [SP Code]

        private void create_fn_ParseText2Table()
        {
            statusmsg.Text = "Creating fn_ParseText2Table";
            sqlCmd(Properties.Resources.fn_ParseText2Table);
            //http://stackoverflow.com/questions/1192054/load-image-from-resources-in-c-sharp
        }

        private void create_FSPerformanceSummary()
        {
            statusmsg.Text = "Creating FSPerformanceSummary";

            sqlCmd(Properties.Resources.FSPerformanceSummary);
        }

        private void create_FSPerformanceGroupHourly()
        {
            statusmsg.Text = "Creating FSPerformanceGroupHourly";
            sqlCmd(Properties.Resources.FSPerformanceGroupHourly);
        }

        #endregion [SP Code]
    }
}