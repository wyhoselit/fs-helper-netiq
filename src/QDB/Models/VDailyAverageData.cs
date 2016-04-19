using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class VDailyAverageData
    {
        public int DataID { get; set; }
        public Nullable<double> AvgValue { get; set; }
        public Nullable<int> Time { get; set; }
        public Nullable<int> MonthPart { get; set; }
        public Nullable<int> YearPart { get; set; }
    }
}
