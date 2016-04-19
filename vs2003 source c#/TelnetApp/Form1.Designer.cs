namespace TelnetApp
{
    partial class FsTelnet
    {
        /// <summary>
        /// Required designer variable.
        /// </summary>
        private System.ComponentModel.IContainer components = null;

        /// <summary>
        /// Clean up any resources being used.
        /// </summary>
        /// <param name="disposing">true if managed resources should be disposed; otherwise, false.</param>
        protected override void Dispose(bool disposing)
        {
            if (disposing && (components != null))
            {
                components.Dispose();
            }
            base.Dispose(disposing);
        }

        #region Windows Form Designer generated code

        /// <summary>
        /// Required method for Designer support - do not modify
        /// the contents of this method with the code editor.
        /// </summary>
        private void InitializeComponent()
        {
            this.components = new System.ComponentModel.Container();
            this.label1 = new System.Windows.Forms.Label();
            this.label2 = new System.Windows.Forms.Label();
            this.label3 = new System.Windows.Forms.Label();
            this.label4 = new System.Windows.Forms.Label();
            this.groupBox2 = new System.Windows.Forms.GroupBox();
            this.outputShow = new System.Windows.Forms.RichTextBox();
            this.label6 = new System.Windows.Forms.Label();
            this.txtHostname = new System.Windows.Forms.TextBox();
            this.txtShellPrompt = new System.Windows.Forms.TextBox();
            this.txtUsername = new System.Windows.Forms.TextBox();
            this.tabPage2 = new System.Windows.Forms.TabPage();
            this.Run = new System.Windows.Forms.Button();
            this.txtcmd = new System.Windows.Forms.TextBox();
            this.txtPort = new System.Windows.Forms.TextBox();
            this.txtPassword = new System.Windows.Forms.TextBox();
            this.label12 = new System.Windows.Forms.Label();
            this.tabControl1 = new System.Windows.Forms.TabControl();
            this.tabPage1 = new System.Windows.Forms.TabPage();
            this.txtcmdTerminator = new System.Windows.Forms.TextBox();
            this.txtcmdout = new System.Windows.Forms.TextBox();
            this.txtSessionOut = new System.Windows.Forms.TextBox();
            this.txtPasswdPrompt = new System.Windows.Forms.TextBox();
            this.txtLoginPrompt = new System.Windows.Forms.TextBox();
            this.label11 = new System.Windows.Forms.Label();
            this.label10 = new System.Windows.Forms.Label();
            this.label13 = new System.Windows.Forms.Label();
            this.label5 = new System.Windows.Forms.Label();
            this.label8 = new System.Windows.Forms.Label();
            this.label9 = new System.Windows.Forms.Label();
            this.label7 = new System.Windows.Forms.Label();
            this.statusStrip1 = new System.Windows.Forms.StatusStrip();
            this.Status_lavel = new System.Windows.Forms.ToolStripStatusLabel();
            this.fsTelnetBindingSource = new System.Windows.Forms.BindingSource(this.components);
            this.groupBox2.SuspendLayout();
            this.tabPage2.SuspendLayout();
            this.tabControl1.SuspendLayout();
            this.tabPage1.SuspendLayout();
            this.statusStrip1.SuspendLayout();
            ((System.ComponentModel.ISupportInitialize)(this.fsTelnetBindingSource)).BeginInit();
            this.SuspendLayout();
            // 
            // label1
            // 
            this.label1.AutoSize = true;
            this.label1.Location = new System.Drawing.Point(6, 12);
            this.label1.Name = "label1";
            this.label1.Size = new System.Drawing.Size(66, 14);
            this.label1.TabIndex = 0;
            this.label1.Text = "Hostname:";
            // 
            // label2
            // 
            this.label2.AutoSize = true;
            this.label2.Location = new System.Drawing.Point(8, 41);
            this.label2.Name = "label2";
            this.label2.Size = new System.Drawing.Size(64, 14);
            this.label2.TabIndex = 0;
            this.label2.Text = "username:";
            // 
            // label3
            // 
            this.label3.AutoSize = true;
            this.label3.Location = new System.Drawing.Point(10, 73);
            this.label3.Name = "label3";
            this.label3.Size = new System.Drawing.Size(62, 14);
            this.label3.TabIndex = 0;
            this.label3.Text = "Password:";
            // 
            // label4
            // 
            this.label4.AutoSize = true;
            this.label4.Location = new System.Drawing.Point(29, 69);
            this.label4.Name = "label4";
            this.label4.Size = new System.Drawing.Size(80, 14);
            this.label4.TabIndex = 0;
            this.label4.Text = "Shell Prompt:";
            // 
            // groupBox2
            // 
            this.groupBox2.Controls.Add(this.outputShow);
            this.groupBox2.Location = new System.Drawing.Point(14, 179);
            this.groupBox2.Name = "groupBox2";
            this.groupBox2.Size = new System.Drawing.Size(608, 248);
            this.groupBox2.TabIndex = 1;
            this.groupBox2.TabStop = false;
            this.groupBox2.Text = "Output";
            // 
            // outputShow
            // 
            this.outputShow.Location = new System.Drawing.Point(0, 21);
            this.outputShow.Name = "outputShow";
            this.outputShow.ReadOnly = true;
            this.outputShow.Size = new System.Drawing.Size(600, 221);
            this.outputShow.TabIndex = 1;
            this.outputShow.Text = "";
            // 
            // label6
            // 
            this.label6.AutoSize = true;
            this.label6.Location = new System.Drawing.Point(7, 107);
            this.label6.Name = "label6";
            this.label6.Size = new System.Drawing.Size(65, 14);
            this.label6.TabIndex = 0;
            this.label6.Text = "Command:";
            // 
            // txtHostname
            // 
            this.txtHostname.AutoCompleteMode = System.Windows.Forms.AutoCompleteMode.SuggestAppend;
            this.txtHostname.AutoCompleteSource = System.Windows.Forms.AutoCompleteSource.CustomSource;
            this.txtHostname.Location = new System.Drawing.Point(78, 9);
            this.txtHostname.Name = "txtHostname";
            this.txtHostname.Size = new System.Drawing.Size(140, 22);
            this.txtHostname.TabIndex = 1;
            this.txtHostname.KeyDown += new System.Windows.Forms.KeyEventHandler(this.txtHostname_KeyDown);
            // 
            // txtShellPrompt
            // 
            this.txtShellPrompt.Location = new System.Drawing.Point(115, 66);
            this.txtShellPrompt.Name = "txtShellPrompt";
            this.txtShellPrompt.Size = new System.Drawing.Size(68, 22);
            this.txtShellPrompt.TabIndex = 3;
            this.txtShellPrompt.Text = "$";
            // 
            // txtUsername
            // 
            this.txtUsername.AutoCompleteCustomSource.AddRange(new string[] {
            "root"});
            this.txtUsername.AutoCompleteMode = System.Windows.Forms.AutoCompleteMode.SuggestAppend;
            this.txtUsername.AutoCompleteSource = System.Windows.Forms.AutoCompleteSource.CustomSource;
            this.txtUsername.Location = new System.Drawing.Point(78, 41);
            this.txtUsername.Name = "txtUsername";
            this.txtUsername.Size = new System.Drawing.Size(140, 22);
            this.txtUsername.TabIndex = 2;
            this.txtUsername.KeyDown += new System.Windows.Forms.KeyEventHandler(this.txtUsername_KeyDown);
            // 
            // tabPage2
            // 
            this.tabPage2.Controls.Add(this.Run);
            this.tabPage2.Controls.Add(this.txtcmd);
            this.tabPage2.Controls.Add(this.txtPort);
            this.tabPage2.Controls.Add(this.txtPassword);
            this.tabPage2.Controls.Add(this.txtUsername);
            this.tabPage2.Controls.Add(this.label12);
            this.tabPage2.Controls.Add(this.label1);
            this.tabPage2.Controls.Add(this.txtHostname);
            this.tabPage2.Controls.Add(this.label6);
            this.tabPage2.Controls.Add(this.label3);
            this.tabPage2.Controls.Add(this.label2);
            this.tabPage2.Location = new System.Drawing.Point(4, 23);
            this.tabPage2.Name = "tabPage2";
            this.tabPage2.Padding = new System.Windows.Forms.Padding(3);
            this.tabPage2.Size = new System.Drawing.Size(602, 134);
            this.tabPage2.TabIndex = 1;
            this.tabPage2.Text = "General";
            this.tabPage2.UseVisualStyleBackColor = true;
            // 
            // Run
            // 
            this.Run.Location = new System.Drawing.Point(498, 105);
            this.Run.Name = "Run";
            this.Run.Size = new System.Drawing.Size(75, 23);
            this.Run.TabIndex = 5;
            this.Run.Text = "Run";
            this.Run.UseVisualStyleBackColor = true;
            this.Run.Click += new System.EventHandler(this.Run_Click);
            // 
            // txtcmd
            // 
            this.txtcmd.AutoCompleteCustomSource.AddRange(new string[] {
            "/usr/netiq/tru64/cpuusage.pl",
            "/usr/netiq/tru64/iostat.pl  ",
            "/usr/netiq/tru64/memoryusage.pl  ",
            "/usr/netiq/tru64/numprocess.pl     ",
            "/usr/netiq/tru64/top.pl",
            "/usr/netiq/tru64/diskfreespace.pl ",
            "/usr/netiq/tru64/ipcs.pl    ",
            "/usr/netiq/tru64/netstat.pl      ",
            "/usr/netiq/tru64/processdetail.pl oracle",
            "ls -al",
            "w",
            "who",
            "df",
            "vmstat",
            "pwd"});
            this.txtcmd.AutoCompleteMode = System.Windows.Forms.AutoCompleteMode.SuggestAppend;
            this.txtcmd.AutoCompleteSource = System.Windows.Forms.AutoCompleteSource.CustomSource;
            this.txtcmd.Location = new System.Drawing.Point(79, 107);
            this.txtcmd.Name = "txtcmd";
            this.txtcmd.Size = new System.Drawing.Size(413, 22);
            this.txtcmd.TabIndex = 4;
            this.txtcmd.KeyDown += new System.Windows.Forms.KeyEventHandler(this.txtcmd_KeyDown);
            // 
            // txtPort
            // 
            this.txtPort.AutoCompleteCustomSource.AddRange(new string[] {
            "23"});
            this.txtPort.AutoCompleteMode = System.Windows.Forms.AutoCompleteMode.SuggestAppend;
            this.txtPort.AutoCompleteSource = System.Windows.Forms.AutoCompleteSource.CustomSource;
            this.txtPort.Location = new System.Drawing.Point(542, 9);
            this.txtPort.Name = "txtPort";
            this.txtPort.Size = new System.Drawing.Size(31, 22);
            this.txtPort.TabIndex = 6;
            this.txtPort.Text = "23";
            // 
            // txtPassword
            // 
            this.txtPassword.HideSelection = false;
            this.txtPassword.Location = new System.Drawing.Point(78, 73);
            this.txtPassword.Name = "txtPassword";
            this.txtPassword.Size = new System.Drawing.Size(140, 22);
            this.txtPassword.TabIndex = 3;
            this.txtPassword.UseSystemPasswordChar = true;
            this.txtPassword.KeyDown += new System.Windows.Forms.KeyEventHandler(this.txtPassword_KeyDown);
            // 
            // label12
            // 
            this.label12.AutoSize = true;
            this.label12.Location = new System.Drawing.Point(502, 12);
            this.label12.Name = "label12";
            this.label12.Size = new System.Drawing.Size(34, 14);
            this.label12.TabIndex = 0;
            this.label12.Text = "Port:";
            // 
            // tabControl1
            // 
            this.tabControl1.Controls.Add(this.tabPage2);
            this.tabControl1.Controls.Add(this.tabPage1);
            this.tabControl1.Location = new System.Drawing.Point(12, 12);
            this.tabControl1.Name = "tabControl1";
            this.tabControl1.SelectedIndex = 0;
            this.tabControl1.Size = new System.Drawing.Size(610, 161);
            this.tabControl1.TabIndex = 5;
            // 
            // tabPage1
            // 
            this.tabPage1.Controls.Add(this.txtcmdTerminator);
            this.tabPage1.Controls.Add(this.txtcmdout);
            this.tabPage1.Controls.Add(this.txtSessionOut);
            this.tabPage1.Controls.Add(this.txtPasswdPrompt);
            this.tabPage1.Controls.Add(this.txtLoginPrompt);
            this.tabPage1.Controls.Add(this.txtShellPrompt);
            this.tabPage1.Controls.Add(this.label11);
            this.tabPage1.Controls.Add(this.label10);
            this.tabPage1.Controls.Add(this.label13);
            this.tabPage1.Controls.Add(this.label5);
            this.tabPage1.Controls.Add(this.label8);
            this.tabPage1.Controls.Add(this.label9);
            this.tabPage1.Controls.Add(this.label7);
            this.tabPage1.Controls.Add(this.label4);
            this.tabPage1.Location = new System.Drawing.Point(4, 23);
            this.tabPage1.Name = "tabPage1";
            this.tabPage1.Size = new System.Drawing.Size(602, 134);
            this.tabPage1.TabIndex = 2;
            this.tabPage1.Text = "Properties";
            this.tabPage1.UseVisualStyleBackColor = true;
            // 
            // txtcmdTerminator
            // 
            this.txtcmdTerminator.Location = new System.Drawing.Point(115, 98);
            this.txtcmdTerminator.Name = "txtcmdTerminator";
            this.txtcmdTerminator.Size = new System.Drawing.Size(68, 22);
            this.txtcmdTerminator.TabIndex = 8;
            this.txtcmdTerminator.Text = "\\n\\r";
            // 
            // txtcmdout
            // 
            this.txtcmdout.Location = new System.Drawing.Point(325, 41);
            this.txtcmdout.Name = "txtcmdout";
            this.txtcmdout.Size = new System.Drawing.Size(52, 22);
            this.txtcmdout.TabIndex = 7;
            this.txtcmdout.Text = "12000";
            // 
            // txtSessionOut
            // 
            this.txtSessionOut.Location = new System.Drawing.Point(325, 11);
            this.txtSessionOut.Name = "txtSessionOut";
            this.txtSessionOut.Size = new System.Drawing.Size(52, 22);
            this.txtSessionOut.TabIndex = 6;
            this.txtSessionOut.Text = "12000";
            // 
            // txtPasswdPrompt
            // 
            this.txtPasswdPrompt.Location = new System.Drawing.Point(115, 38);
            this.txtPasswdPrompt.Name = "txtPasswdPrompt";
            this.txtPasswdPrompt.Size = new System.Drawing.Size(68, 22);
            this.txtPasswdPrompt.TabIndex = 5;
            this.txtPasswdPrompt.Text = "Password:";
            // 
            // txtLoginPrompt
            // 
            this.txtLoginPrompt.Location = new System.Drawing.Point(115, 11);
            this.txtLoginPrompt.Name = "txtLoginPrompt";
            this.txtLoginPrompt.Size = new System.Drawing.Size(68, 22);
            this.txtLoginPrompt.TabIndex = 4;
            this.txtLoginPrompt.Text = "login:";
            // 
            // label11
            // 
            this.label11.AutoSize = true;
            this.label11.Location = new System.Drawing.Point(3, 39);
            this.label11.Name = "label11";
            this.label11.Size = new System.Drawing.Size(106, 14);
            this.label11.TabIndex = 0;
            this.label11.Text = "Password Prompt:";
            // 
            // label10
            // 
            this.label10.AutoSize = true;
            this.label10.Location = new System.Drawing.Point(25, 14);
            this.label10.Name = "label10";
            this.label10.Size = new System.Drawing.Size(84, 14);
            this.label10.TabIndex = 0;
            this.label10.Text = "Login Prompt:";
            // 
            // label13
            // 
            this.label13.AutoSize = true;
            this.label13.Location = new System.Drawing.Point(383, 44);
            this.label13.Name = "label13";
            this.label13.Size = new System.Drawing.Size(43, 14);
            this.label13.TabIndex = 0;
            this.label13.Text = "millisec";
            // 
            // label5
            // 
            this.label5.AutoSize = true;
            this.label5.Location = new System.Drawing.Point(383, 14);
            this.label5.Name = "label5";
            this.label5.Size = new System.Drawing.Size(43, 14);
            this.label5.TabIndex = 0;
            this.label5.Text = "millisec";
            // 
            // label8
            // 
            this.label8.AutoSize = true;
            this.label8.Location = new System.Drawing.Point(216, 14);
            this.label8.Name = "label8";
            this.label8.Size = new System.Drawing.Size(103, 14);
            this.label8.TabIndex = 0;
            this.label8.Text = "Session TimeOut:";
            // 
            // label9
            // 
            this.label9.AutoSize = true;
            this.label9.Location = new System.Drawing.Point(14, 98);
            this.label9.Name = "label9";
            this.label9.Size = new System.Drawing.Size(95, 14);
            this.label9.TabIndex = 0;
            this.label9.Text = "cmd terminator:";
            // 
            // label7
            // 
            this.label7.AutoSize = true;
            this.label7.Location = new System.Drawing.Point(204, 44);
            this.label7.Name = "label7";
            this.label7.Size = new System.Drawing.Size(115, 14);
            this.label7.TabIndex = 0;
            this.label7.Text = "Command Timeout:";
            // 
            // statusStrip1
            // 
            this.statusStrip1.Items.AddRange(new System.Windows.Forms.ToolStripItem[] {
            this.Status_lavel});
            this.statusStrip1.Location = new System.Drawing.Point(0, 431);
            this.statusStrip1.Name = "statusStrip1";
            this.statusStrip1.Size = new System.Drawing.Size(630, 22);
            this.statusStrip1.TabIndex = 6;
            this.statusStrip1.Text = "statusStrip1";
            // 
            // Status_lavel
            // 
            this.Status_lavel.Name = "Status_lavel";
            this.Status_lavel.Size = new System.Drawing.Size(17, 17);
            this.Status_lavel.Text = "...";
            // 
            // fsTelnetBindingSource
            // 
            this.fsTelnetBindingSource.DataSource = typeof(TelnetApp.FsTelnet);
            // 
            // FsTelnet
            // 
            this.AutoScaleDimensions = new System.Drawing.SizeF(7F, 14F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.ClientSize = new System.Drawing.Size(630, 453);
            this.Controls.Add(this.statusStrip1);
            this.Controls.Add(this.tabControl1);
            this.Controls.Add(this.groupBox2);
            this.Font = new System.Drawing.Font("Tahoma", 9F, System.Drawing.FontStyle.Regular, System.Drawing.GraphicsUnit.Point, ((byte)(0)));
            this.Name = "FsTelnet";
            this.Text = "Foreshow Telnet Test";
            this.KeyDown += new System.Windows.Forms.KeyEventHandler(this.FsTelnet_KeyDown);
            this.groupBox2.ResumeLayout(false);
            this.tabPage2.ResumeLayout(false);
            this.tabPage2.PerformLayout();
            this.tabControl1.ResumeLayout(false);
            this.tabPage1.ResumeLayout(false);
            this.tabPage1.PerformLayout();
            this.statusStrip1.ResumeLayout(false);
            this.statusStrip1.PerformLayout();
            ((System.ComponentModel.ISupportInitialize)(this.fsTelnetBindingSource)).EndInit();
            this.ResumeLayout(false);
            this.PerformLayout();

        }

        #endregion

        private System.Windows.Forms.Label label1;
        private System.Windows.Forms.Label label4;
        private System.Windows.Forms.Label label3;
        private System.Windows.Forms.Label label2;
        private System.Windows.Forms.GroupBox groupBox2;
        private System.Windows.Forms.TextBox txtShellPrompt;
        private System.Windows.Forms.TextBox txtHostname;
        private System.Windows.Forms.Label label6;
        private System.Windows.Forms.RichTextBox outputShow;
        private System.Windows.Forms.TextBox txtUsername;
        private System.Windows.Forms.TabPage tabPage2;
        private System.Windows.Forms.TabControl tabControl1;
        private System.Windows.Forms.TabPage tabPage1;
        private System.Windows.Forms.Label label12;
        private System.Windows.Forms.Label label11;
        private System.Windows.Forms.Label label10;
        private System.Windows.Forms.Label label8;
        private System.Windows.Forms.Label label9;
        private System.Windows.Forms.Label label7;
        private System.Windows.Forms.TextBox txtPort;
        private System.Windows.Forms.TextBox txtPassword;
        private System.Windows.Forms.TextBox txtLoginPrompt;
        private System.Windows.Forms.TextBox txtPasswdPrompt;
        private System.Windows.Forms.TextBox txtSessionOut;
        private System.Windows.Forms.Label label5;
        private System.Windows.Forms.TextBox txtcmd;
        private System.Windows.Forms.TextBox txtcmdTerminator;
        private System.Windows.Forms.TextBox txtcmdout;
        private System.Windows.Forms.Label label13;
        private System.Windows.Forms.Button Run;
        private System.Windows.Forms.StatusStrip statusStrip1;
        private System.Windows.Forms.ToolStripStatusLabel Status_lavel;
        private System.Windows.Forms.BindingSource fsTelnetBindingSource;
    }
}

