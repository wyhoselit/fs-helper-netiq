using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class ArcAvgMonthlyData
    {
        public int DataID { get; set; }
        public double AvgValue { get; set; }
        public double MinValue { get; set; }
        public double MaxValue { get; set; }
        public double SumValue { get; set; }
        public int CountValue { get; set; }
        public int Time { get; set; }
        public System.DateTime SQLTime { get; set; }
        public Nullable<int> BiasedTime { get; set; }
        public int ModificationTime { get; set; }
    }
}
