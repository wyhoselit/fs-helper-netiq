namespace InstallFSKPI
{
    partial class createFSKPIDB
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
            System.ComponentModel.ComponentResourceManager resources = new System.ComponentModel.ComponentResourceManager(typeof(createFSKPIDB));
            this.fskpiprogress = new System.Windows.Forms.ProgressBar();
            this.createdb = new System.Windows.Forms.Button();
            this.groupBox1 = new System.Windows.Forms.GroupBox();
            this.dbport = new System.Windows.Forms.TextBox();
            this.label8 = new System.Windows.Forms.Label();
            this.label7 = new System.Windows.Forms.Label();
            this.label1 = new System.Windows.Forms.Label();
            this.fskpidb = new System.Windows.Forms.TextBox();
            this.netiqdb = new System.Windows.Forms.TextBox();
            this.dbserver = new System.Windows.Forms.TextBox();
            this.groupBox2 = new System.Windows.Forms.GroupBox();
            this.selectFolder = new System.Windows.Forms.Button();
            this.dbfolder = new System.Windows.Forms.TextBox();
            this.label5 = new System.Windows.Forms.Label();
            this.dbpassword = new System.Windows.Forms.TextBox();
            this.dbuser = new System.Windows.Forms.TextBox();
            this.label6 = new System.Windows.Forms.Label();
            this.label4 = new System.Windows.Forms.Label();
            this.label3 = new System.Windows.Forms.Label();
            this.runningState = new System.Windows.Forms.RichTextBox();
            this.waitmsg = new System.Windows.Forms.Label();
            this.authsspi = new System.Windows.Forms.CheckBox();
            this.groupBox1.SuspendLayout();
            this.groupBox2.SuspendLayout();
            this.SuspendLayout();
            // 
            // fskpiprogress
            // 
            this.fskpiprogress.Location = new System.Drawing.Point(-2, 344);
            this.fskpiprogress.Name = "fskpiprogress";
            this.fskpiprogress.Size = new System.Drawing.Size(297, 23);
            this.fskpiprogress.TabIndex = 0;
            // 
            // createdb
            // 
            this.createdb.Location = new System.Drawing.Point(205, 245);
            this.createdb.Name = "createdb";
            this.createdb.Size = new System.Drawing.Size(75, 23);
            this.createdb.TabIndex = 1;
            this.createdb.Text = "Create";
            this.createdb.UseVisualStyleBackColor = true;
            this.createdb.Click += new System.EventHandler(this.createdb_Click);
            // 
            // groupBox1
            // 
            this.groupBox1.Controls.Add(this.dbport);
            this.groupBox1.Controls.Add(this.label8);
            this.groupBox1.Controls.Add(this.label7);
            this.groupBox1.Controls.Add(this.label1);
            this.groupBox1.Controls.Add(this.fskpidb);
            this.groupBox1.Controls.Add(this.netiqdb);
            this.groupBox1.Controls.Add(this.dbserver);
            this.groupBox1.Location = new System.Drawing.Point(12, 8);
            this.groupBox1.Name = "groupBox1";
            this.groupBox1.Size = new System.Drawing.Size(268, 109);
            this.groupBox1.TabIndex = 4;
            this.groupBox1.TabStop = false;
            this.groupBox1.Text = "Server Info";
            // 
            // dbport
            // 
            this.dbport.BackColor = System.Drawing.Color.DarkGray;
            this.dbport.Location = new System.Drawing.Point(216, 27);
            this.dbport.Name = "dbport";
            this.dbport.ReadOnly = true;
            this.dbport.Size = new System.Drawing.Size(46, 21);
            this.dbport.TabIndex = 7;
            // 
            // label8
            // 
            this.label8.AutoSize = true;
            this.label8.Location = new System.Drawing.Point(12, 85);
            this.label8.Name = "label8";
            this.label8.Size = new System.Drawing.Size(51, 13);
            this.label8.TabIndex = 6;
            this.label8.Text = "FSKPI DB";
            // 
            // label7
            // 
            this.label7.AutoSize = true;
            this.label7.Location = new System.Drawing.Point(12, 57);
            this.label7.Name = "label7";
            this.label7.Size = new System.Drawing.Size(52, 13);
            this.label7.TabIndex = 6;
            this.label7.Text = "NetIQ DB";
            // 
            // label1
            // 
            this.label1.AutoSize = true;
            this.label1.Location = new System.Drawing.Point(25, 30);
            this.label1.Name = "label1";
            this.label1.Size = new System.Drawing.Size(39, 13);
            this.label1.TabIndex = 5;
            this.label1.Text = "Server";
            // 
            // fskpidb
            // 
            this.fskpidb.BackColor = System.Drawing.Color.DarkGray;
            this.fskpidb.Location = new System.Drawing.Point(71, 82);
            this.fskpidb.Name = "fskpidb";
            this.fskpidb.ReadOnly = true;
            this.fskpidb.Size = new System.Drawing.Size(139, 21);
            this.fskpidb.TabIndex = 4;
            // 
            // netiqdb
            // 
            this.netiqdb.BackColor = System.Drawing.Color.DarkGray;
            this.netiqdb.Location = new System.Drawing.Point(71, 54);
            this.netiqdb.Name = "netiqdb";
            this.netiqdb.ReadOnly = true;
            this.netiqdb.Size = new System.Drawing.Size(139, 21);
            this.netiqdb.TabIndex = 4;
            // 
            // dbserver
            // 
            this.dbserver.BackColor = System.Drawing.Color.DarkGray;
            this.dbserver.Location = new System.Drawing.Point(71, 27);
            this.dbserver.Name = "dbserver";
            this.dbserver.ReadOnly = true;
            this.dbserver.Size = new System.Drawing.Size(139, 21);
            this.dbserver.TabIndex = 4;
            // 
            // groupBox2
            // 
            this.groupBox2.Controls.Add(this.authsspi);
            this.groupBox2.Controls.Add(this.selectFolder);
            this.groupBox2.Controls.Add(this.dbfolder);
            this.groupBox2.Controls.Add(this.label5);
            this.groupBox2.Controls.Add(this.dbpassword);
            this.groupBox2.Controls.Add(this.dbuser);
            this.groupBox2.Controls.Add(this.label6);
            this.groupBox2.Controls.Add(this.label4);
            this.groupBox2.Controls.Add(this.label3);
            this.groupBox2.Location = new System.Drawing.Point(12, 112);
            this.groupBox2.Name = "groupBox2";
            this.groupBox2.Size = new System.Drawing.Size(268, 127);
            this.groupBox2.TabIndex = 5;
            this.groupBox2.TabStop = false;
            // 
            // selectFolder
            // 
            this.selectFolder.Location = new System.Drawing.Point(205, 100);
            this.selectFolder.Name = "selectFolder";
            this.selectFolder.Size = new System.Drawing.Size(30, 23);
            this.selectFolder.TabIndex = 5;
            this.selectFolder.Text = "...";
            this.selectFolder.UseVisualStyleBackColor = true;
            this.selectFolder.Click += new System.EventHandler(this.selectFolder_Click);
            // 
            // dbfolder
            // 
            this.dbfolder.Location = new System.Drawing.Point(70, 100);
            this.dbfolder.Name = "dbfolder";
            this.dbfolder.Size = new System.Drawing.Size(129, 21);
            this.dbfolder.TabIndex = 4;
            // 
            // label5
            // 
            this.label5.AutoSize = true;
            this.label5.ForeColor = System.Drawing.Color.SteelBlue;
            this.label5.Location = new System.Drawing.Point(7, 81);
            this.label5.Name = "label5";
            this.label5.Size = new System.Drawing.Size(214, 13);
            this.label5.TabIndex = 3;
            this.label5.Text = "Note: Need Create DB access for this user.";
            // 
            // dbpassword
            // 
            this.dbpassword.Location = new System.Drawing.Point(70, 39);
            this.dbpassword.Name = "dbpassword";
            this.dbpassword.PasswordChar = '*';
            this.dbpassword.Size = new System.Drawing.Size(100, 21);
            this.dbpassword.TabIndex = 2;
            this.dbpassword.TextAlignChanged += new System.EventHandler(this.dbpassword_TextAlignChanged);
            // 
            // dbuser
            // 
            this.dbuser.Location = new System.Drawing.Point(70, 14);
            this.dbuser.Name = "dbuser";
            this.dbuser.Size = new System.Drawing.Size(101, 21);
            this.dbuser.TabIndex = 1;
            this.dbuser.TextChanged += new System.EventHandler(this.dbuser_TextChanged);
            // 
            // label6
            // 
            this.label6.AutoSize = true;
            this.label6.Location = new System.Drawing.Point(11, 103);
            this.label6.Name = "label6";
            this.label6.Size = new System.Drawing.Size(53, 13);
            this.label6.TabIndex = 0;
            this.label6.Text = "DB Folder";
            // 
            // label4
            // 
            this.label4.AutoSize = true;
            this.label4.Location = new System.Drawing.Point(11, 42);
            this.label4.Name = "label4";
            this.label4.Size = new System.Drawing.Size(53, 13);
            this.label4.TabIndex = 0;
            this.label4.Text = "Password";
            // 
            // label3
            // 
            this.label3.AutoSize = true;
            this.label3.Location = new System.Drawing.Point(9, 17);
            this.label3.Name = "label3";
            this.label3.Size = new System.Drawing.Size(55, 13);
            this.label3.TabIndex = 0;
            this.label3.Text = "Username";
            // 
            // runningState
            // 
            this.runningState.BackColor = System.Drawing.SystemColors.ControlDark;
            this.runningState.Location = new System.Drawing.Point(12, 271);
            this.runningState.Name = "runningState";
            this.runningState.ReadOnly = true;
            this.runningState.Size = new System.Drawing.Size(268, 67);
            this.runningState.TabIndex = 6;
            this.runningState.Text = "";
            // 
            // waitmsg
            // 
            this.waitmsg.AutoSize = true;
            this.waitmsg.Location = new System.Drawing.Point(13, 248);
            this.waitmsg.Name = "waitmsg";
            this.waitmsg.Size = new System.Drawing.Size(0, 13);
            this.waitmsg.TabIndex = 7;
            // 
            // authsspi
            // 
            this.authsspi.AutoSize = true;
            this.authsspi.Location = new System.Drawing.Point(69, 64);
            this.authsspi.Name = "authsspi";
            this.authsspi.Size = new System.Drawing.Size(158, 17);
            this.authsspi.TabIndex = 6;
            this.authsspi.Text = "Use Window Authentication";
            this.authsspi.UseVisualStyleBackColor = true;
            this.authsspi.CheckedChanged += new System.EventHandler(this.authsspi_CheckedChanged);
            // 
            // createFSKPIDB
            // 
            this.AutoScaleDimensions = new System.Drawing.SizeF(6F, 13F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.ClientSize = new System.Drawing.Size(292, 364);
            this.Controls.Add(this.waitmsg);
            this.Controls.Add(this.runningState);
            this.Controls.Add(this.groupBox2);
            this.Controls.Add(this.groupBox1);
            this.Controls.Add(this.createdb);
            this.Controls.Add(this.fskpiprogress);
            this.Icon = ((System.Drawing.Icon)(resources.GetObject("$this.Icon")));
            this.Name = "createFSKPIDB";
            this.Text = "createFSKPIDB";
            this.Load += new System.EventHandler(this.createFSKPIDB_Load);
            this.groupBox1.ResumeLayout(false);
            this.groupBox1.PerformLayout();
            this.groupBox2.ResumeLayout(false);
            this.groupBox2.PerformLayout();
            this.ResumeLayout(false);
            this.PerformLayout();

        }

        #endregion

        private System.Windows.Forms.ProgressBar fskpiprogress;
        private System.Windows.Forms.Button createdb;
        private System.Windows.Forms.GroupBox groupBox1;
        private System.Windows.Forms.TextBox dbport;
        private System.Windows.Forms.Label label1;
        private System.Windows.Forms.TextBox dbserver;
        private System.Windows.Forms.GroupBox groupBox2;
        private System.Windows.Forms.TextBox dbpassword;
        private System.Windows.Forms.TextBox dbuser;
        private System.Windows.Forms.Label label4;
        private System.Windows.Forms.Label label3;
        private System.Windows.Forms.TextBox dbfolder;
        private System.Windows.Forms.Label label5;
        private System.Windows.Forms.Label label6;
        private System.Windows.Forms.Button selectFolder;
        private System.Windows.Forms.RichTextBox runningState;
        private System.Windows.Forms.Label label8;
        private System.Windows.Forms.Label label7;
        private System.Windows.Forms.TextBox fskpidb;
        private System.Windows.Forms.TextBox netiqdb;
        private System.Windows.Forms.Label waitmsg;
        private System.Windows.Forms.CheckBox authsspi;
    }
}