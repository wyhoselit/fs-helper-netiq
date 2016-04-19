using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data.Objects.DataClasses;
using System.Data.Objects;

namespace NetIQWebAPP.Models
{


    public static class Func
    {
        //http://msdn.microsoft.com/en-us/library/dd456847.aspx


        [EdmFunction("QDBModel.Store", "fnGetParentGroupObjID")]
        public static String fnGetParentGroupObjID(int objid)
        {
            throw new NotSupportedException("Direct calls are not supported.");
        }

        [EdmFunction("QDBModel.Store", "fnGetSeverity")]
        public static String fnGetSeverity(int mt)
        {
            throw new NotSupportedException("Direct calls are not supported.");
        }
   
    
    }


}