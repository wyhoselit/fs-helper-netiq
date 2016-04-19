namespace InstallFSKPI
{
    partial class VirtualWeb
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
            System.ComponentModel.ComponentResourceManager resources = new System.ComponentModel.ComponentResourceManager(typeof(VirtualWeb));
            this.groupBox1 = new System.Windows.Forms.GroupBox();
            this.cbInstallsrc = new System.Windows.Forms.CheckBox();
            this.linksite = new System.Windows.Forms.LinkLabel();
            this.button1 = new System.Windows.Forms.Button();
            this.label2 = new System.Windows.Forms.Label();
            this.label1 = new System.Windows.Forms.Label();
            this.txtName = new System.Windows.Forms.TextBox();
            this.txtPath = new System.Windows.Forms.TextBox();
            this.groupBox2 = new System.Windows.Forms.GroupBox();
            this.btnClose = new System.Windows.Forms.Button();
            this.btnInstall = new System.Windows.Forms.Button();
            this.DBSetting = new System.Windows.Forms.GroupBox();
            this.FskpiProblem = new System.Windows.Forms.Label();
            this.dbpwdproblem = new System.Windows.Forms.Label();
            this.dbuserproblem = new System.Windows.Forms.Label();
            this.qdbProblem = new System.Windows.Forms.Label();
            this.dberrormsg = new System.Windows.Forms.Label();
            this.fskpidb = new System.Windows.Forms.ComboBox();
            this.netiqdb = new System.Windows.Forms.ComboBox();
            this.btnCheckdb = new System.Windows.Forms.Button();
            this.dbpassword = new System.Windows.Forms.TextBox();
            this.dbuser = new System.Windows.Forms.TextBox();
            this.dbport = new System.Windows.Forms.TextBox();
            this.label5 = new System.Windows.Forms.Label();
            this.label9 = new System.Windows.Forms.Label();
            this.label8 = new System.Windows.Forms.Label();
            this.label7 = new System.Windows.Forms.Label();
            this.label4 = new System.Windows.Forms.Label();
            this.label3 = new System.Windows.Forms.Label();
            this.dbserver = new System.Windows.Forms.TextBox();
            this.groupBox1.SuspendLayout();
            this.groupBox2.SuspendLayout();
            this.DBSetting.SuspendLayout();
            this.SuspendLayout();
            // 
            // groupBox1
            // 
            this.groupBox1.Controls.Add(this.cbInstallsrc);
            this.groupBox1.Controls.Add(this.linksite);
            this.groupBox1.Controls.Add(this.button1);
            this.groupBox1.Controls.Add(this.label2);
            this.groupBox1.Controls.Add(this.label1);
            this.groupBox1.Controls.Add(this.txtName);
            this.groupBox1.Controls.Add(this.txtPath);
            this.groupBox1.Location = new System.Drawing.Point(12, 207);
            this.groupBox1.Name = "groupBox1";
            this.groupBox1.Size = new System.Drawing.Size(388, 138);
            this.groupBox1.TabIndex = 0;
            this.groupBox1.TabStop = false;
            this.groupBox1.Text = "Web Server";
            // 
            // cbInstallsrc
            // 
            this.cbInstallsrc.AutoSize = true;
            this.cbInstallsrc.Checked = true;
            this.cbInstallsrc.CheckState = System.Windows.Forms.CheckState.Checked;
            this.cbInstallsrc.Location = new System.Drawing.Point(110, 88);
            this.cbInstallsrc.Name = "cbInstallsrc";
            this.cbInstallsrc.Size = new System.Drawing.Size(112, 17);
            this.cbInstallsrc.TabIndex = 5;
            this.cbInstallsrc.Text = "Install source files";
            this.cbInstallsrc.UseVisualStyleBackColor = true;
            // 
            // linksite
            // 
            this.linksite.AutoSize = true;
            this.linksite.Location = new System.Drawing.Point(107, 111);
            this.linksite.Name = "linksite";
            this.linksite.Size = new System.Drawing.Size(98, 13);
            this.linksite.TabIndex = 4;
            this.linksite.TabStop = true;
            this.linksite.Text = "http://localhost/kpi";
            this.linksite.LinkClicked += new System.Windows.Forms.LinkLabelLinkClickedEventHandler(this.linksite_LinkClicked);
            // 
            // button1
            // 
            this.button1.Location = new System.Drawing.Point(343, 26);
            this.button1.Name = "button1";
            this.button1.Size = new System.Drawing.Size(29, 23);
            this.button1.TabIndex = 3;
            this.button1.Text = "...";
            this.button1.UseVisualStyleBackColor = true;
            this.button1.Click += new System.EventHandler(this.button1_Click);
            // 
            // label2
            // 
            this.label2.AutoSize = true;
            this.label2.Location = new System.Drawing.Point(17, 60);
            this.label2.Name = "label2";
            this.label2.Size = new System.Drawing.Size(81, 13);
            this.label2.TabIndex = 2;
            this.label2.Text = "FSKPI Website:";
            // 
            // label1
            // 
            this.label1.AutoSize = true;
            this.label1.Location = new System.Drawing.Point(26, 31);
            this.label1.Name = "label1";
            this.label1.Size = new System.Drawing.Size(72, 13);
            this.label1.TabIndex = 2;
            this.label1.Text = "FSKPI Folder:";
            // 
            // txtName
            // 
            this.txtName.Location = new System.Drawing.Point(110, 57);
            this.txtName.Name = "txtName";
            this.txtName.Size = new System.Drawing.Size(227, 21);
            this.txtName.TabIndex = 1;
            this.txtName.Text = "kpi";
            this.txtName.TextChanged += new System.EventHandler(this.txtName_TextChanged);
            // 
            // txtPath
            // 
            this.txtPath.Location = new System.Drawing.Point(110, 26);
            this.txtPath.Name = "txtPath";
            this.txtPath.Size = new System.Drawing.Size(227, 21);
            this.txtPath.TabIndex = 0;
            this.txtPath.Text = "C:\\Inetpub\\wwwroot";
            this.txtPath.TextChanged += new System.EventHandler(this.txtPath_TextChanged);
            // 
            // groupBox2
            // 
            this.groupBox2.Controls.Add(this.btnClose);
            this.groupBox2.Controls.Add(this.btnInstall);
            this.groupBox2.Location = new System.Drawing.Point(12, 336);
            this.groupBox2.Name = "groupBox2";
            this.groupBox2.Size = new System.Drawing.Size(388, 44);
            this.groupBox2.TabIndex = 1;
            this.groupBox2.TabStop = false;
            // 
            // btnClose
            // 
            this.btnClose.Location = new System.Drawing.Point(297, 15);
            this.btnClose.Name = "btnClose";
            this.btnClose.Size = new System.Drawing.Size(75, 23);
            this.btnClose.TabIndex = 1;
            this.btnClose.Text = "Cl&ose";
            this.btnClose.UseVisualStyleBackColor = true;
            this.btnClose.Click += new System.EventHandler(this.btnClose_Click);
            // 
            // btnInstall
            // 
            this.btnInstall.Location = new System.Drawing.Point(215, 15);
            this.btnInstall.Name = "btnInstall";
            this.btnInstall.Size = new System.Drawing.Size(75, 23);
            this.btnInstall.TabIndex = 0;
            this.btnInstall.Text = "&Install";
            this.btnInstall.UseVisualStyleBackColor = true;
            this.btnInstall.Click += new System.EventHandler(this.btnCreate_Click);
            // 
            // DBSetting
            // 
            this.DBSetting.Controls.Add(this.FskpiProblem);
            this.DBSetting.Controls.Add(this.dbpwdproblem);
            this.DBSetting.Controls.Add(this.dbuserproblem);
            this.DBSetting.Controls.Add(this.qdbProblem);
            this.DBSetting.Controls.Add(this.dberrormsg);
            this.DBSetting.Controls.Add(this.fskpidb);
            this.DBSetting.Controls.Add(this.netiqdb);
            this.DBSetting.Controls.Add(this.btnCheckdb);
            this.DBSetting.Controls.Add(this.dbpassword);
            this.DBSetting.Controls.Add(this.dbuser);
            this.DBSetting.Controls.Add(this.dbport);
            this.DBSetting.Controls.Add(this.label5);
            this.DBSetting.Controls.Add(this.label9);
            this.DBSetting.Controls.Add(this.label8);
            this.DBSetting.Controls.Add(this.label7);
            this.DBSetting.Controls.Add(this.label4);
            this.DBSetting.Controls.Add(this.label3);
            this.DBSetting.Controls.Add(this.dbserver);
            this.DBSetting.Location = new System.Drawing.Point(12, 12);
            this.DBSetting.Name = "DBSetting";
            this.DBSetting.Size = new System.Drawing.Size(388, 189);
            this.DBSetting.TabIndex = 2;
            this.DBSetting.TabStop = false;
            this.DBSetting.Text = "DB Setting";
            // 
            // FskpiProblem
            // 
            this.FskpiProblem.AutoSize = true;
            this.FskpiProblem.ForeColor = System.Drawing.Color.Red;
            this.FskpiProblem.Location = new System.Drawing.Point(259, 134);
            this.FskpiProblem.Name = "FskpiProblem";
            this.FskpiProblem.Size = new System.Drawing.Size(45, 13);
            this.FskpiProblem.TabIndex = 12;
            this.FskpiProblem.Text = "Problem";
            // 
            // dbpwdproblem
            // 
            this.dbpwdproblem.AutoSize = true;
            this.dbpwdproblem.ForeColor = System.Drawing.Color.Red;
            this.dbpwdproblem.Location = new System.Drawing.Point(259, 79);
            this.dbpwdproblem.Name = "dbpwdproblem";
            this.dbpwdproblem.Size = new System.Drawing.Size(45, 13);
            this.dbpwdproblem.TabIndex = 12;
            this.dbpwdproblem.Text = "Problem";
            // 
            // dbuserproblem
            // 
            this.dbuserproblem.AutoSize = true;
            this.dbuserproblem.ForeColor = System.Drawing.Color.Red;
            this.dbuserproblem.Location = new System.Drawing.Point(259, 53);
            this.dbuserproblem.Name = "dbuserproblem";
            this.dbuserproblem.Size = new System.Drawing.Size(45, 13);
            this.dbuserproblem.TabIndex = 12;
            this.dbuserproblem.Text = "Problem";
            // 
            // qdbProblem
            // 
            this.qdbProblem.AutoSize = true;
            this.qdbProblem.ForeColor = System.Drawing.Color.Red;
            this.qdbProblem.Location = new System.Drawing.Point(259, 106);
            this.qdbProblem.Name = "qdbProblem";
            this.qdbProblem.Size = new System.Drawing.Size(45, 13);
            this.qdbProblem.TabIndex = 12;
            this.qdbProblem.Text = "Problem";
            // 
            // dberrormsg
            // 
            this.dberrormsg.AutoSize = true;
            this.dberrormsg.ForeColor = System.Drawing.Color.Red;
            this.dberrormsg.Location = new System.Drawing.Point(18, 155);
            this.dberrormsg.Name = "dberrormsg";
            this.dberrormsg.Size = new System.Drawing.Size(0, 13);
            this.dberrormsg.TabIndex = 11;
            // 
            // fskpidb
            // 
            this.fskpidb.FormattingEnabled = true;
            this.fskpidb.Location = new System.Drawing.Point(110, 131);
            this.fskpidb.Name = "fskpidb";
            this.fskpidb.Size = new System.Drawing.Size(143, 21);
            this.fskpidb.TabIndex = 10;
            this.fskpidb.Leave += new System.EventHandler(this.fskpidb_Leave);
            // 
            // netiqdb
            // 
            this.netiqdb.FormattingEnabled = true;
            this.netiqdb.Location = new System.Drawing.Point(110, 103);
            this.netiqdb.Name = "netiqdb";
            this.netiqdb.Size = new System.Drawing.Size(143, 21);
            this.netiqdb.Sorted = true;
            this.netiqdb.TabIndex = 9;
            this.netiqdb.TabStop = false;
            this.netiqdb.Leave += new System.EventHandler(this.netiqdb_Leave);
            // 
            // btnCheckdb
            // 
            this.btnCheckdb.Location = new System.Drawing.Point(297, 150);
            this.btnCheckdb.Name = "btnCheckdb";
            this.btnCheckdb.Size = new System.Drawing.Size(75, 23);
            this.btnCheckdb.TabIndex = 8;
            this.btnCheckdb.Text = "Check";
            this.btnCheckdb.UseVisualStyleBackColor = true;
            this.btnCheckdb.Click += new System.EventHandler(this.btnCheckdb_Click);
            // 
            // dbpassword
            // 
            this.dbpassword.Location = new System.Drawing.Point(110, 76);
            this.dbpassword.Name = "dbpassword";
            this.dbpassword.PasswordChar = '*';
            this.dbpassword.Size = new System.Drawing.Size(143, 21);
            this.dbpassword.TabIndex = 4;
            this.dbpassword.Text = "sa";
            this.dbpassword.TextChanged += new System.EventHandler(this.dbpassword_TextChanged);
            this.dbpassword.Leave += new System.EventHandler(this.dbpassword_Leave);
            // 
            // dbuser
            // 
            this.dbuser.Location = new System.Drawing.Point(110, 50);
            this.dbuser.Name = "dbuser";
            this.dbuser.Size = new System.Drawing.Size(143, 21);
            this.dbuser.TabIndex = 3;
            this.dbuser.Text = "sa";
            this.dbuser.TextChanged += new System.EventHandler(this.dbuser_TextChanged);
            this.dbuser.Leave += new System.EventHandler(this.dbuser_Leave);
            // 
            // dbport
            // 
            this.dbport.Location = new System.Drawing.Point(297, 21);
            this.dbport.Name = "dbport";
            this.dbport.Size = new System.Drawing.Size(75, 21);
            this.dbport.TabIndex = 2;
            this.dbport.Text = "1433";
            this.dbport.TextChanged += new System.EventHandler(this.dbport_TextChanged);
            this.dbport.Leave += new System.EventHandler(this.dbport_Leave);
            // 
            // label5
            // 
            this.label5.AutoSize = true;
            this.label5.Location = new System.Drawing.Point(15, 131);
            this.label5.Name = "label5";
            this.label5.Size = new System.Drawing.Size(82, 13);
            this.label5.TabIndex = 1;
            this.label5.Text = "FSKPI DBName:";
            // 
            // label9
            // 
            this.label9.AutoSize = true;
            this.label9.Location = new System.Drawing.Point(15, 106);
            this.label9.Name = "label9";
            this.label9.Size = new System.Drawing.Size(83, 13);
            this.label9.TabIndex = 1;
            this.label9.Text = "NetIQ DBName:";
            // 
            // label8
            // 
            this.label8.AutoSize = true;
            this.label8.Location = new System.Drawing.Point(25, 79);
            this.label8.Name = "label8";
            this.label8.Size = new System.Drawing.Size(73, 13);
            this.label8.TabIndex = 1;
            this.label8.Text = "Db Password:";
            // 
            // label7
            // 
            this.label7.AutoSize = true;
            this.label7.Location = new System.Drawing.Point(50, 53);
            this.label7.Name = "label7";
            this.label7.Size = new System.Drawing.Size(48, 13);
            this.label7.TabIndex = 1;
            this.label7.Text = "Db user:";
            // 
            // label4
            // 
            this.label4.AutoSize = true;
            this.label4.Location = new System.Drawing.Point(259, 25);
            this.label4.Name = "label4";
            this.label4.Size = new System.Drawing.Size(31, 13);
            this.label4.TabIndex = 1;
            this.label4.Text = "Port:";
            // 
            // label3
            // 
            this.label3.AutoSize = true;
            this.label3.Location = new System.Drawing.Point(7, 25);
            this.label3.Name = "label3";
            this.label3.Size = new System.Drawing.Size(91, 13);
            this.label3.TabIndex = 1;
            this.label3.Text = "NetIQ DB Server:";
            // 
            // dbserver
            // 
            this.dbserver.Location = new System.Drawing.Point(110, 22);
            this.dbserver.Name = "dbserver";
            this.dbserver.Size = new System.Drawing.Size(143, 21);
            this.dbserver.TabIndex = 0;
            this.dbserver.Text = "localhost";
            this.dbserver.TextChanged += new System.EventHandler(this.dbserver_TextChanged);
            this.dbserver.Leave += new System.EventHandler(this.dbserver_Leave);
            // 
            // VirtualWeb
            // 
            this.AutoScaleDimensions = new System.Drawing.SizeF(6F, 13F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.ClientSize = new System.Drawing.Size(412, 389);
            this.Controls.Add(this.DBSetting);
            this.Controls.Add(this.groupBox2);
            this.Controls.Add(this.groupBox1);
            this.Icon = ((System.Drawing.Icon)(resources.GetObject("$this.Icon")));
            this.Name = "VirtualWeb";
            this.Text = "FSKpi Installation";
            this.Load += new System.EventHandler(this.VirtualWeb_Load);
            this.groupBox1.ResumeLayout(false);
            this.groupBox1.PerformLayout();
            this.groupBox2.ResumeLayout(false);
            this.DBSetting.ResumeLayout(false);
            this.DBSetting.PerformLayout();
            this.ResumeLayout(false);

        }

        #endregion

        private System.Windows.Forms.GroupBox groupBox1;
        private System.Windows.Forms.Button button1;
        private System.Windows.Forms.Label label2;
        private System.Windows.Forms.Label label1;
        private System.Windows.Forms.TextBox txtName;
        private System.Windows.Forms.TextBox txtPath;
        private System.Windows.Forms.GroupBox groupBox2;
        private System.Windows.Forms.LinkLabel linksite;
        private System.Windows.Forms.Button btnClose;
        private System.Windows.Forms.Button btnInstall;
        private System.Windows.Forms.CheckBox cbInstallsrc;
        private System.Windows.Forms.GroupBox DBSetting;
        private System.Windows.Forms.TextBox dbserver;
        private System.Windows.Forms.Label label9;
        private System.Windows.Forms.Label label8;
        private System.Windows.Forms.Label label7;
        private System.Windows.Forms.Label label4;
        private System.Windows.Forms.Label label3;
        private System.Windows.Forms.TextBox dbpassword;
        private System.Windows.Forms.TextBox dbuser;
        private System.Windows.Forms.TextBox dbport;
        private System.Windows.Forms.Label label5;
        private System.Windows.Forms.Button btnCheckdb;
        private System.Windows.Forms.ComboBox netiqdb;
        private System.Windows.Forms.ComboBox fskpidb;
        private System.Windows.Forms.Label dberrormsg;
        private System.Windows.Forms.Label FskpiProblem;
        private System.Windows.Forms.Label qdbProblem;
        private System.Windows.Forms.Label dbpwdproblem;
        private System.Windows.Forms.Label dbuserproblem;
    }
}

