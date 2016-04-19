using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class QDBObject
    {
        public QDBObject()
        {
            this.CC_MGServer = new List<CC_MGServer>();
            this.CC_MGServer1 = new List<CC_MGServer>();
            this.CC_SGServerObject = new List<CC_SGServerObject>();
            this.CC_SGServerObject1 = new List<CC_SGServerObject>();
            this.CC_SGServerObject2 = new List<CC_SGServerObject>();
            this.CC_SrvEventJobCount = new List<CC_SrvEventJobCount>();
            this.JobObjects = new List<JobObject>();
            this.JobObjects1 = new List<JobObject>();
            this.KPWs = new List<KPW>();
            this.MCVersLangs = new List<MCVersLang>();
            this.SExRights = new List<SExRight>();
            this.timezones = new List<timezone>();
            this.ViewHierarchies = new List<ViewHierarchy>();
            this.Views = new List<View>();
            this.ViewServerObjects = new List<ViewServerObject>();
        }

        public int ObjID { get; set; }
        public string Name { get; set; }
        public int TypeID { get; set; }
        public int DiscoveryTime { get; set; }
        public int Status { get; set; }
        public int Platform { get; set; }
        public int Proxy { get; set; }
        public int C1EventCount { get; set; }
        public int C2EventCount { get; set; }
        public int C3EventCount { get; set; }
        public int C4EventCount { get; set; }
        public int JobCount { get; set; }
        public Nullable<int> RootMachineObjID { get; set; }
        public string String1 { get; set; }
        public string String2 { get; set; }
        public string String3 { get; set; }
        public string String4 { get; set; }
        public string String5 { get; set; }
        public string String6 { get; set; }
        public string String7 { get; set; }
        public string String8 { get; set; }
        public int ModificationTime { get; set; }
        public Nullable<int> RootSrvObjID { get; set; }
        public Nullable<byte> QDW_Flag { get; set; }
        public int IsValid { get; set; }
        public int IsMachine { get; set; }
        public virtual ICollection<CC_MGServer> CC_MGServer { get; set; }
        public virtual ICollection<CC_MGServer> CC_MGServer1 { get; set; }
        public virtual ICollection<CC_SGServerObject> CC_SGServerObject { get; set; }
        public virtual ICollection<CC_SGServerObject> CC_SGServerObject1 { get; set; }
        public virtual ICollection<CC_SGServerObject> CC_SGServerObject2 { get; set; }
        public virtual ICollection<CC_SrvEventJobCount> CC_SrvEventJobCount { get; set; }
        public virtual ICollection<JobObject> JobObjects { get; set; }
        public virtual ICollection<JobObject> JobObjects1 { get; set; }
        public virtual ICollection<KPW> KPWs { get; set; }
        public virtual machineinfo machineinfo { get; set; }
        public virtual ICollection<MCVersLang> MCVersLangs { get; set; }
        public virtual ObjectType ObjectType { get; set; }
        public virtual ICollection<SExRight> SExRights { get; set; }
        public virtual ICollection<timezone> timezones { get; set; }
        public virtual ICollection<ViewHierarchy> ViewHierarchies { get; set; }
        public virtual ICollection<View> Views { get; set; }
        public virtual ICollection<ViewServerObject> ViewServerObjects { get; set; }
    }
}
