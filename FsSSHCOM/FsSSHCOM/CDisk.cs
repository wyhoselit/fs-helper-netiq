using System;
using System.Collections.Generic;
using System.Text;
using System.Collections;
using System.Text.RegularExpressions;
using Tamir.SharpSsh;


namespace FsSSHCOM
{
    class CDisk
    {
        SshExec this_exec;

        public CDisk(){}


        public string disc_disk(SshExec exec, string myOS)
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
             * cat /proc/partitions | tail +3l | awk '{print $4}'
            hda
            hda1
            hda2
            hda3
            hda4
            hda5
            hda6
            hda7
            */
            string xml_doc = "";
            char[] linesplit = { '\n' };

            string lx = this.this_exec.RunCommand("cat /proc/partitions | tail +3l | awk '{print $4}'");

            string p = @"(.*?)\n";
            MatchCollection mcoll = Regex.Matches(lx, p);

            ArrayList actual_disks = new ArrayList();
            int scsicount = 0;
            if (mcoll.Count > 1)
            {
                foreach (Match m in mcoll)
                {
                    string thisname = m.Groups[1].ToString().Trim();

                    if (Regex.Match(thisname, @"^hd").Success)
                    {
                        string thisdriver = this.this_exec.RunCommand("cat /proc/ide/" + thisname + "/driver");
                        if (!(Regex.Match(thisdriver, @"ide-cdrom").Success || Regex.Match(thisdriver, @"No such file").Success || thisdriver.Length == 0))
                        {
                            scsicount++;
                            actual_disks.Add(thisname);
                        }
                    }
                    else if (Regex.Match(thisname, @"^dm-").Success)
                    {

                    }
                    else
                    {
                        actual_disks.Add(thisname);
                    }

                }
            }

            ArrayList pdisk = new ArrayList();

            foreach (string thisname in actual_disks)
            {
                CPhysicalDisk thispdisk = new CPhysicalDisk();
                thispdisk.Name = thisname;
                thispdisk.Model = "N/A";
                if (Regex.Match(thisname, @"^sd").Success)
                {
                    String[] scsi_out = this.this_exec.RunCommand("cat /proc/scsi/scsi").Split(linesplit);

                    string sp = @"Vendor:\s+(.*)\s+Model:\s+(.*)\s+Rev:\s+(.*)\s*$";

                    Match m = Regex.Match(scsi_out[scsicount * 3 + 2], sp);

                    if (m.Success)
                        thispdisk.Model = m.Groups[2].ToString();
                    else
                        thispdisk.Model = "scsi";

                }
                else if (Regex.Match(thisname, @"ida").Success)
                {
                    thispdisk.Model = "raid";
                }
                else if (Regex.Match(thisname, @"cciss").Success)
                {
                    thispdisk.Model = "Compaq Smart Array controller";
                }
                else
                {
                    //get from ide model
                    string model_file = "/proc/ide/" + thisname + "/model";
                    string idemodel = this.this_exec.RunCommand("cat " + model_file);

                    if (!Regex.Match(idemodel, "No such file").Success)
                    {
                        thispdisk.Model = idemodel.Replace("\n", "");
                    }

                }
                /*
                 suse
Disk /dev/hda: 255 heads, 63 sectors, 784 cylinders
Units = cylinders of 16065 * 512 bytes

   Device Boot    Start       End    Blocks   Id  System
/dev/hda1   *         1         3     24066   83  Linux
/dev/hda2             4        69    530145   82  Linux swap
/dev/hda3            70       784   5743237+  83  Linux
                redhat

Disk /dev/hda: 20.4 GB, 20416757760 bytes
255 heads, 63 sectors/track, 2482 cylinders
Units = cylinders of 16065 * 512 = 8225280 bytes

   Device Boot    Start       End    Blocks   Id  System
/dev/hda1   *         1        13    104391   83  Linux
/dev/hda2            14       140   1020127+  83  Linux
/dev/hda3           141      1032   7164990   83  Linux
/dev/hda4          1033      2482  11647125    f  Win95 Ext'd (LBA)
/dev/hda5          1033      1159   1020096   83  Linux
/dev/hda6          1160      1224    522081   82  Linux swap
/dev/hda7          1225      2482  10104853+  83  Linux
                 */

                string fdsk_pattern = @".*?: (\d+)\s+heads,\s+(\d+)\s+sectors(|\/track),\s+(\d+)\s+cylinders\n";
                string fdisk_output = this.this_exec.RunCommand("/sbin/fdisk -l /dev/" + thisname);

                Match fdiskm = Regex.Match(fdisk_output, fdsk_pattern);
                if (fdiskm.Success)
                {
                    thispdisk.Head = fdiskm.Groups[1].ToString();
                    thispdisk.Sector = fdiskm.Groups[2].ToString();
                    thispdisk.Cylinder = fdiskm.Groups[4].ToString();
                    thispdisk.PSize = Convert.ToInt32(thispdisk.Cylinder) * Convert.ToInt32(thispdisk.Head) * Convert.ToInt32(thispdisk.Sector) / 2;

                }
                else
                {
                    //may be redhat
                    fdsk_pattern = @"\n(\d+)\s+heads,\s+(\d+)\s+sectors(|\/track),\s+(\d+)\s+cylinders\n";

                    fdiskm = Regex.Match(fdisk_output, fdsk_pattern);
                    if (fdiskm.Success)
                    {
                        thispdisk.Head = fdiskm.Groups[1].ToString();
                        thispdisk.Sector = fdiskm.Groups[2].ToString();
                        thispdisk.Cylinder = fdiskm.Groups[4].ToString();
                        thispdisk.PSize = Convert.ToInt32(thispdisk.Cylinder) * Convert.ToInt32(thispdisk.Head) * Convert.ToInt32(thispdisk.Sector) / 2;

                    }
                }

                pdisk.Add(thispdisk);
            }

            /*df -T
Filesystem    Type   1k-blocks      Used Available Use% Mounted on
/dev/hda3     ext2     5653060   4734660    631240  89% /
/dev/hda1     ext2       23302      2399     19700  11% /boot
shmfs          shm      659080         0    659080   0% /dev/shm
*/
            ArrayList ldisk = new ArrayList();

            String[] dfOutput = this.this_exec.RunCommand("df -T | awk 'NF < 2 { printf $0; next } { print }' ").Split(linesplit);
            foreach (string line in dfOutput)
            {
                string lp = @"^(\/\S+)\s+(\S+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)%\s+(\/\S*)\s*$";
                Match lm = Regex.Match(line, lp);

                if (lm.Success)
                {
                    CLogicalDisk thisldisk = new CLogicalDisk();

                    thisldisk.Name = lm.Groups[7].ToString();
                    thisldisk.Mountpt = lm.Groups[1].ToString();
                    thisldisk.Fsys = lm.Groups[2].ToString();
                    thisldisk.Size = lm.Groups[3].ToString();
                    ldisk.Add(thisldisk);
                }
            }

            //Write out the data collected to the XML
            xml_doc += "      <BSD_FILESYSTEMFOLDER INST_NAME=\"FileSystem\">\n";
            xml_doc += "        <BSD_PHYSICALDISKFOLDER INST_NAME=\"PhysicalDisk\">\n";
            foreach (CPhysicalDisk thispdisk in pdisk)
            {
                xml_doc += "          <BSD_PHYSICALDISKOBJ INST_NAME=\"" + thispdisk.Name + "\"";
                xml_doc += " DETAIL1=\"" + thispdisk.Model + "\"";
                xml_doc += " DETAIL2=\"" + thispdisk.PSize + "\"";
                xml_doc += " DETAIL3=\"" + thispdisk.Cylinder + "\"";
                xml_doc += " DETAIL4=\"" + thispdisk.Head + "\"";
                xml_doc += " DETAIL5=\"" + thispdisk.Sector + "\"";
                xml_doc += "/>\n";
            }

            xml_doc += "        </BSD_PHYSICALDISKFOLDER>\n";
            xml_doc += "        <BSD_LOGICALDISKFOLDER INST_NAME=\"LogicalDisk\">\n";

            foreach (CLogicalDisk thisldisk in ldisk)
            {
                xml_doc += "          <BSD_LOGICALDISKOBJ INST_NAME=\"" + thisldisk.Name + "\"";
                xml_doc += " DETAIL1=\"" + thisldisk.Fsys + "\"";
                xml_doc += " DETAIL2=\"" + thisldisk.Size + "\"";
                xml_doc += " DETAIL3=\"" + thisldisk.Mountpt + "\"";
                xml_doc += "/>\n";
            }
            xml_doc += "        </BSD_LOGICALDISKFOLDER>\n";
            xml_doc += "      </BSD_FILESYSTEMFOLDER>\n";

            return xml_doc;

        }


        public string disc_linux()
        {
            /*
             * cat /proc/partitions | tail +3l | awk '{print $4}'
            hda
            hda1
            hda2
            hda3
            hda4
            hda5
            hda6
            hda7
            */
            string xml_doc = "";
            char[] linesplit = { '\n' };

            string lx = this.this_exec.RunCommand("cat /proc/partitions | tail +3l | awk '{print $4}'");

            string p = @"(.*?)\n";
            MatchCollection mcoll = Regex.Matches(lx, p);

            ArrayList actual_disks = new ArrayList();
            int scsicount = 0;
            if (mcoll.Count > 1)
            {
                foreach (Match m in mcoll)
                {
                    string thisname = m.Groups[1].ToString().Trim();

                    if (Regex.Match(thisname, @"^hd").Success)
                    {
                        string thisdriver = this.this_exec.RunCommand("cat /proc/ide/" + thisname + "/driver");
                        if (!(Regex.Match(thisdriver, @"ide-cdrom").Success || Regex.Match(thisdriver, @"No such file").Success || thisdriver.Length == 0))
                        {
                            scsicount++;
                            actual_disks.Add(thisname);
                        }
                    }
                    else if (Regex.Match(thisname, @"^dm-").Success)
                    {

                    }
                    else
                    {
                        actual_disks.Add(thisname);
                    }

                }
            }

            ArrayList pdisk = new ArrayList();

            foreach (string thisname in actual_disks)
            {
                CPhysicalDisk thispdisk = new CPhysicalDisk();
                thispdisk.Name = thisname;
                thispdisk.Model = "N/A";
                if (Regex.Match(thisname, @"^sd").Success)
                {
                    String[] scsi_out = this.this_exec.RunCommand("cat /proc/scsi/scsi").Split(linesplit);

                    string sp = @"Vendor:\s+(.*)\s+Model:\s+(.*)\s+Rev:\s+(.*)\s*$";

                    Match m = Regex.Match(scsi_out[scsicount * 3 + 2], sp);

                    if (m.Success)
                        thispdisk.Model = m.Groups[2].ToString();
                    else
                        thispdisk.Model = "scsi";

                }
                else if (Regex.Match(thisname, @"ida").Success)
                {
                    thispdisk.Model = "raid";
                }
                else if (Regex.Match(thisname, @"cciss").Success)
                {
                    thispdisk.Model = "Compaq Smart Array controller";
                }
                else
                {
                    //get from ide model
                    string model_file = "/proc/ide/" + thisname + "/model";
                    string idemodel = this.this_exec.RunCommand("cat " + model_file);

                    if (!Regex.Match(idemodel, "No such file").Success)
                    {
                        thispdisk.Model = idemodel.Replace("\n", "");
                    }

                }
                /*
                 suse
Disk /dev/hda: 255 heads, 63 sectors, 784 cylinders
Units = cylinders of 16065 * 512 bytes

   Device Boot    Start       End    Blocks   Id  System
/dev/hda1   *         1         3     24066   83  Linux
/dev/hda2             4        69    530145   82  Linux swap
/dev/hda3            70       784   5743237+  83  Linux
                redhat

Disk /dev/hda: 20.4 GB, 20416757760 bytes
255 heads, 63 sectors/track, 2482 cylinders
Units = cylinders of 16065 * 512 = 8225280 bytes

   Device Boot    Start       End    Blocks   Id  System
/dev/hda1   *         1        13    104391   83  Linux
/dev/hda2            14       140   1020127+  83  Linux
/dev/hda3           141      1032   7164990   83  Linux
/dev/hda4          1033      2482  11647125    f  Win95 Ext'd (LBA)
/dev/hda5          1033      1159   1020096   83  Linux
/dev/hda6          1160      1224    522081   82  Linux swap
/dev/hda7          1225      2482  10104853+  83  Linux
                 */

                string fdsk_pattern = @".*?: (\d+)\s+heads,\s+(\d+)\s+sectors(|\/track),\s+(\d+)\s+cylinders\n";
                string fdisk_output = this.this_exec.RunCommand("/sbin/fdisk -l /dev/" + thisname);

                Match fdiskm = Regex.Match(fdisk_output, fdsk_pattern);
                if (fdiskm.Success)
                {
                    thispdisk.Head = fdiskm.Groups[1].ToString();
                    thispdisk.Sector = fdiskm.Groups[2].ToString();
                    thispdisk.Cylinder = fdiskm.Groups[4].ToString();
                    thispdisk.PSize = Convert.ToInt32(thispdisk.Cylinder) * Convert.ToInt32(thispdisk.Head) * Convert.ToInt32(thispdisk.Sector) / 2;

                }
                else
                {
                    //may be redhat
                    fdsk_pattern = @"\n(\d+)\s+heads,\s+(\d+)\s+sectors(|\/track),\s+(\d+)\s+cylinders\n";

                    fdiskm = Regex.Match(fdisk_output, fdsk_pattern);
                    if (fdiskm.Success)
                    {
                        thispdisk.Head = fdiskm.Groups[1].ToString();
                        thispdisk.Sector = fdiskm.Groups[2].ToString();
                        thispdisk.Cylinder = fdiskm.Groups[4].ToString();
                        thispdisk.PSize = Convert.ToInt32(thispdisk.Cylinder) * Convert.ToInt32(thispdisk.Head) * Convert.ToInt32(thispdisk.Sector) / 2;

                    }
                }

                pdisk.Add(thispdisk);
            }

            /*df -T
Filesystem    Type   1k-blocks      Used Available Use% Mounted on
/dev/hda3     ext2     5653060   4734660    631240  89% /
/dev/hda1     ext2       23302      2399     19700  11% /boot
shmfs          shm      659080         0    659080   0% /dev/shm
*/
            ArrayList ldisk = new ArrayList();

            String[] dfOutput = this.this_exec.RunCommand("df -T | awk 'NF < 2 { printf $0; next } { print }' ").Split(linesplit);
            foreach (string line in dfOutput)
            {
                string lp = @"^(\/\S+)\s+(\S+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)%\s+(\/\S*)\s*$";
                Match lm = Regex.Match(line, lp);

                if (lm.Success)
                {
                    CLogicalDisk thisldisk = new CLogicalDisk();

                    thisldisk.Name = lm.Groups[7].ToString();
                    thisldisk.Mountpt = lm.Groups[1].ToString();
                    thisldisk.Fsys = lm.Groups[2].ToString();
                    thisldisk.Size = lm.Groups[3].ToString();
                    ldisk.Add(thisldisk);
                }
            }

            //Write out the data collected to the XML
            xml_doc += "      <LINUX_FILESYSTEMFOLDER INST_NAME=\"FileSystem\">\n";
            xml_doc += "        <LINUX_PHYSICALDISKFOLDER INST_NAME=\"PhysicalDisk\">\n";
            foreach (CPhysicalDisk thispdisk in pdisk)
            {
                xml_doc += "          <LINUX_PHYSICALDISKOBJ INST_NAME=\"" + thispdisk.Name + "\"";
                xml_doc += " DETAIL1=\"" + thispdisk.Model + "\"";
                xml_doc += " DETAIL2=\"" + thispdisk.PSize + "\"";
                xml_doc += " DETAIL3=\"" + thispdisk.Cylinder + "\"";
                xml_doc += " DETAIL4=\"" + thispdisk.Head + "\"";
                xml_doc += " DETAIL5=\"" + thispdisk.Sector + "\"";
                xml_doc += "/>\n";
            }

            xml_doc += "        </LINUX_PHYSICALDISKFOLDER>\n";
            xml_doc += "        <LINUX_LOGICALDISKFOLDER INST_NAME=\"LogicalDisk\">\n";

            foreach (CLogicalDisk thisldisk in ldisk)
            {
                xml_doc += "          <LINUX_LOGICALDISKOBJ INST_NAME=\"" + thisldisk.Name + "\"";
                xml_doc += " DETAIL1=\"" + thisldisk.Fsys + "\"";
                xml_doc += " DETAIL2=\"" + thisldisk.Size + "\"";
                xml_doc += " DETAIL3=\"" + thisldisk.Mountpt + "\"";
                xml_doc += "/>\n";
            }
            xml_doc += "        </LINUX_LOGICALDISKFOLDER>\n";
            xml_doc += "      </LINUX_FILESYSTEMFOLDER>\n";

            return xml_doc;

        }

    }
}
