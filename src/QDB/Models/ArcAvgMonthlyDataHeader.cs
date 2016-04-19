using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class ArcAvgMonthlyDataHeader
    {
        public int DataID { get; set; }
        public int JobID { get; set; }
        public int MCMachineObjID { get; set; }
        public int KPID { get; set; }
        public int StreamID { get; set; }
        public int GraphID { get; set; }
        public string Legend { get; set; }
        public int LogLimit { get; set; }
        public short Color { get; set; }
        public short Style { get; set; }
        public double MaxVal { get; set; }
        public double MinVal { get; set; }
        public double HighWatermark { get; set; }
        public double LowWatermark { get; set; }
        public int Interval { get; set; }
        public string MachineName { get; set; }
        public string KPName { get; set; }
        public string HiddenLegend { get; set; }
        public string StreamName { get; set; }
        public Nullable<double> LastVal { get; set; }
        public Nullable<double> StatAvgVal { get; set; }
        public Nullable<double> StatMaxVal { get; set; }
        public Nullable<double> StatMinVal { get; set; }
        public int ModificationTime { get; set; }
    }
}
