using System;
using System.Collections.Generic;
using System.Text;
using System.Collections;
using System.Text.RegularExpressions;
using Tamir.SharpSsh;


namespace FsSSHCOM
{
    class CMemory
    {
        SshExec this_exec;
        private char[] linesplit = { '\n' };
        public CMemory(){}

        public string disc_memory(SshExec exec, string myOS)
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
            int physical = 0;
            //MemTotal:       383756 kB
            physical =Convert.ToInt32( Regex.Replace(this.this_exec.RunCommand("sysctl hw.realmem"), @".*?:\s+(\d+)", "$1")) / 1000;

            xml_doc += "      <BSD_MEMORYFOLDER INST_NAME=\"Memory\">\n";
            xml_doc += "        <BSD_PHYSICALMEMORYOBJ INST_NAME=\"Physical Memory\"";
            xml_doc += " DETAIL1=\"" + physical + "\"";
            xml_doc += "/>\n";

            /*
             *  cat /proc/swaps
Filename                        Type            Size    Used    Priority
/dev/hda2                       partition       530136  0       42
             * 		
             * swaps_info	= "Filename\t\t\tType\t\tSize\tUsed\tPriority\n/dev/hda2                       partition\t530136\t0\t42\n"	string

             * */
            string[] swaps_info = this.this_exec.RunCommand("swapinfo").Split(linesplit);
            string swap_pattern = @"(.*?)\s+(\d+)\s+.*";
            

                xml_doc += "        <BSD_SWAPFOLDER INST_NAME=\"Swap\">\n";

                foreach (string line in swaps_info)
                {
                    Match m = Regex.Match(line, swap_pattern);
                    if (m.Success)
                    {
                        string thisname = m.Groups[1].ToString().Trim();
                        string thisvalue = m.Groups[2].ToString().Trim();

                        if (thisname != "Device")
                        {
                            xml_doc += "          <BSD_SWAPOBJ INST_NAME=\"" + thisname + "\"";
                            xml_doc += " DETAIL1=\"" + thisvalue + "\"";
                            xml_doc += "/>\n";
                        }                    
                    }

                    

                }
                xml_doc += "        </BSD_SWAPFOLDER>\n";
            xml_doc += "      </BSD_MEMORYFOLDER>\n";

            return xml_doc;

        }

        public string disc_linux()
        {
            string xml_doc = "";
            int physical = 0;
            //MemTotal:       383756 kB
            string physical_memory = this.this_exec.RunCommand("cat /proc/meminfo | grep \"MemTotal:\"");

            string pmp = @"(\w+)\s*:\s*(\d+) kB\n";
            Match pm = Regex.Match(physical_memory, pmp);

            if (pm.Success)
            {

                physical = Convert.ToInt32(pm.Groups[2].ToString()) / 1000; //kb-> Mb
            }

            xml_doc += "      <LINUX_MEMORYFOLDER INST_NAME=\"Memory\">\n";
            xml_doc += "        <LINUX_PHYSICALMEMORYOBJ INST_NAME=\"Physical Memory\"";
            xml_doc += " DETAIL1=\"" + physical + "\"";
            xml_doc += "/>\n";

            /*
             *  cat /proc/swaps
Filename                        Type            Size    Used    Priority
/dev/hda2                       partition       530136  0       42
             * 		
             * swaps_info	= "Filename\t\t\tType\t\tSize\tUsed\tPriority\n/dev/hda2                       partition\t530136\t0\t42\n"	string

             * */
            string swaps_info = this.this_exec.RunCommand("cat /proc/swaps");

            string swap_pattern = @"\s*(\S+)[^\S]+\S+[^\S]+(\S+).*?\n";
            MatchCollection mcoll = Regex.Matches(swaps_info, swap_pattern);


            if (mcoll.Count > 1)
            {
                xml_doc += "        <LINUX_SWAPFOLDER INST_NAME=\"Swap\">\n";

                foreach (Match m in mcoll)
                {
                    string thisname = m.Groups[1].ToString().Trim();
                    string thisvalue = m.Groups[2].ToString().Trim();

                    if (thisname != "Filename")
                    {
                        xml_doc += "          <LINUX_SWAPOBJ INST_NAME=\"" + thisname + "\"";
                        xml_doc += " DETAIL1=\"" + thisvalue + "\"";
                        xml_doc += "/>\n";
                    }

                }
                xml_doc += "        </LINUX_SWAPFOLDER>\n";
            }
            xml_doc += "      </LINUX_MEMORYFOLDER>\n";

            return xml_doc;

        }
    }
}
