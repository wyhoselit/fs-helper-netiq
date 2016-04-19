namespace Foreshow.Reports.QDB.Install
{
    partial class Form1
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
            this.Exit = new System.Windows.Forms.Button();
            this.groupBox1 = new System.Windows.Forms.GroupBox();
            this.RSautentication = new System.Windows.Forms.ComboBox();
            this.RSUser = new System.Windows.Forms.TextBox();
            this.RSServer = new System.Windows.Forms.TextBox();
            this.RSPasswordLabel = new System.Windows.Forms.Label();
            this.RSPassword = new System.Windows.Forms.MaskedTextBox();
            this.RSUserLabel = new System.Windows.Forms.Label();
            this.label17 = new System.Windows.Forms.Label();
            this.label19 = new System.Windows.Forms.Label();
            this.InstallReport = new System.Windows.Forms.Button();
            this.UninstallReport = new System.Windows.Forms.Button();
            this.statusStrip1 = new System.Windows.Forms.StatusStrip();
            this.statusmsg = new System.Windows.Forms.ToolStripStatusLabel();
            this.groupBox4 = new System.Windows.Forms.GroupBox();
            this.txtLog = new System.Windows.Forms.RichTextBox();
            this.DBSetting = new System.Windows.Forms.GroupBox();
            this.label5 = new System.Windows.Forms.Label();
            this.autentication = new System.Windows.Forms.ComboBox();
            this.QDB = new System.Windows.Forms.TextBox();
            this.DBUser = new System.Windows.Forms.TextBox();
            this.DBServerPort = new System.Windows.Forms.TextBox();
            this.DBServer = new System.Windows.Forms.TextBox();
            this.DBPasswordLabel = new System.Windows.Forms.Label();
            this.DBPassword = new System.Windows.Forms.MaskedTextBox();
            this.label3 = new System.Windows.Forms.Label();
            this.DBUserlabel = new System.Windows.Forms.Label();
            this.label4 = new System.Windows.Forms.Label();
            this.label2 = new System.Windows.Forms.Label();
            this.label1 = new System.Windows.Forms.Label();
            this.groupBox1.SuspendLayout();
            this.statusStrip1.SuspendLayout();
            this.groupBox4.SuspendLayout();
            this.DBSetting.SuspendLayout();
            this.SuspendLayout();
            // 
            // Exit
            // 
            this.Exit.Location = new System.Drawing.Point(12, 485);
            this.Exit.Name = "Exit";
            this.Exit.Size = new System.Drawing.Size(292, 23);
            this.Exit.TabIndex = 5;
            this.Exit.Text = "結束";
            this.Exit.UseVisualStyleBackColor = true;
            this.Exit.Click += new System.EventHandler(this.Exit_Click);
            // 
            // groupBox1
            // 
            this.groupBox1.Controls.Add(this.RSautentication);
            this.groupBox1.Controls.Add(this.RSUser);
            this.groupBox1.Controls.Add(this.RSServer);
            this.groupBox1.Controls.Add(this.RSPasswordLabel);
            this.groupBox1.Controls.Add(this.RSPassword);
            this.groupBox1.Controls.Add(this.RSUserLabel);
            this.groupBox1.Controls.Add(this.label17);
            this.groupBox1.Controls.Add(this.label19);
            this.groupBox1.Location = new System.Drawing.Point(12, 244);
            this.groupBox1.Name = "groupBox1";
            this.groupBox1.Size = new System.Drawing.Size(292, 132);
            this.groupBox1.TabIndex = 6;
            this.groupBox1.TabStop = false;
            this.groupBox1.Text = "Reporting Service 資訊";
            // 
            // RSautentication
            // 
            this.RSautentication.DropDownStyle = System.Windows.Forms.ComboBoxStyle.DropDownList;
            this.RSautentication.FormattingEnabled = true;
            this.RSautentication.Location = new System.Drawing.Point(96, 47);
            this.RSautentication.Name = "RSautentication";
            this.RSautentication.Size = new System.Drawing.Size(160, 20);
            this.RSautentication.TabIndex = 3;
            // 
            // RSUser
            // 
            this.RSUser.Enabled = false;
            this.RSUser.Location = new System.Drawing.Point(96, 74);
            this.RSUser.Name = "RSUser";
            this.RSUser.Size = new System.Drawing.Size(160, 22);
            this.RSUser.TabIndex = 2;
            this.RSUser.TextChanged += new System.EventHandler(this.RSUser_TextChanged);
            // 
            // RSServer
            // 
            this.RSServer.Location = new System.Drawing.Point(96, 19);
            this.RSServer.Name = "RSServer";
            this.RSServer.Size = new System.Drawing.Size(160, 22);
            this.RSServer.TabIndex = 2;
            this.RSServer.Text = "localhost";
            this.RSServer.TextChanged += new System.EventHandler(this.RSServer_TextChanged);
            // 
            // RSPasswordLabel
            // 
            this.RSPasswordLabel.AutoSize = true;
            this.RSPasswordLabel.Enabled = false;
            this.RSPasswordLabel.Location = new System.Drawing.Point(43, 105);
            this.RSPasswordLabel.Name = "RSPasswordLabel";
            this.RSPasswordLabel.Size = new System.Drawing.Size(41, 12);
            this.RSPasswordLabel.TabIndex = 0;
            this.RSPasswordLabel.Text = "密碼：";
            // 
            // RSPassword
            // 
            this.RSPassword.Enabled = false;
            this.RSPassword.Location = new System.Drawing.Point(96, 102);
            this.RSPassword.Name = "RSPassword";
            this.RSPassword.PasswordChar = '*';
            this.RSPassword.Size = new System.Drawing.Size(160, 22);
            this.RSPassword.TabIndex = 1;
            this.RSPassword.TextChanged += new System.EventHandler(this.RSPassword_TextChanged);
            // 
            // RSUserLabel
            // 
            this.RSUserLabel.AutoSize = true;
            this.RSUserLabel.Enabled = false;
            this.RSUserLabel.Location = new System.Drawing.Point(7, 77);
            this.RSUserLabel.Name = "RSUserLabel";
            this.RSUserLabel.Size = new System.Drawing.Size(77, 12);
            this.RSUserLabel.TabIndex = 0;
            this.RSUserLabel.Text = "使用者名稱：";
            // 
            // label17
            // 
            this.label17.AutoSize = true;
            this.label17.Location = new System.Drawing.Point(40, 50);
            this.label17.Name = "label17";
            this.label17.Size = new System.Drawing.Size(44, 12);
            this.label17.TabIndex = 0;
            this.label17.Text = "驗證 ：";
            // 
            // label19
            // 
            this.label19.AutoSize = true;
            this.label19.Location = new System.Drawing.Point(7, 22);
            this.label19.Name = "label19";
            this.label19.Size = new System.Drawing.Size(77, 12);
            this.label19.TabIndex = 0;
            this.label19.Text = "伺服器名稱：";
            // 
            // InstallReport
            // 
            this.InstallReport.Location = new System.Drawing.Point(16, 456);
            this.InstallReport.Name = "InstallReport";
            this.InstallReport.Size = new System.Drawing.Size(113, 23);
            this.InstallReport.TabIndex = 8;
            this.InstallReport.Text = "安裝";
            this.InstallReport.UseVisualStyleBackColor = true;
            this.InstallReport.Click += new System.EventHandler(this.InstallReport_Click);
            // 
            // UninstallReport
            // 
            this.UninstallReport.Location = new System.Drawing.Point(171, 456);
            this.UninstallReport.Name = "UninstallReport";
            this.UninstallReport.Size = new System.Drawing.Size(113, 23);
            this.UninstallReport.TabIndex = 7;
            this.UninstallReport.Text = "解除安裝";
            this.UninstallReport.UseVisualStyleBackColor = true;
            this.UninstallReport.Click += new System.EventHandler(this.UninstallReport_Click);
            // 
            // statusStrip1
            // 
            this.statusStrip1.Items.AddRange(new System.Windows.Forms.ToolStripItem[] {
            this.statusmsg});
            this.statusStrip1.Location = new System.Drawing.Point(0, 517);
            this.statusStrip1.Name = "statusStrip1";
            this.statusStrip1.Size = new System.Drawing.Size(695, 22);
            this.statusStrip1.TabIndex = 9;
            this.statusStrip1.Text = "statusStrip1";
            // 
            // statusmsg
            // 
            this.statusmsg.Name = "statusmsg";
            this.statusmsg.Size = new System.Drawing.Size(0, 17);
            // 
            // groupBox4
            // 
            this.groupBox4.Controls.Add(this.txtLog);
            this.groupBox4.Location = new System.Drawing.Point(311, 13);
            this.groupBox4.Name = "groupBox4";
            this.groupBox4.Size = new System.Drawing.Size(372, 495);
            this.groupBox4.TabIndex = 11;
            this.groupBox4.TabStop = false;
            this.groupBox4.Text = "Log";
            // 
            // txtLog
            // 
            this.txtLog.BackColor = System.Drawing.SystemColors.InactiveCaption;
            this.txtLog.ForeColor = System.Drawing.SystemColors.InactiveCaptionText;
            this.txtLog.Location = new System.Drawing.Point(6, 20);
            this.txtLog.Name = "txtLog";
            this.txtLog.ReadOnly = true;
            this.txtLog.Size = new System.Drawing.Size(360, 469);
            this.txtLog.TabIndex = 0;
            this.txtLog.Text = "";
            this.txtLog.WordWrap = false;
            // 
            // DBSetting
            // 
            this.DBSetting.Controls.Add(this.label5);
            this.DBSetting.Controls.Add(this.autentication);
            this.DBSetting.Controls.Add(this.QDB);
            this.DBSetting.Controls.Add(this.DBUser);
            this.DBSetting.Controls.Add(this.DBServerPort);
            this.DBSetting.Controls.Add(this.DBServer);
            this.DBSetting.Controls.Add(this.DBPasswordLabel);
            this.DBSetting.Controls.Add(this.DBPassword);
            this.DBSetting.Controls.Add(this.label3);
            this.DBSetting.Controls.Add(this.DBUserlabel);
            this.DBSetting.Controls.Add(this.label4);
            this.DBSetting.Controls.Add(this.label2);
            this.DBSetting.Controls.Add(this.label1);
            this.DBSetting.Location = new System.Drawing.Point(12, 13);
            this.DBSetting.Name = "DBSetting";
            this.DBSetting.Size = new System.Drawing.Size(292, 210);
            this.DBSetting.TabIndex = 1;
            this.DBSetting.TabStop = false;
            this.DBSetting.Text = "QDB資訊";
            // 
            // label5
            // 
            this.label5.AutoSize = true;
            this.label5.ForeColor = System.Drawing.SystemColors.GrayText;
            this.label5.Location = new System.Drawing.Point(7, 187);
            this.label5.Name = "label5";
            this.label5.Size = new System.Drawing.Size(230, 12);
            this.label5.TabIndex = 4;
            this.label5.Text = "* 使用者帳號必須要有建立預存程序的權限";
            // 
            // autentication
            // 
            this.autentication.DropDownStyle = System.Windows.Forms.ComboBoxStyle.DropDownList;
            this.autentication.FormattingEnabled = true;
            this.autentication.Location = new System.Drawing.Point(86, 101);
            this.autentication.Name = "autentication";
            this.autentication.Size = new System.Drawing.Size(160, 20);
            this.autentication.TabIndex = 3;
            // 
            // QDB
            // 
            this.QDB.Location = new System.Drawing.Point(86, 71);
            this.QDB.Name = "QDB";
            this.QDB.Size = new System.Drawing.Size(160, 22);
            this.QDB.TabIndex = 2;
            this.QDB.Text = "QDB";
            this.QDB.TextChanged += new System.EventHandler(this.ACSDB_TextChanged);
            // 
            // DBUser
            // 
            this.DBUser.Enabled = false;
            this.DBUser.Location = new System.Drawing.Point(86, 128);
            this.DBUser.Name = "DBUser";
            this.DBUser.Size = new System.Drawing.Size(160, 22);
            this.DBUser.TabIndex = 2;
            this.DBUser.TextChanged += new System.EventHandler(this.DBUser_TextChanged);
            // 
            // DBServerPort
            // 
            this.DBServerPort.Location = new System.Drawing.Point(86, 45);
            this.DBServerPort.Name = "DBServerPort";
            this.DBServerPort.Size = new System.Drawing.Size(51, 22);
            this.DBServerPort.TabIndex = 2;
            this.DBServerPort.Text = "1433";
            this.DBServerPort.TextChanged += new System.EventHandler(this.DBServerPort_TextChanged);
            // 
            // DBServer
            // 
            this.DBServer.Location = new System.Drawing.Point(86, 19);
            this.DBServer.Name = "DBServer";
            this.DBServer.Size = new System.Drawing.Size(160, 22);
            this.DBServer.TabIndex = 2;
            this.DBServer.Text = "localhost";
            this.DBServer.TextChanged += new System.EventHandler(this.DBServer_TextChanged);
            // 
            // DBPasswordLabel
            // 
            this.DBPasswordLabel.AutoSize = true;
            this.DBPasswordLabel.Enabled = false;
            this.DBPasswordLabel.Location = new System.Drawing.Point(43, 159);
            this.DBPasswordLabel.Name = "DBPasswordLabel";
            this.DBPasswordLabel.Size = new System.Drawing.Size(41, 12);
            this.DBPasswordLabel.TabIndex = 0;
            this.DBPasswordLabel.Text = "密碼：";
            // 
            // DBPassword
            // 
            this.DBPassword.Enabled = false;
            this.DBPassword.Location = new System.Drawing.Point(86, 156);
            this.DBPassword.Name = "DBPassword";
            this.DBPassword.PasswordChar = '*';
            this.DBPassword.Size = new System.Drawing.Size(160, 22);
            this.DBPassword.TabIndex = 1;
            this.DBPassword.TextChanged += new System.EventHandler(this.DBPassword_TextChanged);
            // 
            // label3
            // 
            this.label3.AutoSize = true;
            this.label3.Location = new System.Drawing.Point(9, 74);
            this.label3.Name = "label3";
            this.label3.Size = new System.Drawing.Size(77, 12);
            this.label3.TabIndex = 0;
            this.label3.Text = "QDB資料庫：";
            // 
            // DBUserlabel
            // 
            this.DBUserlabel.AutoSize = true;
            this.DBUserlabel.Enabled = false;
            this.DBUserlabel.Location = new System.Drawing.Point(7, 131);
            this.DBUserlabel.Name = "DBUserlabel";
            this.DBUserlabel.Size = new System.Drawing.Size(77, 12);
            this.DBUserlabel.TabIndex = 0;
            this.DBUserlabel.Text = "使用者名稱：";
            // 
            // label4
            // 
            this.label4.AutoSize = true;
            this.label4.Location = new System.Drawing.Point(40, 104);
            this.label4.Name = "label4";
            this.label4.Size = new System.Drawing.Size(44, 12);
            this.label4.TabIndex = 0;
            this.label4.Text = "驗證 ：";
            // 
            // label2
            // 
            this.label2.AutoSize = true;
            this.label2.Location = new System.Drawing.Point(48, 48);
            this.label2.Name = "label2";
            this.label2.Size = new System.Drawing.Size(36, 12);
            this.label2.TabIndex = 0;
            this.label2.Text = "Port：";
            // 
            // label1
            // 
            this.label1.AutoSize = true;
            this.label1.Location = new System.Drawing.Point(7, 22);
            this.label1.Name = "label1";
            this.label1.Size = new System.Drawing.Size(77, 12);
            this.label1.TabIndex = 0;
            this.label1.Text = "伺服器名稱：";
            // 
            // Form1
            // 
            this.AutoScaleDimensions = new System.Drawing.SizeF(6F, 12F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.ClientSize = new System.Drawing.Size(695, 539);
            this.Controls.Add(this.DBSetting);
            this.Controls.Add(this.groupBox4);
            this.Controls.Add(this.statusStrip1);
            this.Controls.Add(this.InstallReport);
            this.Controls.Add(this.UninstallReport);
            this.Controls.Add(this.groupBox1);
            this.Controls.Add(this.Exit);
            this.Name = "Form1";
            this.Text = "安裝NetIQ報表";
            this.Load += new System.EventHandler(this.Form1_Load);
            this.FormClosing += new System.Windows.Forms.FormClosingEventHandler(this.Form1_FormClosing);
            this.groupBox1.ResumeLayout(false);
            this.groupBox1.PerformLayout();
            this.statusStrip1.ResumeLayout(false);
            this.statusStrip1.PerformLayout();
            this.groupBox4.ResumeLayout(false);
            this.DBSetting.ResumeLayout(false);
            this.DBSetting.PerformLayout();
            this.ResumeLayout(false);
            this.PerformLayout();

        }

        #endregion

        private System.Windows.Forms.Button Exit;
        private System.Windows.Forms.GroupBox groupBox1;
        private System.Windows.Forms.ComboBox RSautentication;
        private System.Windows.Forms.TextBox RSUser;
        private System.Windows.Forms.TextBox RSServer;
        private System.Windows.Forms.Label RSPasswordLabel;
        private System.Windows.Forms.MaskedTextBox RSPassword;
        private System.Windows.Forms.Label RSUserLabel;
        private System.Windows.Forms.Label label17;
        private System.Windows.Forms.Label label19;
        private System.Windows.Forms.Button InstallReport;
        private System.Windows.Forms.Button UninstallReport;
        private System.Windows.Forms.StatusStrip statusStrip1;
        private System.Windows.Forms.ToolStripStatusLabel statusmsg;
        private System.Windows.Forms.GroupBox groupBox4;
        private System.Windows.Forms.RichTextBox txtLog;
        private System.Windows.Forms.GroupBox DBSetting;
        private System.Windows.Forms.Label label5;
        private System.Windows.Forms.ComboBox autentication;
        private System.Windows.Forms.TextBox QDB;
        private System.Windows.Forms.TextBox DBUser;
        private System.Windows.Forms.TextBox DBServerPort;
        private System.Windows.Forms.TextBox DBServer;
        private System.Windows.Forms.Label DBPasswordLabel;
        private System.Windows.Forms.MaskedTextBox DBPassword;
        private System.Windows.Forms.Label label3;
        private System.Windows.Forms.Label DBUserlabel;
        private System.Windows.Forms.Label label4;
        private System.Windows.Forms.Label label2;
        private System.Windows.Forms.Label label1;
    }
}

