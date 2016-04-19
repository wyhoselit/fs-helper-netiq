namespace MailingReport
{
    partial class MailReport
    {
        private System.Windows.Forms.TextBox _mailFrom;

        private System.Windows.Forms.TextBox _mailFromName;

        private System.Windows.Forms.TextBox _mailingUrl;

        private System.Windows.Forms.TextBox _mailSubject;

        private System.Windows.Forms.TextBox _mailTo;

        private System.Windows.Forms.TextBox _reportPassword;

        private System.Windows.Forms.TextBox _reportUser;

        private System.Windows.Forms.Button _saveSetting;

        private System.Windows.Forms.Button _sendReport;

        private System.Windows.Forms.TextBox _smtpPassword;

        private System.Windows.Forms.TextBox _smtpPort;

        private System.Windows.Forms.TextBox _smtpserver;

        private System.Windows.Forms.TextBox _smtpUser;

        /// <summary>
        /// Required designer variable.
        /// </summary>
        private System.ComponentModel.IContainer components = null;

        private System.Windows.Forms.GroupBox groupBox1;

        private System.Windows.Forms.GroupBox groupBox2;

        private System.Windows.Forms.GroupBox groupBox3;

        private System.Windows.Forms.Label label1;

        private System.Windows.Forms.Label label10;

        private System.Windows.Forms.Label label2;

        private System.Windows.Forms.Label label3;

        private System.Windows.Forms.Label label4;

        private System.Windows.Forms.Label label5;

        private System.Windows.Forms.Label label6;

        private System.Windows.Forms.Label label7;

        private System.Windows.Forms.Label label8;

        private System.Windows.Forms.Label label9;

        private System.Windows.Forms.WebBrowser ReportBrowser;

        private System.Windows.Forms.RichTextBox resultText;

        private System.Windows.Forms.TabControl tabControl1;

        private System.Windows.Forms.TabPage tabPage1;

        private System.Windows.Forms.TabPage tabPage2;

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
            this.tabControl1 = new System.Windows.Forms.TabControl();
            this.tabPage1 = new System.Windows.Forms.TabPage();
            this._mailTo = new System.Windows.Forms.TextBox();
            this.label5 = new System.Windows.Forms.Label();
            this.resultText = new System.Windows.Forms.RichTextBox();
            this._sendReport = new System.Windows.Forms.Button();
            this.tabPage2 = new System.Windows.Forms.TabPage();
            this._saveSetting = new System.Windows.Forms.Button();
            this.groupBox3 = new System.Windows.Forms.GroupBox();
            this._reportPassword = new System.Windows.Forms.TextBox();
            this._mailingUrl = new System.Windows.Forms.TextBox();
            this._reportUser = new System.Windows.Forms.TextBox();
            this.label2 = new System.Windows.Forms.Label();
            this.label7 = new System.Windows.Forms.Label();
            this.label8 = new System.Windows.Forms.Label();
            this.groupBox2 = new System.Windows.Forms.GroupBox();
            this._smtpPassword = new System.Windows.Forms.TextBox();
            this._smtpUser = new System.Windows.Forms.TextBox();
            this._smtpPort = new System.Windows.Forms.TextBox();
            this._smtpserver = new System.Windows.Forms.TextBox();
            this.label6 = new System.Windows.Forms.Label();
            this.label3 = new System.Windows.Forms.Label();
            this.label1 = new System.Windows.Forms.Label();
            this.groupBox1 = new System.Windows.Forms.GroupBox();
            this._mailSubject = new System.Windows.Forms.TextBox();
            this._mailFromName = new System.Windows.Forms.TextBox();
            this._mailFrom = new System.Windows.Forms.TextBox();
            this.label9 = new System.Windows.Forms.Label();
            this.label10 = new System.Windows.Forms.Label();
            this.label4 = new System.Windows.Forms.Label();
            this.ReportBrowser = new System.Windows.Forms.WebBrowser();
            this.tabControl1.SuspendLayout();
            this.tabPage1.SuspendLayout();
            this.tabPage2.SuspendLayout();
            this.groupBox3.SuspendLayout();
            this.groupBox2.SuspendLayout();
            this.groupBox1.SuspendLayout();
            this.SuspendLayout();
            // 
            // tabControl1
            // 
            this.tabControl1.Controls.Add(this.tabPage1);
            this.tabControl1.Controls.Add(this.tabPage2);
            this.tabControl1.Location = new System.Drawing.Point(12, 12);
            this.tabControl1.Name = "tabControl1";
            this.tabControl1.SelectedIndex = 0;
            this.tabControl1.Size = new System.Drawing.Size(507, 327);
            this.tabControl1.TabIndex = 3;
            // 
            // tabPage1
            // 
            this.tabPage1.Controls.Add(this.ReportBrowser);
            this.tabPage1.Controls.Add(this._mailTo);
            this.tabPage1.Controls.Add(this.label5);
            this.tabPage1.Controls.Add(this.resultText);
            this.tabPage1.Controls.Add(this._sendReport);
            this.tabPage1.Location = new System.Drawing.Point(4, 22);
            this.tabPage1.Name = "tabPage1";
            this.tabPage1.Padding = new System.Windows.Forms.Padding(3);
            this.tabPage1.Size = new System.Drawing.Size(499, 301);
            this.tabPage1.TabIndex = 0;
            this.tabPage1.Text = "Send Report";
            this.tabPage1.UseVisualStyleBackColor = true;
            // 
            // _mailTo
            // 
            this._mailTo.Location = new System.Drawing.Point(63, 9);
            this._mailTo.Name = "_mailTo";
            this._mailTo.Size = new System.Drawing.Size(165, 20);
            this._mailTo.TabIndex = 5;
            this._mailTo.Text = "_mailTo";
            this._mailTo.KeyUp += new System.Windows.Forms.KeyEventHandler(this._mailTo_KeyUp);
            // 
            // label5
            // 
            this.label5.AutoSize = true;
            this.label5.Location = new System.Drawing.Point(12, 12);
            this.label5.Name = "label5";
            this.label5.Size = new System.Drawing.Size(45, 13);
            this.label5.TabIndex = 4;
            this.label5.Text = "Mail To:";
            // 
            // resultText
            // 
            this.resultText.Location = new System.Drawing.Point(6, 194);
            this.resultText.Name = "resultText";
            this.resultText.Size = new System.Drawing.Size(487, 61);
            this.resultText.TabIndex = 3;
            this.resultText.Text = "";
            // 
            // _sendReport
            // 
            this._sendReport.Location = new System.Drawing.Point(395, 261);
            this._sendReport.Name = "_sendReport";
            this._sendReport.Size = new System.Drawing.Size(75, 23);
            this._sendReport.TabIndex = 2;
            this._sendReport.Text = "Send Report";
            this._sendReport.UseVisualStyleBackColor = true;
            this._sendReport.Click += new System.EventHandler(this._sendReport_Click);
            // 
            // tabPage2
            // 
            this.tabPage2.Controls.Add(this._saveSetting);
            this.tabPage2.Controls.Add(this.groupBox3);
            this.tabPage2.Controls.Add(this.groupBox2);
            this.tabPage2.Controls.Add(this.groupBox1);
            this.tabPage2.Location = new System.Drawing.Point(4, 22);
            this.tabPage2.Name = "tabPage2";
            this.tabPage2.Padding = new System.Windows.Forms.Padding(3);
            this.tabPage2.Size = new System.Drawing.Size(499, 301);
            this.tabPage2.TabIndex = 1;
            this.tabPage2.Text = "Setting";
            this.tabPage2.UseVisualStyleBackColor = true;
            // 
            // _saveSetting
            // 
            this._saveSetting.Location = new System.Drawing.Point(412, 261);
            this._saveSetting.Name = "_saveSetting";
            this._saveSetting.Size = new System.Drawing.Size(75, 23);
            this._saveSetting.TabIndex = 6;
            this._saveSetting.Text = "Save Setting";
            this._saveSetting.UseVisualStyleBackColor = true;
            this._saveSetting.Click += new System.EventHandler(this._saveSetting_Click);
            // 
            // groupBox3
            // 
            this.groupBox3.Controls.Add(this._reportPassword);
            this.groupBox3.Controls.Add(this._mailingUrl);
            this.groupBox3.Controls.Add(this._reportUser);
            this.groupBox3.Controls.Add(this.label2);
            this.groupBox3.Controls.Add(this.label7);
            this.groupBox3.Controls.Add(this.label8);
            this.groupBox3.Location = new System.Drawing.Point(227, 7);
            this.groupBox3.Name = "groupBox3";
            this.groupBox3.Size = new System.Drawing.Size(266, 104);
            this.groupBox3.TabIndex = 5;
            this.groupBox3.TabStop = false;
            this.groupBox3.Text = "Report";
            // 
            // _reportPassword
            // 
            this._reportPassword.Location = new System.Drawing.Point(66, 72);
            this._reportPassword.Name = "_reportPassword";
            this._reportPassword.PasswordChar = '*';
            this._reportPassword.Size = new System.Drawing.Size(94, 20);
            this._reportPassword.TabIndex = 4;
            this._reportPassword.Text = "_reportPassword";
            // 
            // _mailingUrl
            // 
            this._mailingUrl.Location = new System.Drawing.Point(66, 13);
            this._mailingUrl.Name = "_mailingUrl";
            this._mailingUrl.Size = new System.Drawing.Size(194, 20);
            this._mailingUrl.TabIndex = 3;
            this._mailingUrl.Text = "_mailingUrl";
            // 
            // _reportUser
            // 
            this._reportUser.Location = new System.Drawing.Point(66, 45);
            this._reportUser.Name = "_reportUser";
            this._reportUser.Size = new System.Drawing.Size(94, 20);
            this._reportUser.TabIndex = 5;
            this._reportUser.Text = "_reportUser";
            // 
            // label2
            // 
            this.label2.AutoSize = true;
            this.label2.Location = new System.Drawing.Point(28, 16);
            this.label2.Name = "label2";
            this.label2.Size = new System.Drawing.Size(32, 13);
            this.label2.TabIndex = 2;
            this.label2.Text = "URL:";
            // 
            // label7
            // 
            this.label7.AutoSize = true;
            this.label7.Location = new System.Drawing.Point(31, 48);
            this.label7.Name = "label7";
            this.label7.Size = new System.Drawing.Size(29, 13);
            this.label7.TabIndex = 2;
            this.label7.Text = "User";
            // 
            // label8
            // 
            this.label8.AutoSize = true;
            this.label8.Location = new System.Drawing.Point(7, 75);
            this.label8.Name = "label8";
            this.label8.Size = new System.Drawing.Size(53, 13);
            this.label8.TabIndex = 2;
            this.label8.Text = "Password";
            // 
            // groupBox2
            // 
            this.groupBox2.Controls.Add(this._smtpPassword);
            this.groupBox2.Controls.Add(this._smtpUser);
            this.groupBox2.Controls.Add(this._smtpPort);
            this.groupBox2.Controls.Add(this._smtpserver);
            this.groupBox2.Controls.Add(this.label6);
            this.groupBox2.Controls.Add(this.label3);
            this.groupBox2.Controls.Add(this.label1);
            this.groupBox2.Location = new System.Drawing.Point(7, 7);
            this.groupBox2.Name = "groupBox2";
            this.groupBox2.Size = new System.Drawing.Size(214, 104);
            this.groupBox2.TabIndex = 4;
            this.groupBox2.TabStop = false;
            this.groupBox2.Text = "SMTP";
            // 
            // _smtpPassword
            // 
            this._smtpPassword.Location = new System.Drawing.Point(65, 72);
            this._smtpPassword.Name = "_smtpPassword";
            this._smtpPassword.PasswordChar = '*';
            this._smtpPassword.Size = new System.Drawing.Size(94, 20);
            this._smtpPassword.TabIndex = 4;
            this._smtpPassword.Text = "_smtpPassword";
            // 
            // _smtpUser
            // 
            this._smtpUser.Location = new System.Drawing.Point(65, 45);
            this._smtpUser.Name = "_smtpUser";
            this._smtpUser.Size = new System.Drawing.Size(94, 20);
            this._smtpUser.TabIndex = 5;
            this._smtpUser.Text = "_smtpUser";
            // 
            // _smtpPort
            // 
            this._smtpPort.Location = new System.Drawing.Point(165, 13);
            this._smtpPort.Name = "_smtpPort";
            this._smtpPort.Size = new System.Drawing.Size(34, 20);
            this._smtpPort.TabIndex = 6;
            this._smtpPort.Text = "_smtpPort";
            // 
            // _smtpserver
            // 
            this._smtpserver.Location = new System.Drawing.Point(65, 13);
            this._smtpserver.Name = "_smtpserver";
            this._smtpserver.Size = new System.Drawing.Size(94, 20);
            this._smtpserver.TabIndex = 6;
            this._smtpserver.Text = "_smtpserver";
            // 
            // label6
            // 
            this.label6.AutoSize = true;
            this.label6.Location = new System.Drawing.Point(6, 75);
            this.label6.Name = "label6";
            this.label6.Size = new System.Drawing.Size(53, 13);
            this.label6.TabIndex = 2;
            this.label6.Text = "Password";
            // 
            // label3
            // 
            this.label3.AutoSize = true;
            this.label3.Location = new System.Drawing.Point(30, 48);
            this.label3.Name = "label3";
            this.label3.Size = new System.Drawing.Size(29, 13);
            this.label3.TabIndex = 2;
            this.label3.Text = "User";
            // 
            // label1
            // 
            this.label1.AutoSize = true;
            this.label1.Location = new System.Drawing.Point(21, 16);
            this.label1.Name = "label1";
            this.label1.Size = new System.Drawing.Size(38, 13);
            this.label1.TabIndex = 3;
            this.label1.Text = "Server";
            // 
            // groupBox1
            // 
            this.groupBox1.Controls.Add(this._mailSubject);
            this.groupBox1.Controls.Add(this._mailFromName);
            this.groupBox1.Controls.Add(this._mailFrom);
            this.groupBox1.Controls.Add(this.label9);
            this.groupBox1.Controls.Add(this.label10);
            this.groupBox1.Controls.Add(this.label4);
            this.groupBox1.Location = new System.Drawing.Point(227, 130);
            this.groupBox1.Name = "groupBox1";
            this.groupBox1.Size = new System.Drawing.Size(266, 112);
            this.groupBox1.TabIndex = 3;
            this.groupBox1.TabStop = false;
            this.groupBox1.Text = "Mail Setting";
            // 
            // _mailSubject
            // 
            this._mailSubject.Location = new System.Drawing.Point(65, 75);
            this._mailSubject.Name = "_mailSubject";
            this._mailSubject.Size = new System.Drawing.Size(167, 20);
            this._mailSubject.TabIndex = 1;
            this._mailSubject.Text = "_mailSubject";
            // 
            // _mailFromName
            // 
            this._mailFromName.Location = new System.Drawing.Point(67, 49);
            this._mailFromName.Name = "_mailFromName";
            this._mailFromName.Size = new System.Drawing.Size(165, 20);
            this._mailFromName.TabIndex = 1;
            this._mailFromName.Text = "_mailFromName";
            // 
            // _mailFrom
            // 
            this._mailFrom.Location = new System.Drawing.Point(67, 23);
            this._mailFrom.Name = "_mailFrom";
            this._mailFrom.Size = new System.Drawing.Size(165, 20);
            this._mailFrom.TabIndex = 1;
            this._mailFrom.Text = "_mailFrom";
            // 
            // label9
            // 
            this.label9.AutoSize = true;
            this.label9.Location = new System.Drawing.Point(4, 78);
            this.label9.Name = "label9";
            this.label9.Size = new System.Drawing.Size(46, 13);
            this.label9.TabIndex = 0;
            this.label9.Text = "Subject:";
            // 
            // label10
            // 
            this.label10.AutoSize = true;
            this.label10.Location = new System.Drawing.Point(6, 52);
            this.label10.Name = "label10";
            this.label10.Size = new System.Drawing.Size(38, 13);
            this.label10.TabIndex = 0;
            this.label10.Text = "Name:";
            // 
            // label4
            // 
            this.label4.AutoSize = true;
            this.label4.Location = new System.Drawing.Point(6, 26);
            this.label4.Name = "label4";
            this.label4.Size = new System.Drawing.Size(55, 13);
            this.label4.TabIndex = 0;
            this.label4.Text = "Mail From:";
            // 
            // ReportBrowser
            // 
            this.ReportBrowser.Location = new System.Drawing.Point(6, 39);
            this.ReportBrowser.MinimumSize = new System.Drawing.Size(20, 20);
            this.ReportBrowser.Name = "ReportBrowser";
            this.ReportBrowser.Size = new System.Drawing.Size(487, 149);
            this.ReportBrowser.TabIndex = 6;
            // 
            // MailReport
            // 
            this.AutoScaleDimensions = new System.Drawing.SizeF(6F, 13F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.ClientSize = new System.Drawing.Size(531, 351);
            this.Controls.Add(this.tabControl1);
            this.Name = "MailReport";
            this.Text = "NetIQ Mail Report";
            this.tabControl1.ResumeLayout(false);
            this.tabPage1.ResumeLayout(false);
            this.tabPage1.PerformLayout();
            this.tabPage2.ResumeLayout(false);
            this.groupBox3.ResumeLayout(false);
            this.groupBox3.PerformLayout();
            this.groupBox2.ResumeLayout(false);
            this.groupBox2.PerformLayout();
            this.groupBox1.ResumeLayout(false);
            this.groupBox1.PerformLayout();
            this.ResumeLayout(false);

        }

        #endregion
    }
}

