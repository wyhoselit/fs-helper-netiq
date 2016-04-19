using System;

namespace NetIQWebAPP.Repository
{
    public class ComLib
    {
        public static DateTime UnixTimeStampToDateTime(double unixTimeStamp)
        {
            // Unix timestamp is seconds past epoch
            System.DateTime dtDateTime = new DateTime(1970, 1, 1, 0, 0, 0, 0);
            dtDateTime = dtDateTime.AddSeconds(unixTimeStamp).ToLocalTime();
            return dtDateTime;
        }

        public static double DateTimeToUnixTimestamp(DateTime dateTime)
        {
            return (dateTime - new DateTime(1970, 1, 1).ToLocalTime()).TotalSeconds;
        }

        public static DateTime ConverttoDate(string date)
        {
            return (String.IsNullOrEmpty(date) || date == "null") ? Convert.ToDateTime(DateTime.Today.Date) : Convert.ToDateTime(date).AddMilliseconds(0);
        }
    }
}