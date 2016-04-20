using System;
using System.Collections.Generic;
using System.Text;
using System.Collections;
using System.Text.RegularExpressions;
using Tamir.SharpSsh;


namespace FsSSHCOM
{
    class Ccpuinfo
    {
        string this_vendor_id;
        string this_model;
        string this_speed;
        string this_cache;
        string this_cpuid;
        SshExec this_exec;

        public Ccpuinfo()
        {

        }
        public string cpuid
        {
            get { return this.this_cpuid; }
            set { this.this_cpuid = value;}
        }

        public string vendor_id
        {
            get {
                return this.this_vendor_id;
            }
            set
            {
                this.this_vendor_id = value;
            }
        }
        public string model
        {
            get
            {
                return this.this_model;
            }
            set
            {
                this.this_model = value;
            }
        }
        public string speed
        {
            get
            {
                return this.this_speed;
            }
            set
            {
                this.this_speed = value;
            }
        }
        public string cache
        {
            get
            {
                return this.this_cache;
            }
            set
            {
                this.this_cache = value;
            }
        }


        public string disc_cpu(SshExec exec, string myOS)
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
            /*
               * freebsd http://www.cyberciti.biz/faq/howto-find-out-freebsd-cpuinfo/
               * FREEBSD54# dmesg|grep -i CPU
                  CPU: Intel Pentium III (668.18-MHz 686-class CPU)
                  cpu0: <ACPI CPU> on acpi0
                  acpi_throttle0: <ACPI CPU Throttling> on cpu0
                  CPU: Intel Pentium III (668.18-MHz 686-class CPU)
                  cpu0: <ACPI CPU> on acpi0
                  acpi_throttle0: <ACPI CPU Throttling> on cpu0
               * sample 2
              CPU: Dual Core AMD Opteron(tm) Processor 170 (1999.08-MHz 686-class CPU)
                  FreeBSD/SMP: Multiprocessor System Detected: 2 CPUs
                   cpu0 (BSP): APIC ID:  0
                   cpu1 (AP): APIC ID:  1
                  cpu0:  on acpi0
                  acpi_throttle0:  on cpu0
                  cpu1:  on acpi0
                  acpi_throttle1:  on cpu1
                  SMP: AP CPU #1 Launched!
               * 
               * */
            string xml_doc = "";

            string cpuinfo = this.this_exec.RunCommand("cat /proc/cpuinfo");
            string cpu_pattern = @"\s*([^:]+):\s*(.*?)\n";
            MatchCollection mcoll = Regex.Matches(cpuinfo, cpu_pattern);
            int numCpu =Convert.ToInt32( Regex.Replace(this.this_exec.RunCommand("sysctl hw.ncpu"), @".*?:\s+(\d+)", "$1") );

            ArrayList cpu = new ArrayList();
            if (mcoll.Count > 1)
            {
                Ccpuinfo thiscpu = new Ccpuinfo();

                foreach (Match m in mcoll)
                {
                    string thisname = m.Groups[1].ToString().Trim();
                    string thisvalue = m.Groups[2].ToString().Trim();

                    if (thisname == "processor")
                    {
                        if (thiscpu.cpuid != null)
                        {
                            cpu.Add(thiscpu);
                            thiscpu = new Ccpuinfo();
                        }
                        thiscpu.cpuid = "cpu " + thisvalue;
                    }
                    if (thisname == "vendor_id")
                    {
                        thiscpu.vendor_id = thisvalue;
                    }
                    if (thisname == "model name")
                    {
                        thiscpu.model = thisvalue;
                    }
                    if (thisname == "cpu MHz")
                    {
                        thiscpu.speed = thisvalue;
                    }
                    if (thisname == "cache size")
                    {
                        thiscpu.cache = thisvalue;
                    }
                }
                cpu.Add(thiscpu); // add last cpuinfo.
            }


            xml_doc += "      <BSD_CPUFOLDER INST_NAME=\"CPU\">\n";


            foreach (Ccpuinfo thisinfo in cpu)
            {
                xml_doc += "        <BSD_CPUOBJ INST_NAME=\"" + thisinfo.cpuid + "\" ";
                xml_doc += " DETAIL1=\"" + thisinfo.vendor_id + "\"";
                xml_doc += " DETAIL2=\"" + thisinfo.model + "\"";
                xml_doc += " DETAIL3=\"" + thisinfo.speed + "\"";
                xml_doc += " DETAIL4=\"" + thisinfo.cache + "\"";
                xml_doc += " DETAIL5=\"N/A\"";
                xml_doc += "/>\n";
            }


            xml_doc += "      </BSD_CPUFOLDER>\n";

            return xml_doc;
        }
        public string disc_linux()
        {
            /*
              * redhat
                 processor       : 0
                 vendor_id       : GenuineIntel
                 cpu family      : 6
                 model           : 5
                 model name      : Pentium II (Deschutes)
                 stepping        : 2
                 cpu MHz         : 398.273
                 cache size      : 512 KB
                 fdiv_bug        : no
                 hlt_bug         : no
                 f00f_bug        : no
                 coma_bug        : no
                 fpu             : yes
                 fpu_exception   : yes
                 cpuid level     : 2
                 wp              : yes
                 flags           : fpu vme de pse tsc msr pae mce cx8 sep mtrr pge mca cmov pat pse36 mmx fxsr
                 bogomips        : 794.62
              * suse
                 processor       : 0
                 vendor_id       : GenuineIntel
                 cpu family      : 6
                 model           : 7
                 model name      : Pentium III (Katmai)
                 stepping        : 3
                 cpu MHz         : 547.631
                 cache size      : 512 KB
                 fdiv_bug        : no
                 hlt_bug         : no
                 f00f_bug        : no
                 coma_bug        : no
                 fpu             : yes
                 fpu_exception   : yes
                 cpuid level     : 2
                 wp              : yes
                 flags           : fpu vme de pse tsc msr pae mce cx8 sep mtrr pge mca cmov pat pse36 mmx fxsr sse
                 bogomips        : 1091.17
              * 
              * */
            string xml_doc= "";

            string cpuinfo = this.this_exec.RunCommand("cat /proc/cpuinfo");
            string cpu_pattern = @"\s*([^:]+):\s*(.*?)\n";
            MatchCollection mcoll = Regex.Matches(cpuinfo, cpu_pattern);


            ArrayList cpu = new ArrayList();
            if (mcoll.Count > 1)
            {
                Ccpuinfo thiscpu = new Ccpuinfo();

                foreach (Match m in mcoll)
                {
                    string thisname = m.Groups[1].ToString().Trim();
                    string thisvalue = m.Groups[2].ToString().Trim();

                    if (thisname == "processor")
                    {
                        if (thiscpu.cpuid != null)
                        {
                            cpu.Add(thiscpu);
                            thiscpu = new Ccpuinfo();
                        }
                        thiscpu.cpuid = "cpu " + thisvalue;
                    }
                    if (thisname == "vendor_id")
                    {
                        thiscpu.vendor_id = thisvalue;
                    }
                    if (thisname == "model name")
                    {
                        thiscpu.model = thisvalue;
                    }
                    if (thisname == "cpu MHz")
                    {
                        thiscpu.speed = thisvalue;
                    }
                    if (thisname == "cache size")
                    {
                        thiscpu.cache = thisvalue;
                    }
                }
                cpu.Add(thiscpu); // add last cpuinfo.
            }


            xml_doc += "      <LINUX_CPUFOLDER INST_NAME=\"CPU\">\n";


            foreach (Ccpuinfo thisinfo in cpu)
            {
                xml_doc += "        <LINUX_CPUOBJ INST_NAME=\"" + thisinfo.cpuid + "\" ";
                xml_doc += " DETAIL1=\"" + thisinfo.vendor_id + "\"";
                xml_doc += " DETAIL2=\"" + thisinfo.model + "\"";
                xml_doc += " DETAIL3=\"" + thisinfo.speed + "\"";
                xml_doc += " DETAIL4=\"" + thisinfo.cache + "\"";
                xml_doc += " DETAIL5=\"N/A\"";
                xml_doc += "/>\n";
            }


            xml_doc += "      </LINUX_CPUFOLDER>\n";

            return xml_doc;
        }
    }
}
