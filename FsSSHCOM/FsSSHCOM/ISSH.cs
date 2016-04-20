using System;
using System.Collections.Generic;
using System.Text;
using System.Runtime.InteropServices;

namespace FsSSHCOM
{
    /// <summary>
    /// Declaring a COM Interface
    /// </summary>
    # region Declaring a COM Interface

    /// <summary>
    /// A basic SSH client that is capable of exchanging data non-interactively with the SSH server.
    /// The client refuses all options both requested and offered by the SSH server
    /// </summary>
    /// 
    [Guid("C65A2B21-30F3-4ea1-9D8A-620E80DA04A4")]
    [InterfaceType(ComInterfaceType.InterfaceIsDual)]
    public interface ISSH
    {
        //host
        //User
        //Pass
        //command
        //Connect()
        //Connected
        //DisConnect()
        //output

        void connect();
        void connect(string host, string user, string pass);
        void disconnect();
        string runCmd(string command);


        string host
        {
            set;
            get;
        }
        string user
        {
            set;
            get;
        }
        string pass
        {
            set;
            get;
        }

        bool connected
        {
            get;
        }

        string output
        {
            get;
        }
        string err
        {
            get;
        }
        string os
        {
            get;
            set;
        }
        string discovery
        {
            get;
        }
        string cpuUtil
        {
            get;
        }
        string memUtil
        {
            get;
        }

        string diskUsage
        {
            get;
        }
        
        string mailq
        {
            get;
        }

        string processDetail(string processlist);

        string logandsavefile(string logfile, string saveto, string jobid);
    }

    #endregion


}
