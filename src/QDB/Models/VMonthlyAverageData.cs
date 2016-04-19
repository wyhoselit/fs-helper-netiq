using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class VMonthlyAverageData
    {
        public int DataID { get; set; }
        public Nullable<double> AvgValue { get; set; }
        public Nullable<int> Time { get; set; }
    }
}
