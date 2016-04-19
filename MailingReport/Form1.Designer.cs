namespace MailingReport
{
    partial class MailReport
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
            this.button1 = new System.Windows.Forms.Button();
            this.resultText = new System.Windows.Forms.RichTextBox();
            this.groupBox1 = new System.Windows.Forms.GroupBox();
            this.label1 = new System.Windows.Forms.Label();
            this._smtpserver = new System.Windows.Forms.TextBox();
            this._mailingUrl = new System.Windows.Forms.TextBox();
            this.label2 = new System.Windows.Forms.Label();
            this._smtpUser = new System.Windows.Forms.TextBox();
            this._smtpPassword = new System.Windows.Forms.TextBox();
            this._sqlServer = new System.Windows.Forms.TextBox();
            this.groupBox1.SuspendLayout();
            this.SuspendLayout();
            // 
            // button1
            // 
            this.button1.Location = new System.Drawing.Point(256, 316);
            this.button1.Name = "button1";
            this.button1.Size = new System.Drawing.Size(75, 23);
            this.button1.TabIndex = 0;
            this.button1.Text = "button1";
            this.button1.UseVisualStyleBackColor = true;
            this.button1.Click += new System.EventHandler(this.button1_Click);
            // 
            // resultText
            // 
            this.resultText.Location = new System.Drawing.Point(12, 215);
            this.resultText.Name = "resultText";
            this.resultText.Size = new System.Drawing.Size(267, 65);
            this.resultText.TabIndex = 1;
            this.resultText.Text = "";
            // 
            // groupBox1
            // 
            this.groupBox1.Controls.Add(this._sqlServer);
            this.groupBox1.Controls.Add(this._mailingUrl);
            this.groupBox1.Controls.Add(this._smtpPassword);
            this.groupBox1.Controls.Add(this._smtpUser);
            this.groupBox1.Controls.Add(this._smtpserver);
            this.groupBox1.Controls.Add(this.label2);
            this.groupBox1.Controls.Add(this.label1);
            this.groupBox1.Location = new System.Drawing.Point(12, 13);
            this.groupBox1.Name = "groupBox1";
            this.groupBox1.Size = new System.Drawing.Size(380, 196);
            this.groupBox1.TabIndex = 2;
            this.groupBox1.TabStop = false;
            this.groupBox1.Text = "Setting";
            // 
            // label1
            // 
            this.label1.AutoSize = true;
            this.label1.Location = new System.Drawing.Point(15, 25);
            this.label1.Name = "label1";
            this.label1.Size = new System.Drawing.Size(38, 13);
            this.label1.TabIndex = 0;
            this.label1.Text = "Server";
            // 
            // _smtpserver
            // 
            this._smtpserver.Location = new System.Drawing.Point(70, 25);
            this._smtpserver.Name = "_smtpserver";
            this._smtpserver.Size = new System.Drawing.Size(165, 20);
            this._smtpserver.TabIndex = 1;
            this._smtpserver.Text = "SMTPServer";
            // 
            // _mailingUrl
            // 
            this._mailingUrl.Location = new System.Drawing.Point(70, 99);
            this._mailingUrl.Name = "_mailingUrl";
            this._mailingUrl.Size = new System.Drawing.Size(165, 20);
            this._mailingUrl.TabIndex = 1;
            this._mailingUrl.Text = "http://";
            // 
            // label2
            // 
            this.label2.AutoSize = true;
            this.label2.Location = new System.Drawing.Point(15, 99);
            this.label2.Name = "label2";
            this.label2.Size = new System.Drawing.Size(32, 13);
            this.label2.TabIndex = 0;
            this.label2.Text = "URL:";
            // 
            // _smtpUser
            // 
            this._smtpUser.Location = new System.Drawing.Point(70, 51);
            this._smtpUser.Name = "_smtpUser";
            this._smtpUser.Size = new System.Drawing.Size(165, 20);
            this._smtpUser.TabIndex = 1;
            this._smtpUser.Text = "SMTPUser";
            // 
            // _smtpPassword
            // 
            this._smtpPassword.Location = new System.Drawing.Point(241, 51);
            this._smtpPassword.Name = "_smtpPassword";
            this._smtpPassword.PasswordChar = '*';
            this._smtpPassword.Size = new System.Drawing.Size(133, 20);
            this._smtpPassword.TabIndex = 1;
            this._smtpPassword.Text = "SMTPPassword";
            // 
            // _sqlServer
            // 
            this._sqlServer.Location = new System.Drawing.Point(70, 125);
            this._sqlServer.Name = "_sqlServer";
            this._sqlServer.Size = new System.Drawing.Size(165, 20);
            this._sqlServer.TabIndex = 1;
            this._sqlServer.Text = "SQL Server";
            // 
            // MailReport
            // 
            this.AutoScaleDimensions = new System.Drawing.SizeF(6F, 13F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.ClientSize = new System.Drawing.Size(404, 351);
            this.Controls.Add(this.groupBox1);
            this.Controls.Add(this.resultText);
            this.Controls.Add(this.button1);
            this.Name = "MailReport";
            this.Text = "NetIQ Mail Report";
            this.groupBox1.ResumeLayout(false);
            this.groupBox1.PerformLayout();
            this.ResumeLayout(false);

        }

        #endregion

        private System.Windows.Forms.Button button1;
        private System.Windows.Forms.RichTextBox resultText;
        private System.Windows.Forms.GroupBox groupBox1;
        private System.Windows.Forms.Label label1;
        private System.Windows.Forms.TextBox _smtpserver;
        private System.Windows.Forms.TextBox _mailingUrl;
        private System.Windows.Forms.TextBox _smtpPassword;
        private System.Windows.Forms.TextBox _smtpUser;
        private System.Windows.Forms.Label label2;
        private System.Windows.Forms.TextBox _sqlServer;
    }
}

