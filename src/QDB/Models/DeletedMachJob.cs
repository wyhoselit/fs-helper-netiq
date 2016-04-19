using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class DeletedMachJob
    {
        public int MachID { get; set; }
        public string MachineName { get; set; }
        public int MachStatus { get; set; }
        public int JobID { get; set; }
        public int JobStatus { get; set; }
        public string PrimaryMS { get; set; }
        public string SecondaryMS { get; set; }
    }
}
