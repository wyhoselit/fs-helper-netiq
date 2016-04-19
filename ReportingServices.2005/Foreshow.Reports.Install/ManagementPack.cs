using System;
using System.Collections.Generic;
using System.Text;
using System.Data.SqlClient;
using System.Drawing;
using System.Windows.Forms;

using Microsoft.EnterpriseManagement;
using Microsoft.EnterpriseManagement.Configuration;
using Microsoft.EnterpriseManagement.Configuration.IO;
using System.IO;
using Microsoft.EnterpriseManagement.Common;
using System.Collections.ObjectModel;


namespace Foreshow.Reports.QDB.Install
{
    partial class Form1
    {

        #region [Import MP]
        private void importMPs()
        {
            if (_error) return;
            if (mgServer.Text.Length == 0)
            {
                statusmsg.Text = "No Management Group Information";
                myLogger.Add("No Management Group Information");
                return;
            }




            statusmsg.Text = "Import MP";
            myLogger.Add("Start Import MP ");

            try
            {
                statusmsg.Text = "Connecting to Management Group....";
                myLogger.Add("Connecting to Management Group...." + mgServer.Text );
                ManagementGroup mg = new ManagementGroup(mgServer.Text);
                ImportMP(mg, "Foreshow.Reports.ACS.mp");
                //ImportMP(mg, "FISC.Reports.ACS.Domain.xml");
            }
            catch (Exception sde)
            {
                if (sde.InnerException != null)
                {

                    _errmsg += "Connect to ManagementGroup Failed.\n\n" + sde.InnerException.Message;
                    myLogger.Add("Connect to ManagementGroup Failed.\n\n" + sde.InnerException.Message);


                }
                else
                {
                    _errmsg += "Connect to ManagementGroup Failed.\n\n" + sde.Message;
                    myLogger.Add("Connect to ManagementGroup Failed.\n\n" + sde.Message);

                }


                //MessageBox.Show(_errmsg, "Error", MessageBoxButtons.OK, MessageBoxIcon.Error);
                _error = true;
                return;
            }


        }

        private void ImportMP(ManagementGroup mg, string mpFile)
        {
            if (_error) return;
            try
            {
                string mpDir = Application.StartupPath + @"\mp\";
                
                if (!Directory.Exists(mpDir))
                {
                    mpDir = Application.StartupPath + @"\";

                    myLogger.Add("No MP Directory in " + mpDir);
                    statusmsg.Text = "No MP Directory in " + mpDir;
                    return;
                }
                //string[] mpList = Directory.GetFiles(mpDir, "*.mp");
                //mpList += Directory.GetFiles(mpDir, "*.xml");

                if (File.Exists(mpDir + mpFile))
                {
                   

                    ManagementPack mp = new ManagementPack(mpDir + mpFile);
                    myLogger.Add("Import " + mp.DisplayName + "Version: " + mp.Version.ToString());

                    statusmsg.Text = "Import " + mp.DisplayName;

                    //Check Server MP version
                    string query = "Name='" + mp.Name + "'";
                    ManagementPackCriteria mpCriteria = new ManagementPackCriteria(query);
                    ReadOnlyCollection<ManagementPack> mpCollection = mg.GetManagementPacks(mpCriteria);

                    if (mpCollection.Count == 0)
                    {
                        myLogger.Add( mp.DisplayName + " not found on Server");

                        mg.ImportManagementPack(mp);
                        statusmsg.Text = mp.DisplayName + " 已安裝";
                        myLogger.Add(mp.DisplayName + " 已安裝");

                    }
                    else
                    {
                        myLogger.Add("Imported MP Current Version: " + mpCollection[0].Version.ToString());

                        if (mpCollection[0].Version.ToString() != mp.Version.ToString())
                        {
                            myLogger.Add(mp.DisplayName + " Version Different, reimport MP");
                            mg.ImportManagementPack(mp);
                        }
                        myLogger.Add(mp.DisplayName + " 已安裝");
                        statusmsg.Text = mp.DisplayName + " 已安裝";

                    }
                }
            }
            catch (Exception mpe)
            {
                if (mpe.InnerException != null)
                {


                    _errmsg += "Import MP Failed\n\n" + mpe.InnerException.Message;
                    //MessageBox.Show(_errmsg, "Error", MessageBoxButtons.OK, MessageBoxIcon.Error);
                    myLogger.Add("Import MP Failed\n\n" + mpe.InnerException.Message);
                }
                else
                {

                    _errmsg += "Import MP Failed\n\n" + mpe.Message;
                    //MessageBox.Show(_errmsg, "Error", MessageBoxButtons.OK, MessageBoxIcon.Error);
                    myLogger.Add("Import MP Failed\n\n" + mpe.Message);

                }

                _error = true;
                return;
            }
        }

        #endregion [Import MP]

        #region [Uninstall MP]
        private void uninstallMPs()
        {
            if (_error) return;
            if (mgServer.Text.Length == 0)
            {
                myLogger.Add("No Management Group Information");
                statusmsg.Text = "No Management Group Information";

                return;
            }

            statusmsg.Text = "Uninstall MPs";
            myLogger.Add("Uninstall MPs");

            try
            {
                statusmsg.Text = "Connecting to Management Group....";
                myLogger.Add("Connecting to Management Group...." + mgServer.Text );
                ManagementGroup mg = new ManagementGroup(mgServer.Text);

                
                //removeMP(mg, "FISC.Reports.ACS.Domain");

                removeMP(mg, "Foreshow.Reports.ACS");
            }
            catch (Exception sde)
            {
                _errmsg += "Connect to ManagementGroup Failed.\n\n" + sde.Message;

                //MessageBox.Show(_errmsg, "Error", MessageBoxButtons.OK, MessageBoxIcon.Error);
                myLogger.Add("Connect to ManagementGroup Failed " + mgServer.Text + "\n\n" + sde.Message);

                _error = true;
                return;
            }


        }

        private void removeMP(ManagementGroup mg, string mpName)
        {
            if(_error)  return;
            try
            {

                //Check Server MP version
                string query = "Name='" + mpName + "'";
                ManagementPackCriteria mpCriteria = new ManagementPackCriteria(query);
                ReadOnlyCollection<ManagementPack> mpCollection = mg.GetManagementPacks(mpCriteria);
                
                if (mpCollection.Count == 0)
                {
                    statusmsg.Text = mpName + " 未安裝";
                    myLogger.Add(mpName + " 未安裝");

                }
                else
                {
                    mg.UninstallManagementPack(mpCollection[0]);
                    myLogger.Add(mpName + " 已解除安裝");
                    statusmsg.Text = mpName + " 已解除安裝";
                }

            }
            catch (Exception mpe)
            {
                if (mpe.InnerException != null)
                {

                    _errmsg += "Uninstall MP Failed\n\n" + mpe.InnerException.Message;
                    //MessageBox.Show(_errmsg, "Error", MessageBoxButtons.OK, MessageBoxIcon.Error);
                    myLogger.Add("Uninstall MP Failed\n\n" + mpe.InnerException.Message);

                }
                else
                {
                    _errmsg += "Uninstall MP Failed\n\n" + mpe.Message;
                    //MessageBox.Show(_errmsg, "Error", MessageBoxButtons.OK, MessageBoxIcon.Error);
                    myLogger.Add("Uninstall MP Failed\n\n" + mpe.Message);
                }


                _error = true;
                return;
            }
        }

        #endregion [Import MP]


    }
}