using System;
using System.Collections.Generic;
using System.Text;
using System.IO;
using System.Text.RegularExpressions;
using System.Collections;

namespace Test
{
    class Program
    {
        static void Main(string[] args)
        {
           FsSSHCOM.SSHCOM ssh = new FsSSHCOM.SSHCOM();
            
            ssh.host = "10.0.0.34";
            ssh.user = "root";
            ssh.pass = "123456";
            
            //
            //ssh.host = "10.0.0.3";
            //ssh.user = "slowhand";
            //ssh.pass = "zj6vu.4";
            
            
            ssh.os = "bsd";

            ssh.connect();


            if (ssh.err.Length == 0)
            {
                if (ssh.connected)
                {

                     string d  = ssh.discovery;
                    Console.WriteLine("Discovery: " + d);
                    //string path = @"C:\" + ssh.host + ".xml";
                    // create a write stream
                   // FileStream fs = new FileStream(path, FileMode.OpenOrCreate, FileAccess.ReadWrite);
                    // write to the stream
                    //AddText(fs, d);

                    /*                    
                    Console.WriteLine("CpuUtil: " + ssh.cpuUtil);
                    Console.WriteLine("Press Enter to Continuse...");
                    //Console.ReadLine();
                    Console.WriteLine("MemUtil: " + ssh.memUtil);
                    Console.WriteLine("Press Enter to Continuse...");
                    //Console.ReadLine();
                    Console.WriteLine("diskUsage: " + ssh.diskUsage);
                    Console.WriteLine("Press Enter to Continuse...");
                    //Console.ReadLine();
                    Console.WriteLine("Process: " + ssh.processDetail(""));
                    Console.WriteLine("Press Enter to Continuse...");
                    //Console.ReadLine();
                    Console.WriteLine("call log and save.");
                    Console.WriteLine(ssh.logandsavefile(@"/var/log/messages", @"C:\temp", "299"));
                    Console.WriteLine("Press Enter to Continuse...");
                    Console.ReadLine();
                     * /
                     */
                    Console.WriteLine("Mailq: " + ssh.mailq);
                    Console.WriteLine("Press Enter to Continuse...");

  /*
                    char[] linesplit = { '\n' };

                    string[] mailq = ssh.runCmd("cat mailq2").Split(linesplit);
                    
                    string p1 = @".*\((\d+) request.*\).*";
                    string p2 = @".*?\s+(\d+)\s+\w+.*<.*";
                    int total = 0;
                    int thisb = 0;
                    int maxbyte = 0;
                    int pending = 0;
                    string detail = "";
                    foreach (string line in mailq)
                    {
                        detail += line +"\n";

                        Match m = Regex.Match(line, p1);
                        if (m.Success)
                        {
                            pending = Convert.ToInt32( m.Groups[1].ToString().Trim());
                        }
                        Match m2 = Regex.Match(line, p2);
                        if (m2.Success)
                        {
                            Console.WriteLine(line);
                            thisb = Convert.ToInt32(m2.Groups[1].ToString().Trim());
                            total += thisb;
                            Console.WriteLine("Bytes: " + thisb);
                            maxbyte = (thisb > maxbyte) ? thisb : maxbyte;

                        }
                        else
                        {
                            thisb = 0;
                        }
                  
                    }

                    Console.WriteLine("Pending:" + pending);
                    Console.WriteLine("Total bytes: " + total);
                    Console.WriteLine("Max bytes: " + maxbyte);
                    //Console.WriteLine("Detail: " + detail);
                   //    Console.WriteLine("mailq" + mailq);
                    Console.ReadLine();
                    */
                    
                    
                }
                else
                {
                    Console.WriteLine("Error:\n" + ssh.err);
                    Console.WriteLine("Press Enter to Continuse...");
                    Console.ReadLine();
                }
            }
            else
            {
                Console.WriteLine("Press Enter to Continuse...");
                Console.WriteLine("Error: \n " + ssh.err);
            }
            ssh.disconnect();

            ssh = null;
            
            Console.WriteLine("Press Enter to Exist...");
            Console.ReadLine();
        }

        private static void AddText(FileStream fs, string value)
        {
            byte[] info = new UTF8Encoding(true).GetBytes(value);
            fs.Write(info, 0, info.Length);
        }

    }
}
