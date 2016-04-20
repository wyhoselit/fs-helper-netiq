using System;
using System.Collections.Generic;
using System.Text;
using Tamir.SharpSsh;
using System.Text.RegularExpressions;
using System.Collections;

namespace FsSSHCOM
{
    class CBSD
    {
        private SshExec exec;
        private string xml_doc;
        private char[] linesplit = { '\n' };

        public CBSD(SshExec ssh)
        {
            this.exec = ssh;
        }

        public string discovery()
        {
           
           string unamea;
            string sysname, nodename, release, version, machine;

            

            xml_doc = "<?xml version=\"1.0\"?>\n";
            xml_doc += "<APPMANAGER>\n";
            xml_doc += "  <OBJTYPE COMPONENT_NAME='BSD'>\n";
            xml_doc += "    <BSD_MACHINEFOLDER OBJ_TYPE_NAME=\"BSD_MACHINEFOLDER\" IconID=\"13\" HEADER1=\"O.S.\" HEADER2=\"Release\" HEADER3=\"Architecture\" HEADER4=\"Kernel ID\" HEADER5= \"Domain\"/> \n";
            xml_doc += "   <BSD_CPUFOLDER OBJ_TYPE_NAME=\"BSD_CPUFolder\" IconID=\"16\" HEADER1=\"Manufacture\" HEADER2=\"Architecture\" HEADER3=\"Speed (MHz)\" HEADER4=\"Frequency (MHz)\" HEADER5=\"Cache (MB)\" HEADER6=\"Vendor\" />\n";
            xml_doc += "   <BSD_CPUOBJ OBJ_TYPE_NAME=\"BSD_CPUObj\" IconID=\"16\"/>\n";
            xml_doc += "   <BSD_MEMORYFOLDER OBJ_TYPE_NAME=\"BSD_MemoryFolder\" IconID=\"17\" HEADER1=\"Size (MB)\"/>\n";
            xml_doc += "   <BSD_PHYSICALMEMORYOBJ OBJ_TYPE_NAME=\"BSD_PhysicalMemoryObj\" IconID=\"17\"/>\n";
            xml_doc += "   <BSD_SWAPFOLDER OBJ_TYPE_NAME=\"BSD_SwapFolder\" IconID=\"18\" HEADER1=\"Size (KB)\"/>\n";
            xml_doc += "   <BSD_SWAPOBJ OBJ_TYPE_NAME=\"BSD_SwapObj\" IconID=\"18\"/>\n";
            xml_doc += "   <BSD_FILESYSTEMFOLDER OBJ_TYPE_NAME=\"BSD_FilesystemFolder\" IconID=\"57\"/>\n";
            xml_doc += "   <BSD_PHYSICALDISKFOLDER OBJ_TYPE_NAME=\"BSD_PhysicalDiskFolder\" IconID=\"23\" HEADER1=\"Model\" HEADER2=\"Total Size (KB)\" HEADER3=\"Cylinder\" HEADER4=\"Head\" HEADER5=\"Sector\"/>\n";
            xml_doc += "    <BSD_PHYSICALDISKOBJ OBJ_TYPE_NAME=\"BSD_PhysicalDiskObj\" IconID=\"23\"/>\n";
            xml_doc += "   <BSD_LOGICALDISKFOLDER OBJ_TYPE_NAME=\"BSD_LogicalDiskFolder\" IconID=\"22\" HEADER1=\"File System\" HEADER2=\"Size (KB)\" HEADER3=\"Device Name\"/>\n";
            xml_doc += "   <BSD_LOGICALDISKOBJ OBJ_TYPE_NAME=\"BSD_LogicalDiskObj\" IconID=\"22\"/>\n";
            xml_doc += "   <BSD_NETWORKFOLDER OBJ_TYPE_NAME=\"BSD_NetworkFolder\" IconID=\"24\"/>\n";
            xml_doc += "   <BSD_INTERFACEFOLDER OBJ_TYPE_NAME=\"BSD_InterfaceFolder\" IconID=\"25\" HEADER1=\"Type\" HEADER2=\"IP Address\" HEADER3=\"Subnet Mask\" HEADER4=\"Mac Address\"/>\n";
            xml_doc += "   <BSD_INTERFACEOBJ OBJ_TYPE_NAME=\"BSD_InterfaceObj\" IconID=\"25\"/>\n";
            xml_doc += "   <BSD_PRINTERFOLDER OBJ_TYPE_NAME=\"BSD_PrinterFolder\" IconID=\"9\" HEADER1=\"Printer Server\" HEADER2=\"Port\" HEADER3=\"Driver\"/>\n";
            xml_doc += "   <BSD_PRINTEROBJ OBJ_TYPE_NAME=\"BSD_PrinterObj\" IconID=\"9\"/>\n";
            xml_doc += "  </OBJTYPE>\n";
            xml_doc += "<OBJECT VIEW_NAME='BSD' > \n";

            try{
                
                unamea = exec.RunCommand("uname -a");
                String[] t = Regex.Split(unamea,@"\s+");

                sysname = t[0].ToUpper();
                nodename = t[1].ToUpper();
                release = t[2].ToUpper();
                version = exec.RunCommand("uname -v");
                version = version.Replace("\n", "");
                machine = exec.RunCommand("uname -m");
                machine = machine.Replace("\n", "");
                // http://rixstep.com/2/20050923,00.shtml
                /*
                kern.ostype: FreeBSD
                kern.osrelease: 5.4-RELEASE
                kern.osrevision: 199506
                kern.version: FreeBSD 5.4-RELEASE #0: Sun May  8 10:21:06 UTC 2005
                    root@harlow.cse.buffalo.edu:/usr/obj/usr/src/sys/GENERIC

                 * */

                string strCpucount = Regex.Replace(exec.RunCommand("sysctl hw.ncpu"), @".*?:\s+(\d+)","$1");

                strCpucount = strCpucount.Trim();

                int cpucount = Convert.ToInt32(strCpucount);


                string machine_release = Regex.Replace(exec.RunCommand("sysctl kern.osrelease"), @".*?:\s+(.*)", "$1");

                string machine_kernelid = Regex.Replace(exec.RunCommand("sysctl kern.osrevision"), @".*?:\s+(.*)", "$1");

                /*
                string arch = exec.RunCommand("arch");
                string machine_architecture = "N/A";
                
                if (Regex.Match(arch, "i386").Success) machine_architecture = "32-bit i386";
                else if (Regex.Match(arch, "i686").Success) machine_architecture = "32-bit i686";
                else if (Regex.Match(arch, "ia64").Success) machine_architecture = "64-bit Itanium";
                else if (Regex.Match(arch, "x86(_|-)64|").Success) machine_architecture = "32/64-bit Opteron";
                */
                string machine_architecture = Regex.Replace(exec.RunCommand("sysctl hw.machine_arch"), @".*?:\s+(.*)", "$1");
                xml_doc += "    <BSD_MACHINEFOLDER INST_NAME=\"BSD:"+ nodename +"\" IconID=\"32\"";
                xml_doc += " DETAIL1=\"" + sysname + "(" + cpucount + " CPU )\" DETAIL2=\"" + machine_release + "\" DETAIL3=\"" + machine_architecture + "\" DETAIL4=\"" + machine_kernelid + "\" DETAIL5=\"N/A\">\n";


                Ccpuinfo cpuInfo = new Ccpuinfo();
                xml_doc += cpuInfo.disc_cpu(exec,"bsd");

                CMemory memInfo = new CMemory();
                xml_doc += memInfo.disc_memory(exec, "bsd");

                CDisk diskInfo = new CDisk();
                xml_doc += diskInfo.disc_disk(exec, "bsd");

                CNetwork nicInfo = new CNetwork();
                xml_doc += nicInfo.disc_network(exec, "bsd");

                xml_doc += "    </BSD_MACHINEFOLDER>\n";
                xml_doc += "  </OBJECT>\n";
                xml_doc += "</APPMANAGER>";
                //exec.Close();
                return xml_doc;


            }
            catch(Exception e)
            {
                return e.Message;
            }


        }
        #region mailq
        public string mailq()
        {
            string cmd = "mailq";
            if (!this.exec.Connected) this.exec.Connect();

            string o = this.exec.RunCommand(cmd);
            if(o.Length > 0 )
            {
            string[] output = o.Split(linesplit);

            string p1 = @".*?Total requests: (\d+).*";
            string p2 = @".*?\s+(\d+)\s+\w+.*<.*";
            int total = 0;
            int thisb = 0;
            int maxbyte = 0;
            int pending = 0;
            string detail = "";
            foreach (string line in output)
            {
                detail += line + "\n";

                Match m = Regex.Match(line, p1);
                if (m.Success)
                {
                    pending = Convert.ToInt32(m.Groups[1].ToString().Trim());
                }
                Match m2 = Regex.Match(line, p2);
                if (m2.Success)
                {
                    //Console.WriteLine(line);
                    thisb = Convert.ToInt32(m2.Groups[1].ToString().Trim());
                    total += thisb;
                   // Console.WriteLine("Bytes: " + thisb);
                    maxbyte = (thisb > maxbyte) ? thisb : maxbyte;

                }
                else
                {
                    thisb = 0;
                }

            }
            string thisr = pending + "+++" + total + "+++" + maxbyte + "+++\n" + String.Join( "\n",output);
            return thisr;
            }
            else
                return "-1+++-1+++-1+++-1";
        }
        #endregion


        #region processdetail
        public string processDetail (String processlist)
        {
            string detail = "";
            
            char[] psplit = { ',', ';' };
            Hashtable cpuinfo = new Hashtable();
            Hashtable meminfo = new Hashtable();
            Hashtable info = new Hashtable();
            Hashtable count = new Hashtable();
            String[] plist = processlist.Split(psplit);

            string cmd = "ps -o pcpu,rssize,comm,state,pmem,pid,cputime,nice,user -A";

            String[] output = exec.RunCommand(cmd).Split(linesplit);
            /*ps -o pcpu,rssize,comm,state,pmem,pid,cputime,nice,user -A
%CPU  RSS COMMAND          S %MEM   PID     TIME  NI USER
 0.0  220 init             S  0.0     1 00:00:04   0 root
 0.0    0 keventd          S  0.0     2 00:00:00   0 root
 0.0    0 kapm-idled       S  0.0     3 00:00:00   0 root
 0.0    0 ksoftirqd_CPU0   S  0.0     4 00:00:00  19 root
 0.0    0 kswapd           S  0.0     5 00:00:00   0 root
 0.0    0 kreclaimd        S  0.0     6 00:00:00   0 root
 0.0    0 bdflush          S  0.0     7 00:00:00   0 root
 0.0    0 kupdated         S  0.0     8 00:00:00   0 root
 0.0  444 portmap          S  0.1   229 00:00:00   0 bin
 0.0  644 syslogd          S  0.1   248 00:00:00   0 root
 0.0 1024 sshd             S  0.2   250 00:00:04   0 root
 0.0 1040 klogd            S  0.2   255 00:00:00   0 root
 0.0  564 lpd              S  0.1   270 00:00:00   0 root
 0.0    0 khubd            S  0.0   286 00:00:00   0 root
 0.0  508 usbmgr           S  0.1   291 00:00:00   0 root

*/
            if(output.Length > 1)
            {
                string msg = output[1] + "\n";
                string p = @"\s*(\S+)\s+\S+\s+([^\s+\S\s+]+)\s+\S+\s+(\S+)\s+.*";
                for (int i = 1; i < output.Length; i++)
                {
                    string line = output[i];
                    Match m = Regex.Match(line, p);
                    if(m.Success)
                    {
                        string thiscmd = m.Groups[2].ToString().Trim();
                        Double thiscpu = Convert.ToDouble(m.Groups[1].ToString());
                        Double thismem = Convert.ToDouble(m.Groups[3].ToString());
                        int thiscount = 1;
                        if (!(Array.IndexOf(plist, thiscmd) < 0) || processlist.Length == 0)
                        {
                            if (cpuinfo.ContainsKey(thiscmd))
                                thiscpu += Convert.ToDouble(cpuinfo[thiscmd].ToString());
                            if(meminfo.ContainsKey(thiscmd))
                                thismem += Convert.ToDouble(meminfo[thiscmd].ToString());
                            if (count.ContainsKey(thiscmd)) thiscount += Convert.ToInt32(count[thiscmd].ToString());
                            cpuinfo[thiscmd] = thiscpu.ToString("F");
                            meminfo[thiscmd] = thismem.ToString("F");
                            count[thiscmd] = thiscount.ToString();
                            info[thiscmd] += line + "\n";
                        }
                    }
                }

            }
            if(processlist.Length > 0 )
            {
                foreach (string thiscmd in plist)
                {
                    string thiscpu = "-1";
                    string thismem = "-1";
                    string thismsg = "-1";
                    string thiscount = "-1";

                    if (cpuinfo.ContainsKey(thiscmd)) thiscpu = cpuinfo[thiscmd].ToString();
                    if (meminfo.ContainsKey(thiscmd)) thismem = meminfo[thiscmd].ToString();
                    if (count.ContainsKey(thiscmd)) thiscount = count[thiscmd].ToString();
                    if (info.ContainsKey(thiscmd))
                    {
                        thismsg = "\n" + output[0] + "\n" + info[thiscmd].ToString();
                    }
                    detail +=  thiscmd +"++" +thiscount+ "++" + thiscpu + "++" + thismem + "++" + thismsg + ";";
                }
            }
            else
            {
                IDictionaryEnumerator en = info.GetEnumerator();

                while(en.MoveNext())
                {
                    string thiscmd = en.Key.ToString();
                    string thiscpu = "-1";
                    string thismem = "-1";
                    string thismsg = "-1";
                    string thiscount = "-1";

                    if (cpuinfo.ContainsKey(thiscmd)) thiscpu = cpuinfo[thiscmd].ToString();
                    if (meminfo.ContainsKey(thiscmd)) thismem = meminfo[thiscmd].ToString();
                    if (count.ContainsKey(thiscmd)) thiscount = count[thiscmd].ToString();
                    if (info.ContainsKey(thiscmd))
                    {
                        thismsg = "\n" + output[0] + "\n" + info[thiscmd].ToString();
                    }
                    detail += thiscmd + "++" + thiscount + "++" + thiscpu + "++" + thismem + "++" + thismsg + ";";

                }
            }

            return detail;
        }


        #endregion


        #region diskUsage

        public string diskUsage()
        {
            string detail = "";
            string cmd = "df";

            String[] output = exec.RunCommand(cmd).Split(linesplit);
            /*df -k suse
Filesystem           1k-blocks      Used Available Use% Mounted on
/dev/hda3              5653060   4734756    631144  89% /
/dev/hda1                23302      2399     19700  11% /boot
shmfs                   659584         0    659584   0% /dev/shm
            df -k redhat
Filesystem           1K-blocks      Used Available Use% Mounted on
/dev/hda2              1004052    910672     42376  96% /
/dev/hda1               101089      9195     86675  10% /boot
/dev/hda7              9945972   3884144   5556588  42% /home
none                    127460         8    127452   1% /dev/shm
/dev/hda3              7052496   5272860   1421388  79% /usr
/dev/hda5              1004024     75356    877664   8% /var

*/
            string msg = "";
            foreach (string line in output)
            {
                String[] thisdisk = Regex.Split(line, @"\s+");

                if(thisdisk.Length == 6 )
                {
                     if(Regex.Match(thisdisk[0],@"/").Success)
                     {
                         Double thisusage = 100 - ((Convert.ToDouble(thisdisk[3])/Convert.ToDouble(thisdisk[1])) *100 );
                         msg += thisdisk[5] +"," +thisdisk[3] +","+thisdisk[1] +","+thisusage.ToString("F") +";";
                     }

                }
            }
            msg +=  "+++\n" + String.Join("\n",output);
            return msg;

        }

        #endregion


        #region memUtil

        public string memUtil()
        {
            #region /proc/meminfo
            /*cat /proc/meminfo
             * suse
        total:    used:    free:  shared: buffers:  cached:
Mem:  392966144 295325696 97640448        0 34988032 72298496
Swap: 542859264        0 542859264
MemTotal:       383756 kB
MemFree:         95352 kB
MemShared:           0 kB
Buffers:         34168 kB
Cached:          70604 kB
SwapCached:          0 kB
Active:           1532 kB
Inact_dirty:    103240 kB
Inact_clean:         0 kB
Inact_target:        0 kB
HighTotal:           0 kB
HighFree:            0 kB
LowTotal:       383756 kB
LowFree:         95352 kB
SwapTotal:      530136 kB
SwapFree:       530136 kB
             * redhat cat /proc/meminfo
        total:    used:    free:  shared: buffers:  cached:
Mem:  261038080 225120256 35917824        0 61243392 86867968
Swap: 534601728 47353856 487247872
MemTotal:       254920 kB
MemFree:         35076 kB
MemShared:           0 kB
Buffers:         59808 kB
Cached:          72696 kB
SwapCached:      12136 kB
Active:         158152 kB
ActiveAnon:      76432 kB
ActiveCache:     81720 kB
Inact_dirty:      4980 kB
Inact_laundry:   36608 kB
Inact_clean:      3120 kB
Inact_target:    40572 kB
HighTotal:           0 kB
HighFree:            0 kB
LowTotal:       254920 kB
LowFree:         35076 kB
SwapTotal:      522072 kB
SwapFree:       475828 kB
HugePages_Total:     0
HugePages_Free:      0
Hugepagesize:     4096 kB

*/
            #endregion



            //Hashtable msg = new Hashtable();
            string detail = "";
            Double physicalMemorySize = 0;
            Double physicalMemoryUsed = 0;
            Double pagingSpaceSize = 0;
            Double pagingSpaceUsed = 0;
            Double virtualMemorySize = 0;
            Double virtualMemoryUsed = 0;
            Double virtualMemoryKBFree = 0;
            Double physicalMemoryKBFree = 0;
            Double pagingSpaceKBFree = 0;

            string cmd = "cat /proc/meminfo";
            string type = "suse";

            String[] output = exec.RunCommand(cmd).Split(linesplit);

            int no = 0;
            string p1 = @"\s*([^:]+):\s*(\d+) kB";

            foreach (string line in output)
            {
                

                if(no < 3)
                {
                    detail += line + "\n";
                }
                else
                {
                    Match m = Regex.Match(line, p1);

                    if(m.Success)
                    {
                        string thisname = m.Groups[1].ToString().Trim();
                        string thisvalue = m.Groups[2].ToString().Trim();
                        
                        switch(thisname)
                        {
                            case "MemTotal":
                                physicalMemorySize = Convert.ToDouble(thisvalue);
                                detail += line + "\n";
                                break;
                            case "MemFree":
                                physicalMemoryKBFree = Convert.ToDouble(thisvalue);
                                physicalMemoryUsed = physicalMemorySize - Convert.ToDouble(thisvalue);
                                detail += line + "\n";
                                break;
                            case "SwapTotal":
                                pagingSpaceSize = Convert.ToDouble(thisvalue);
                                detail += line + "\n";
                                break;
                            case "SwapFree":
                                    pagingSpaceKBFree =  Convert.ToDouble(thisvalue);
                                    pagingSpaceUsed = pagingSpaceSize - Convert.ToDouble(thisvalue);
                                    detail += line + "\n";
                                break;
                        }
                    }
                }
                no++;

            }
	        virtualMemorySize = physicalMemorySize + pagingSpaceSize;
	        virtualMemoryUsed = physicalMemoryUsed + pagingSpaceUsed;

	        Double virtualMemoryPercentUsed = 100 * virtualMemoryUsed / virtualMemorySize;
	        Double physicalMemoryPercentUsed = 100 * physicalMemoryUsed / physicalMemorySize;
	        Double pagingSpacePercentUsed = 100 * pagingSpaceUsed / pagingSpaceSize;

	        virtualMemoryKBFree = virtualMemorySize - virtualMemoryUsed;

            string msg = virtualMemoryPercentUsed.ToString("F") + "+++";
            msg += virtualMemoryPercentUsed.ToString("F")+ "+++";
            msg += physicalMemoryPercentUsed.ToString("F")+ "+++";
            msg += physicalMemoryKBFree.ToString()+ "+++";
            msg += pagingSpacePercentUsed.ToString("F")+ "+++";
            msg += pagingSpaceKBFree.ToString()+ "+++\n";
            msg += detail;

            return msg;
        }

        #endregion


        #region cpuUtil


        public string cpuUtil()
        {
 
            Hashtable cpu;
            string msg = "";

            cpu = cpufromtop();
            if(cpu == null)
                cpu = cpufromvmstat();

            if(cpu == null)
            {
                msg = "-1+++-1+++-1+++-1+++-1";
                return msg;
            }
            

            msg = cpu["cpuUsage"].ToString() + "+++" + cpu["cpuIDLE"].ToString() + "+++" + cpu["cpuUSER"].ToString() +"+++" + cpu["cpuSYS"].ToString();
            msg += "+++\n" + cpu["detail"].ToString();

            return msg;

        }

        public Hashtable cpufromtop()
        {
            /* redhat  top -i -n1
66 processes: 65 sleeping, 1 running, 0 zombie, 0 stopped
CPU states:  cpu    user    nice  system    irq  softirq  iowait    idle
           total    8.2%    0.0%   15.7%   0.0%     0.0%    0.0%   75.9%
Mem:   254920k av,  218432k used,   36488k free,       0k shrd,   63516k buff
                    156836k actv,   10764k in_d,    2796k in_c
Swap:  522072k av,   46232k used,  475840k free                   67968k cached

  PID USER     PRI  NI  SIZE  RSS SHARE STAT %CPU %MEM   TIME CPU COMMAND
16622 root      20   0  1212 1212   900 R    23.9  0.4   0:00   0 top

             * suse
34 processes: 33 sleeping, 1 running, 0 zombie, 0 stopped
CPU states:  0.0% user,  0.0% system,  0.0% nice, 99.8% idle
Mem:   383756K av,  288500K used,   95256K free,       0K shrd,   34148K buff
Swap:  530136K av,       0K used,  530136K free                   70572K cached

  PID USER     PRI  NI  SIZE  RSS SHARE STAT %CPU %MEM   TIME COMMAND
 2734 root      17   0   912  908   728 R     0.0  0.2   0:00 top


*/
            Hashtable msg = new Hashtable();
            string detail = "";
            Double user = 0;
            Double system = 0;
            Double nice = 0;
            Double idle = 0;

            string cmd = "top -n 1";
            string type = "suse";
            
            String[] output = exec.RunCommand(cmd).Split(linesplit);

            if(output.Length <4 ) return null;

            if(Regex.Match(output[2],@".*?cpu\s+user\s+.*").Success) type = "redhat";
            for(int i = 0 ; i< output.Length ; i++)
            {
                string line = output[i];

                switch(type)
                {
                    case "suse":
                        //CPU states:  0.0% user,  0.0% system,  0.0% nice, 99.8% idle
                        string susep = @"CPU states:\s*([^%]+)% \S+,\s*([^%]+)% \S+,\s*([^%]+)% \S+,\s*([^%]+)% \S+\s*";
                            Match susem = Regex.Match(line, susep);
                            if(susem.Success)
                            {
                                detail += line;
                                user = Convert.ToDouble(susem.Groups[1].ToString());
                                system = Convert.ToDouble(susem.Groups[2].ToString());
                                nice = Convert.ToDouble(susem.Groups[3].ToString());
                                idle = Convert.ToDouble(susem.Groups[4].ToString());
                                i = output.Length; // exit;
                            }
                        break;

                    case "redhat":
                        //CPU states:  cpu    user    nice  system    irq  softirq  iowait    idle
                        if(Regex.Match(line, @"\s*CPU statues:.*").Success)
                            detail += line +"\n";
                        //total    8.2%    0.0%   15.7%   0.0%     0.0%    0.0%   75.9%
                        string redhatp = @"\s*total\s*([^%]+)%\s*([^%]+)%\s*([^%]+)%\s*([^%]+)%\s*([^%]+)%\s*([^%]+)%\s*([^%]+)%";
                        Match redhatm = Regex.Match(line,redhatp);
                        if(redhatm.Success)
                        {
                            detail += line;
                            user = Convert.ToDouble(redhatm.Groups[1].ToString());
                            nice = Convert.ToDouble(redhatm.Groups[2].ToString());
                            system = Convert.ToDouble(redhatm.Groups[3].ToString());
                            idle = Convert.ToDouble(redhatm.Groups[7].ToString());
                            i = output.Length; //exit;
                        }

                        break;
                }
                
                
            }

            Double cpuUsage = 100 - idle;

            msg.Add("cpuUsage", cpuUsage.ToString("F"));
            msg.Add("cpuIDLE", idle.ToString("F"));
            msg.Add("cpuUSER", user.ToString("F"));
            msg.Add("cpuSYS", system.ToString("F"));
            msg.Add("detail",detail);
            return msg;
        }

        public Hashtable cpufromvmstat()
        {
                      
            string detail = "";
            string cmd = "vmstat 1 5";
            //string ps = "ps -o pcpu,psr,comm -A";

            String[] output = exec.RunCommand(cmd).Split(linesplit);

            if (output.Length < 3) return null;
            //String[] psout = exec.RunCommand(ps).Split(linesplit);

            /*suse  vmstat 1 5
   procs                      memory    swap          io     system         cpu
 r  b  w   swpd   free   buff  cache  si  so    bi    bo   in    cs  us  sy  id
 1  0  0      0  95376  34148  70564   0   0     5     2  102     9   0   0 100
 0  0  0      0  95376  34148  70564   0   0     0     0  104    10   0   0 100
 0  0  0      0  95376  34148  70564   0   0     0     0  104     7   1   0  99
 0  0  0      0  95376  34148  70564   0   0     0     0  104     9   0   1  99
 0  0  0      0  95376  34148  70564   0   0     0     0  104     9   1   0  99
  redhat          
procs                      memory      swap          io     system         cpu
 r  b   swpd   free   buff  cache   si   so    bi    bo   in    cs us sy id wa
 0  0  46232  35000  63380  69408    6    3    28    13   37    24  0 13 24 21
 0  0  46232  35000  63380  69408    0    0     0     0  106   136  0  2 98  0
 0  0  46232  35000  63388  69408    0    0     0   108  118   153  0  1 99  0
 0  0  46232  35000  63388  69408    0    0     0     0  105   139  0  1 99  0
 0  0  46232  35000  63388  69408    0    0     0     0  113   139  0  1 99  0

             */
            int count = 0;
            int us=0, sy=0, id=0;
            string type = "suse";

            detail += output[0] + "\n" + output[1] + "\n";

            if (Regex.Match(output[1], @".*sy\s+id\s+wa\s*").Success)
            {
                //redhat
                //remove  0  0  46232  35000  63380  69408    6    3    28    13   37    24  0 13 24 21
                for(int i = 3; i< output.Length; i++)
                {

                    string line = output[i];
                    

                    string value = line.Trim();
                    string[] thisvalue = Regex.Split(value, @"\s+");
                    if(thisvalue.Length == 16)
                    {
                        detail += line + "\n";
                        count++;
                        us += Convert.ToInt32(thisvalue[12].ToString());
                        sy += Convert.ToInt32(thisvalue[13].ToString());
                        id += Convert.ToInt32(thisvalue[14].ToString());
                    }

                }
            }
            else if (Regex.Match(output[1], @".*sy\s+id\s*").Success)
            {
                //suse
                for (int i = 2; i < output.Length; i++)
                {
                    string line = output[i];
                    string value = line.Trim();
                    string[] thisvalue = Regex.Split(value, @"\s+");
                    if(thisvalue.Length == 16)
                    {
                        detail += line + "\n";
                        count++;
                        us += Convert.ToInt32(thisvalue[13].ToString());
                        sy += Convert.ToInt32(thisvalue[14].ToString());
                        id += Convert.ToInt32(thisvalue[15].ToString());
                    }
                }
            }
            
            float cpuIDLE = id / count;
            float cpuUSER = us / count;
            float cpuSYS = sy / count;
            float cpuUsage = 100 - cpuIDLE;

            Hashtable msg = new Hashtable();

            msg.Add("cpuUsage", cpuUsage.ToString("F"));
            msg.Add("cpuIDLE", cpuIDLE.ToString("F"));
            msg.Add("cpuUSER", cpuUSER.ToString("F"));
            msg.Add("cpuSYS", cpuSYS.ToString("F"));
            msg.Add("detail",detail);
            return msg;
        }
        #endregion

    }
} 
     