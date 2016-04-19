using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Text;
using System.Windows.Forms;


namespace TelnetApp
{
    public partial class FsTelnet : Form
    {
        public FsTelnet()
        {

            InitializeComponent();
            this.txtHostname.Focus();

        }

        private void Run_Click(object sender, EventArgs e)
        {
            this.Status_lavel.Text = "";
            this.outputShow.Text = "";
            telnetconnect();
        }






        private void telnetconnect()
        {
            Boolean thisError = false;
            this.Status_lavel.Text = "";
            this.outputShow.Text = "";

            if (this.txtcmd.Text == "")
            {
                this.Status_lavel.Text += "No Command defined.";
                this.txtcmd.Focus();
                thisError = true;    
            }
            if (this.txtPassword.Text == "")
            {
                this.Status_lavel.Text += "No password defined.";
                this.txtPassword.Focus();
                thisError = true;
            }

            if (this.txtUsername.Text == "")
            {
                this.Status_lavel.Text += "No Username defined.";
                this.txtUsername.Focus();
                thisError = true;
            }

            if (this.txtHostname.Text == "")
            {
                this.Status_lavel.Text += "No Hostname defined.";
                this.txtHostname.Focus();
                thisError = true;
            } 
 
           
            try
            {
                if(thisError == false)
                {

                FsTelnetCom.FsTelnetCom thistelnet = new FsTelnetCom.FsTelnetCom();

                thistelnet.hostname = this.txtHostname.Text;
                thistelnet.username = this.txtUsername.Text;
                thistelnet.password = this.txtPassword.Text;
                thistelnet.cmdtimeout = Convert.ToInt32(this.txtcmdout.Text);
                thistelnet.port = Convert.ToInt32(this.txtPort.Text);
                thistelnet.sessiontimeout = Convert.ToInt32(this.txtSessionOut.Text);
                thistelnet.cmdterminator = this.txtcmdTerminator.Text.Replace("\\n", "\n").Replace("\\r", "\r");
                thistelnet.loginprompt = this.txtLoginPrompt.Text;
                thistelnet.passwordprompt = this.txtPasswdPrompt.Text;
                thistelnet.shellprompt = this.txtShellPrompt.Text;

                this.Status_lavel.Text = "connecting to server " + thistelnet.hostname;

                string errmsg = thistelnet.telnetsessionconnect();

                this.Status_lavel.Text = "Try to connecting...";
                if (errmsg == "")
                {
                    this.Status_lavel.Text = "Connected to server " + thistelnet.hostname;

                    this.Status_lavel.Text += " and running command " + this.txtcmd.Text;

                    this.outputShow.Text = thistelnet.sessionsend(this.txtcmd.Text);

                    this.txtcmd.AutoCompleteCustomSource.Add(this.txtcmd.Text);
                    this.txtHostname.AutoCompleteCustomSource.Add(this.txtHostname.Text);
                    this.txtUsername.AutoCompleteCustomSource.Add(this.txtUsername.Text);
                    this.txtPort.AutoCompleteCustomSource.Add(this.txtPort.Text);

                }
                else
                {
                    this.outputShow.Text = errmsg;
                    this.Status_lavel.Text = "Error Occur..";
                }
                this.Status_lavel.Text = "Disconnect from " + thistelnet.hostname;
                thistelnet.disconnect();


                }

            }
            catch (System.Exception err)
            {
                this.outputShow.Text = err.Message;
            }
        }

        private void FsTelnet_KeyDown(object sender, KeyEventArgs e)
        {
            if (e.KeyCode == Keys.Enter)
            {
                telnetconnect();
            }
        }

        private void txtcmd_KeyDown(object sender, KeyEventArgs e)
        {
            if (e.KeyCode == Keys.Enter)
            {
                telnetconnect();
            }
        }

        private void txtHostname_KeyDown(object sender, KeyEventArgs e)
        {
            if (e.KeyCode == Keys.Enter)
            {
                this.txtUsername.Focus();
            }
        }

        private void txtUsername_KeyDown(object sender, KeyEventArgs e)
        {
            if (e.KeyCode == Keys.Enter)
            {
                this.txtPassword.Focus();
            }
        }

        private void txtPassword_KeyDown(object sender, KeyEventArgs e)
        {
            if (e.KeyCode == Keys.Enter)
            {
                this.txtcmd.Focus();
            }
        }
    }
}