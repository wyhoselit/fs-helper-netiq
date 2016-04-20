using System;
using System.Collections.Generic;
using System.Text;
using System.Collections;
using System.Text.RegularExpressions;
using Tamir.SharpSsh;


namespace FsSSHCOM
{
    class CNetwork
    {
        string this_name = "N/A";
        string this_type = "N/A";
        string this_ip = "N/A";
        string this_mask = "N/A";
        string this_mac = "N/A";
        SshExec this_exec;

        public CNetwork(){}

        public string Name{
            get { return this_name; }
            set { this_name = value; }
        }
        public string Type
        {
            get { return this_type; }
            set { this_type = value; }
        }
        public string IP
        {
            get { return this_ip; }
            set { this_ip = value; }
        }
        public string Mask
        {
            get { return this_mask; }
            set { this_mask = value; }
        }

        public string MAC
        {
            get { return this_mac; }
            set { this_mac = value; }
        }
        
        public string disc_network(SshExec exec, string myOS)
        {
            this.this_exec = exec;

            string xmldoc;
            switch (myOS)
            {
                case "linux":
                    xmldoc = disc_linux();
                    break;
                case "bsd":
                    xmldoc = disc_bsd();
                    break;

                default:
                    return "Not Support OS";
                    break;
            }


            return xmldoc;

        }

        public string disc_bsd()
        {
            string xml_doc = "";

            //interface, name, type, ip, submask, mac
            char[] linesplit = { '\n' };

            String[] ipconfig = this.this_exec.RunCommand("/sbin/ifconfig").Split(linesplit);
            /*/sbin/ifconfig
eth0      Link encap:Ethernet  HWaddr 00:06:29:70:95:32
          inet addr:10.0.0.3  Bcast:10.255.255.255  Mask:255.0.0.0
          UP BROADCAST RUNNING MULTICAST  MTU:1500  Metric:1
          RX packets:93114657 errors:0 dropped:0 overruns:0 frame:0
          TX packets:47411556 errors:0 dropped:0 overruns:0 carrier:0
          collisions:0 txqueuelen:1000
          RX bytes:3840149182 (3662.2 Mb)  TX bytes:478411092 (456.2 Mb)
          Interrupt:11 Base address:0x7c60 Memory:f3eff000-f3eff038

lo        Link encap:Local Loopback
          inet addr:127.0.0.1  Mask:255.0.0.0
          UP LOOPBACK RUNNING  MTU:16436  Metric:1
          RX packets:2258570 errors:0 dropped:0 overruns:0 frame:0
          TX packets:2258570 errors:0 dropped:0 overruns:0 carrier:0
          collisions:0 txqueuelen:0
          RX bytes:246468443 (235.0 Mb)  TX bytes:246468443 (235.0 Mb)
*/
            ArrayList nic = new ArrayList();
            CNetwork thisnic = new CNetwork();
            foreach (string nicInfo in ipconfig)
            {
                string p1 = @"^(\S+)\s+Link encap:([^H]+)($|\s+HWaddr\s+(\S+))";
                Match m1 = Regex.Match(nicInfo, p1);

                if (m1.Success)
                {

                    if (thisnic.Name != "N/A") nic.Add(thisnic); //from second.
                    thisnic = new CNetwork();
                    thisnic.Name = m1.Groups[1].ToString();
                    thisnic.Type = m1.Groups[2].ToString().Trim();
                    thisnic.MAC = m1.Groups[4].ToString();
                }
                string p2 = @"inet addr:(\S+).*Mask:(\S+)";
                Match m2 = Regex.Match(nicInfo, p2);
                if (m2.Success)
                {
                    thisnic.IP = m2.Groups[1].ToString();
                    thisnic.Mask = m2.Groups[2].ToString();
                }

            }
            //for last one.
            nic.Add(thisnic);

            xml_doc += "      <BSD_NETWORKFOLDER INST_NAME=\"Network\">\n";
            xml_doc += "        <BSD_INTERFACEFOLDER INST_NAME=\"Interface\">\n";

            foreach (CNetwork thisinfo in nic)
            {
                xml_doc += "          <BSD_INTERFACEOBJ INST_NAME=\"" + thisinfo.Name + "\"";
                xml_doc += " DETAIL1=\"" + thisinfo.Type + "\"";
                xml_doc += " DETAIL2=\"" + thisinfo.IP + "\"";
                xml_doc += " DETAIL3=\"" + thisinfo.Mask + "\"";
                xml_doc += " DETAIL4=\"" + thisinfo.MAC + "\"";
                xml_doc += "/>\n";
            }
            xml_doc += "        </BSD_INTERFACEFOLDER>\n";
            xml_doc += "      </BSD_NETWORKFOLDER>\n";

            return xml_doc;
        }


        public string disc_linux()
        {
            string xml_doc = "";

            //interface, name, type, ip, submask, mac
            char[] linesplit = { '\n' };

            String[] ipconfig = this.this_exec.RunCommand("/sbin/ifconfig").Split(linesplit);
            /*/sbin/ifconfig
eth0      Link encap:Ethernet  HWaddr 00:06:29:70:95:32
          inet addr:10.0.0.3  Bcast:10.255.255.255  Mask:255.0.0.0
          UP BROADCAST RUNNING MULTICAST  MTU:1500  Metric:1
          RX packets:93114657 errors:0 dropped:0 overruns:0 frame:0
          TX packets:47411556 errors:0 dropped:0 overruns:0 carrier:0
          collisions:0 txqueuelen:1000
          RX bytes:3840149182 (3662.2 Mb)  TX bytes:478411092 (456.2 Mb)
          Interrupt:11 Base address:0x7c60 Memory:f3eff000-f3eff038

lo        Link encap:Local Loopback
          inet addr:127.0.0.1  Mask:255.0.0.0
          UP LOOPBACK RUNNING  MTU:16436  Metric:1
          RX packets:2258570 errors:0 dropped:0 overruns:0 frame:0
          TX packets:2258570 errors:0 dropped:0 overruns:0 carrier:0
          collisions:0 txqueuelen:0
          RX bytes:246468443 (235.0 Mb)  TX bytes:246468443 (235.0 Mb)
*/
            ArrayList nic = new ArrayList();
            CNetwork thisnic = new CNetwork();
            foreach(string nicInfo in ipconfig)
            {
                string p1 = @"^(\S+)\s+Link encap:([^H]+)($|\s+HWaddr\s+(\S+))";
                Match m1 = Regex.Match(nicInfo,p1);
                
                if(m1.Success)
                {
                    
                    if (thisnic.Name != "N/A") nic.Add(thisnic); //from second.
                    thisnic = new CNetwork();
                    thisnic.Name = m1.Groups[1].ToString();
                    thisnic.Type = m1.Groups[2].ToString().Trim();
                    thisnic.MAC = m1.Groups[4].ToString();
                }
                string p2 = @"inet addr:(\S+).*Mask:(\S+)";
                Match m2 = Regex.Match(nicInfo, p2);
                if(m2.Success)
                {
                    thisnic.IP = m2.Groups[1].ToString();
                    thisnic.Mask = m2.Groups[2].ToString();
                }

            }
            //for last one.
            nic.Add(thisnic);

           xml_doc += "      <LINUX_NETWORKFOLDER INST_NAME=\"Network\">\n";
           xml_doc += "        <LINUX_INTERFACEFOLDER INST_NAME=\"Interface\">\n";

            foreach(CNetwork thisinfo in nic)
            {
                xml_doc += "          <LINUX_INTERFACEOBJ INST_NAME=\"" + thisinfo.Name + "\"";
                xml_doc += " DETAIL1=\"" + thisinfo.Type + "\"";
                xml_doc += " DETAIL2=\"" + thisinfo.IP + "\"";
                xml_doc += " DETAIL3=\"" + thisinfo.Mask + "\"";
                xml_doc += " DETAIL4=\"" + thisinfo.MAC + "\"";
                xml_doc += "/>\n";
           }
           xml_doc += "        </LINUX_INTERFACEFOLDER>\n";
           xml_doc += "      </LINUX_NETWORKFOLDER>\n";

           return xml_doc;
        }

    }
}
