using System;
using System.Collections.Generic;
using System.Text;
using System.Runtime.InteropServices;
using Tamir.SharpSsh;
using System.IO;
using System.Text.RegularExpressions;

namespace FsSSHCOM
{


    [Guid("3C5A5F5B-32F8-41f3-B205-C45957B7ADEE")]
    [ClassInterface(ClassInterfaceType.None)]
    [ProgId("Foreshow.FsSSHCom")]
    public class SSHCOM : ISSH
    {

        private string myhost;
        private string myuser;
        private string mypass;
        private string myoutput;
        private string myerr = "";
        private SshExec exec;
        private string myos = "linux";
        private Clinux linux;
        private CBSD bsd;
        public SSHCOM()
        {

        }

        #region Specialmethod

        public string discovery
        {
            get{
                switch(this.myos)
                {
                    case "linux":
                            this.linux = new Clinux(this.exec);
                            return this.linux.discovery();
                     break;
                    case "bsd":
                        this.bsd = new CBSD(this.exec);
                        return this.bsd.discovery();
                    break;

                    default:
                        return "Not Support OS";
                     break;
                }
            }
        }

        public string cpuUtil
        {
            get
            {
                switch (this.myos)
                {
                    case "linux":
                        this.linux = new Clinux(this.exec);
                        return this.linux.cpuUtil();
                        break;
                    case "bsd":
                        this.bsd = new CBSD(this.exec);
                        return this.bsd.cpuUtil();
                        break;

                    default:
                        return "Not Support OS";
                        break;
                }
            }
        }
        public string memUtil
        {
            get
            {
                switch (this.myos)
                {
                    case "linux":
                        this.linux = new Clinux(this.exec);
                        return this.linux.memUtil();
                        break;
                    case "bsd":
                        this.bsd = new CBSD(this.exec);
                        return this.bsd.memUtil();
                        break;
                    
                    default:
                        return "Not Support OS";
                        break;
                }
            }
        }
        public string diskUsage
        {
            get
            {
                switch (this.myos)
                {
                    case "linux":
                        this.linux = new Clinux(this.exec);
                        return this.linux.diskUsage();
                        break;
                    case "bsd":
                        this.bsd = new CBSD(this.exec);
                        return this.bsd.diskUsage();
                        break;
                    default:
                        return "Not Support OS";
                        break;
                }
            }
        }
        #region processdetail
        public string processDetail(string processlist)
        {
            switch (this.myos)
            {
                case "linux":
                    this.linux = new Clinux(this.exec);
                    return this.linux.processDetail(processlist);
                    break;
                case "bsd":
                    this.bsd = new CBSD(this.exec);
                    return this.bsd.processDetail(processlist);
                    break;
                default:
                    return "Not Support OS";
                    break;
            }
        }

        #endregion
        
        #region mailq
        public string mailq
        {
            get
            {
                switch (this.myos)
                {
                    /* case "linux":
                         this.linux = new Clinux(this.exec);
                         return this.linux.mailq();
                         break; */
                    case "bsd":
                        this.bsd = new CBSD(this.exec);
                        return this.bsd.mailq();
                        break;
                    default:
                        return "Not Support OS";
                        break;
                }
            }
        }

        #endregion

        #region logandsavefile
        public string logandsavefile(string logfile, string saveto, string jobid)
        {

            string msg = exec.RunCommand("cat " + logfile);
            if (msg.Length > 0)
            {
                try
                {

                    if (saveto.Length == 0) saveto = @"C:\temp";

                    if (!Directory.Exists(saveto)) Directory.CreateDirectory(saveto);

                    string path = logfile.Replace(@"/", "_") +"_"+jobid;
                    path = saveto + @"\" + path;

                    if (!File.Exists(path))
                    {
                        // Create a file to write to.
                        using (StreamWriter sw = File.CreateText(path))
                        {
                            sw.Write(msg);
                        }    

                    }
                    else
                    {
                        // Open the file to read from.
                        using (StreamReader sr = File.OpenText(path)) 
                        {
                            string s = "";
                            s = sr.ReadToEnd();
                            if(s.Length > 0 )
                            {
                                int last = msg.LastIndexOf(s);
                                s = msg.Substring(0, last) +s;
                                msg = msg.Replace(s, "");
                            }
                        }
                        // This text is always added, making the file longer over time
                        // if it is not deleted.
                        File.Delete(path);

                        using (StreamWriter sw = File.CreateText(path))
                        {
                            sw.Write(msg);
                        }

                    
                    }
                    return path;
                }
                catch (Exception ex)
                {
                    myerr += ex.Message;
                    return "-1";
                }

            }
            else
            {
                myerr += logfile +" return nothing.."; 
                return "-1";
            }

        }



        #endregion

        #endregion
        #region ISSH Members

        public void connect(string host, string user, string pass)
        {
            this.myhost = host;
            this.myuser = user;
            this.mypass = pass;
            this.connect();
        }

        public void connect()
        {


            try
            {
                if (this.myhost.Length < 1 || this.myuser.Length < 1)
                    myerr += "hostname or username is empty. \n";
                else
                {

                    this.exec = new SshExec(this.myhost, this.myuser);
                    this.exec.Password = this.mypass;
                    this.exec.Connect();
                }
            }
            catch (System.Exception e)
            {
                myerr +=  "System error: " + e.Message;
            }
        }

        public void disconnect()
        {
            try{
                if (this.exec.Connected)
                {
                    exec.Close();
                }
            }
            catch (System.Exception e)
            {
                myerr +=  "System error: " + e.Message;
            }
        }

        public string runCmd(string command)
        {
            try{
                if (!this.exec.Connected) this.connect();
                this.myoutput = this.exec.RunCommand(command);
                return this.myoutput;
            }
            catch (System.Exception e)
            {
                myerr +=  "System error: " + e.Message;
                return myerr;
            }
            
        }


        public string host
        {
            get
            {
                return this.myhost;
            }
            set
            {
                this.myhost = value;
            }
        }

        public string user
        {
            get
            {
                return this.myuser;
            }
            set
            {
                this.myuser = value;
            }
        }

        public string pass
        {
            get
            {
                return this.mypass;
            }
            set
            {
                this.mypass = value;
            }
        }

        public bool connected
        {
            get { return this.exec.Connected; }
        }

        public string output
        {
            get { return this.myoutput; }
        }

        public string err
        {
            get { return this.myerr; }
        }

        public string os
        {
            get { return this.myos; }
            set { this.myos = value; }
        }


        #endregion

    }
}
