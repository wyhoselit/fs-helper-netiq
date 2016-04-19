using System.Data.Entity;
using System.Data.Entity.Infrastructure;
using QDB.Models.Mapping;

namespace QDB.Models
{
    public class QDBContext : DbContext
    {
        static QDBContext()
        {
            Database.SetInitializer<QDBContext>(null);
        }

		public QDBContext()
			: base("Name=QDBContext")
		{
		}

        public DbSet<C__KS> C__KS { get; set; }
        public DbSet<C__KS_ObjectType> C__KS_ObjectType { get; set; }
        public DbSet<C__VirtualKS> C__VirtualKS { get; set; }
        public DbSet<C__VirtualKS_ObjectType> C__VirtualKS_ObjectType { get; set; }
        public DbSet<ActionBaseScript> ActionBaseScripts { get; set; }
        public DbSet<ActionHistory> ActionHistories { get; set; }
        public DbSet<ActionParentProperty> ActionParentProperties { get; set; }
        public DbSet<ActionTmpl> ActionTmpls { get; set; }
        public DbSet<Agent_IPAddress> Agent_IPAddress { get; set; }
        public DbSet<ArcAvgDailyData> ArcAvgDailyDatas { get; set; }
        public DbSet<ArcAvgDailyDataHeader> ArcAvgDailyDataHeaders { get; set; }
        public DbSet<ArcAvgHourlyData> ArcAvgHourlyDatas { get; set; }
        public DbSet<ArcAvgHourlyDataHeader> ArcAvgHourlyDataHeaders { get; set; }
        public DbSet<ArcAvgMonthlyData> ArcAvgMonthlyDatas { get; set; }
        public DbSet<ArcAvgMonthlyDataHeader> ArcAvgMonthlyDataHeaders { get; set; }
        public DbSet<ArchiveData> ArchiveDatas { get; set; }
        public DbSet<ArchiveDataHeader> ArchiveDataHeaders { get; set; }
        public DbSet<ArchiveDataPreserveLegend> ArchiveDataPreserveLegends { get; set; }
        public DbSet<ArchiveDataPreserveList> ArchiveDataPreserveLists { get; set; }
        public DbSet<ArchiveEvent> ArchiveEvents { get; set; }
        public DbSet<ArchiveEventDetail> ArchiveEventDetails { get; set; }
        public DbSet<blob> blobs { get; set; }
        public DbSet<blobBACKUP> blobBACKUPs { get; set; }
        public DbSet<CC_CacheManager> CC_CacheManager { get; set; }
        public DbSet<CC_CMLastModFetchTime> CC_CMLastModFetchTime { get; set; }
        public DbSet<CC_CMMGLastRetrievalTime_Event> CC_CMMGLastRetrievalTime_Event { get; set; }
        public DbSet<CC_CMMGLastRetrievalTime_Job> CC_CMMGLastRetrievalTime_Job { get; set; }
        public DbSet<CC_CMMGLastRetrievalTime_ObjType> CC_CMMGLastRetrievalTime_ObjType { get; set; }
        public DbSet<CC_CMMGLastRetrievalTime_Server> CC_CMMGLastRetrievalTime_Server { get; set; }
        public DbSet<CC_CMMGLastRetrievalTimeProfile> CC_CMMGLastRetrievalTimeProfile { get; set; }
        public DbSet<CC_CommandExecuted> CC_CommandExecuted { get; set; }
        public DbSet<CC_FetchTrace> CC_FetchTrace { get; set; }
        public DbSet<CC_FetchTrace_Event> CC_FetchTrace_Event { get; set; }
        public DbSet<CC_ManagementGroup> CC_ManagementGroup { get; set; }
        public DbSet<CC_MGMember> CC_MGMember { get; set; }
        public DbSet<CC_MGServer> CC_MGServer { get; set; }
        public DbSet<CC_MonitoringPolicy> CC_MonitoringPolicy { get; set; }
        public DbSet<CC_MPCCMPMapping> CC_MPCCMPMapping { get; set; }
        public DbSet<CC_OCDeletedMGMember> CC_OCDeletedMGMember { get; set; }
        public DbSet<CC_OCMPToDelete> CC_OCMPToDelete { get; set; }
        public DbSet<CC_Parameter> CC_Parameter { get; set; }
        public DbSet<CC_RefreshTime> CC_RefreshTime { get; set; }
        public DbSet<CC_SGServerObject> CC_SGServerObject { get; set; }
        public DbSet<CC_SrvEventJobCount> CC_SrvEventJobCount { get; set; }
        public DbSet<CC_TempTxtFiller> CC_TempTxtFiller { get; set; }
        public DbSet<CC_ViewCCSG_Modtime> CC_ViewCCSG_Modtime { get; set; }
        public DbSet<CC_ViewWithServerMembershipChange> CC_ViewWithServerMembershipChange { get; set; }
        public DbSet<CCSMV_ServerForTree> CCSMV_ServerForTree { get; set; }
        public DbSet<Component> Components { get; set; }
        public DbSet<CustomActionSchedule> CustomActionSchedules { get; set; }
        public DbSet<Datum> Data { get; set; }
        public DbSet<DataHeader> DataHeaders { get; set; }
        public DbSet<DataLogon> DataLogons { get; set; }
        public DbSet<DataSource> DataSources { get; set; }
        public DbSet<DeletedMachJob> DeletedMachJobs { get; set; }
        public DbSet<DeletedObject> DeletedObjects { get; set; }
        public DbSet<DiscoveryChecksum> DiscoveryChecksums { get; set; }
        public DbSet<Event> Events { get; set; }
        public DbSet<EventDetail> EventDetails { get; set; }
        public DbSet<EventDetailAction> EventDetailActions { get; set; }
        public DbSet<EventHistory> EventHistories { get; set; }
        public DbSet<EventLock> EventLocks { get; set; }
        public DbSet<EventTransition> EventTransitions { get; set; }
        public DbSet<GlobalPref> GlobalPrefs { get; set; }
        public DbSet<icon> icons { get; set; }
        public DbSet<Job> Jobs { get; set; }
        public DbSet<JobErrorCount> JobErrorCounts { get; set; }
        public DbSet<JobHistory> JobHistories { get; set; }
        public DbSet<JobObject> JobObjects { get; set; }
        public DbSet<KPW> KPWs { get; set; }
        public DbSet<K> KS { get; set; }
        public DbSet<KS_ObjectType> KS_ObjectType { get; set; }
        public DbSet<KSHistory> KSHistories { get; set; }
        public DbSet<KSScript> KSScripts { get; set; }
        public DbSet<KSStringDef> KSStringDefs { get; set; }
        public DbSet<licensekey> licensekeys { get; set; }
        public DbSet<licensemapping> licensemappings { get; set; }
        public DbSet<licensesql> licensesqls { get; set; }
        public DbSet<licensesum> licensesums { get; set; }
        public DbSet<licensesumBundle> licensesumBundles { get; set; }
        public DbSet<Logon> Logons { get; set; }
        public DbSet<machineinfo> machineinfoes { get; set; }
        public DbSet<MachineMntHistory> MachineMntHistories { get; set; }
        public DbSet<MCVersLang> MCVersLangs { get; set; }
        public DbSet<modtime> modtimes { get; set; }
        public DbSet<MonitoringPolicy> MonitoringPolicies { get; set; }
        public DbSet<MProperty> MProperties { get; set; }
        public DbSet<MPropertyEntityType> MPropertyEntityTypes { get; set; }
        public DbSet<MPropertyLastSync> MPropertyLastSyncs { get; set; }
        public DbSet<MPropertyValueBinary> MPropertyValueBinaries { get; set; }
        public DbSet<MPropertyValueDatetime> MPropertyValueDatetimes { get; set; }
        public DbSet<MPropertyValueFloat> MPropertyValueFloats { get; set; }
        public DbSet<MPropertyValueInt> MPropertyValueInts { get; set; }
        public DbSet<MPropertyValueString> MPropertyValueStrings { get; set; }
        public DbSet<MPropertyValueText> MPropertyValueTexts { get; set; }
        public DbSet<MPropertyValueType> MPropertyValueTypes { get; set; }
        public DbSet<MSDesignation> MSDesignations { get; set; }
        public DbSet<MSStatu> MSStatus { get; set; }
        public DbSet<ndNewObj> ndNewObjs { get; set; }
        public DbSet<QDBObject> Objects { get; set; }
        public DbSet<ObjectType> ObjectTypes { get; set; }
        public DbSet<ObjectType20> ObjectType20 { get; set; }
        public DbSet<ParameterOverride> ParameterOverrides { get; set; }
        public DbSet<ParentJobProperty> ParentJobProperties { get; set; }
        public DbSet<ParentJobScript> ParentJobScripts { get; set; }
        public DbSet<PortalJobSummary> PortalJobSummaries { get; set; }
        public DbSet<Preference> Preferences { get; set; }
        public DbSet<Prop> Props { get; set; }
        public DbSet<QDW_ArchiveData> QDW_ArchiveData { get; set; }
        public DbSet<QDW_DTSTracking> QDW_DTSTracking { get; set; }
        public DbSet<QDW_Map_TypeLeafLevel> QDW_Map_TypeLeafLevel { get; set; }
        public DbSet<QDW_Map_TypeObjectApp> QDW_Map_TypeObjectApp { get; set; }
        public DbSet<QDW_Object> QDW_Object { get; set; }
        public DbSet<QDW_ObjectProperty> QDW_ObjectProperty { get; set; }
        public DbSet<QDW_ServerGroupTable> QDW_ServerGroupTable { get; set; }
        public DbSet<QDW_VKSObjectApp> QDW_VKSObjectApp { get; set; }
        public DbSet<QDW_VKSObjectType> QDW_VKSObjectType { get; set; }
        public DbSet<QLogonoffHistory> QLogonoffHistories { get; set; }
        public DbSet<Query> Queries { get; set; }
        public DbSet<REMachineFact> REMachineFacts { get; set; }
        public DbSet<rpInfoGroup> rpInfoGroups { get; set; }
        public DbSet<rpObjectDispName> rpObjectDispNames { get; set; }
        public DbSet<Rule> Rules { get; set; }
        public DbSet<SExRight> SExRights { get; set; }
        public DbSet<Site> Sites { get; set; }
        public DbSet<SRole> SRoles { get; set; }
        public DbSet<SRoleK> SRoleKS { get; set; }
        public DbSet<SRoleRight> SRoleRights { get; set; }
        public DbSet<SRoleView> SRoleViews { get; set; }
        public DbSet<Ssp> Ssps { get; set; }
        public DbSet<Style> Styles { get; set; }
        public DbSet<SUser> SUsers { get; set; }
        public DbSet<SUserLookup> SUserLookups { get; set; }
        public DbSet<SUserRole> SUserRoles { get; set; }
        public DbSet<TextPt> TextPts { get; set; }
        public DbSet<timezone> timezones { get; set; }
        public DbSet<tmp_actions> tmp_actions { get; set; }
        public DbSet<tmp_MonitoringPolicy> tmp_MonitoringPolicy { get; set; }
        public DbSet<tmp_rootmach> tmp_rootmach { get; set; }
        public DbSet<tmp_ViewHierarchy> tmp_ViewHierarchy { get; set; }
        public DbSet<tmp_WebAncestorGroups> tmp_WebAncestorGroups { get; set; }
        public DbSet<tmp_WebChildrenEvent> tmp_WebChildrenEvent { get; set; }
        public DbSet<tmp_WebChildrenJob> tmp_WebChildrenJob { get; set; }
        public DbSet<tmp_WebParentEvent> tmp_WebParentEvent { get; set; }
        public DbSet<tmp_WebParentEvent2> tmp_WebParentEvent2 { get; set; }
        public DbSet<tmp_WebParentJob> tmp_WebParentJob { get; set; }
        public DbSet<tmp_WebParentJob2> tmp_WebParentJob2 { get; set; }
        public DbSet<tmpJobObj> tmpJobObjs { get; set; }
        public DbSet<tmpMatchingObjList> tmpMatchingObjLists { get; set; }
        public DbSet<TmpObj> TmpObjS { get; set; }
        public DbSet<TmpSJI> TmpSJIs { get; set; }
        public DbSet<Version> Versions { get; set; }
        public DbSet<ViewHierarchy> ViewHierarchies { get; set; }
        public DbSet<View> Views { get; set; }
        public DbSet<ViewServerObject> ViewServerObjects { get; set; }
        public DbSet<VirtualJob> VirtualJobs { get; set; }
        public DbSet<VirtualK> VirtualKS { get; set; }
        public DbSet<WebRunningJobForView> WebRunningJobForViews { get; set; }
        public DbSet<ObjectProp> ObjectProps { get; set; }
        public DbSet<PortalMasterEventSummary> PortalMasterEventSummaries { get; set; }
        public DbSet<PortalSeverityEventSummary> PortalSeverityEventSummaries { get; set; }
        public DbSet<VDailyAverageData> VDailyAverageDatas { get; set; }
        public DbSet<vData> vDatas { get; set; }
        public DbSet<vData2> vData2 { get; set; }
        public DbSet<vDataHeader> vDataHeaders { get; set; }
        public DbSet<vDataHeaderXML> vDataHeaderXMLs { get; set; }
        public DbSet<vEvent> vEvents { get; set; }
        public DbSet<VHourlyAverageData> VHourlyAverageDatas { get; set; }
        public DbSet<VMonthlyAverageData> VMonthlyAverageDatas { get; set; }
        public DbSet<vtimezone> vtimezones { get; set; }
        public DbSet<vViewServer> vViewServers { get; set; }
        public DbSet<vwVirtualKSReconciled> vwVirtualKSReconcileds { get; set; }

        protected override void OnModelCreating(DbModelBuilder modelBuilder)
        {
            modelBuilder.Configurations.Add(new C__KSMap());
            modelBuilder.Configurations.Add(new C__KS_ObjectTypeMap());
            modelBuilder.Configurations.Add(new C__VirtualKSMap());
            modelBuilder.Configurations.Add(new C__VirtualKS_ObjectTypeMap());
            modelBuilder.Configurations.Add(new ActionBaseScriptMap());
            modelBuilder.Configurations.Add(new ActionHistoryMap());
            modelBuilder.Configurations.Add(new ActionParentPropertyMap());
            modelBuilder.Configurations.Add(new ActionTmplMap());
            modelBuilder.Configurations.Add(new Agent_IPAddressMap());
            modelBuilder.Configurations.Add(new ArcAvgDailyDataMap());
            modelBuilder.Configurations.Add(new ArcAvgDailyDataHeaderMap());
            modelBuilder.Configurations.Add(new ArcAvgHourlyDataMap());
            modelBuilder.Configurations.Add(new ArcAvgHourlyDataHeaderMap());
            modelBuilder.Configurations.Add(new ArcAvgMonthlyDataMap());
            modelBuilder.Configurations.Add(new ArcAvgMonthlyDataHeaderMap());
            modelBuilder.Configurations.Add(new ArchiveDataMap());
            modelBuilder.Configurations.Add(new ArchiveDataHeaderMap());
            modelBuilder.Configurations.Add(new ArchiveDataPreserveLegendMap());
            modelBuilder.Configurations.Add(new ArchiveDataPreserveListMap());
            modelBuilder.Configurations.Add(new ArchiveEventMap());
            modelBuilder.Configurations.Add(new ArchiveEventDetailMap());
            modelBuilder.Configurations.Add(new blobMap());
            modelBuilder.Configurations.Add(new blobBACKUPMap());
            modelBuilder.Configurations.Add(new CC_CacheManagerMap());
            modelBuilder.Configurations.Add(new CC_CMLastModFetchTimeMap());
            modelBuilder.Configurations.Add(new CC_CMMGLastRetrievalTime_EventMap());
            modelBuilder.Configurations.Add(new CC_CMMGLastRetrievalTime_JobMap());
            modelBuilder.Configurations.Add(new CC_CMMGLastRetrievalTime_ObjTypeMap());
            modelBuilder.Configurations.Add(new CC_CMMGLastRetrievalTime_ServerMap());
            modelBuilder.Configurations.Add(new CC_CMMGLastRetrievalTimeProfileMap());
            modelBuilder.Configurations.Add(new CC_CommandExecutedMap());
            modelBuilder.Configurations.Add(new CC_FetchTraceMap());
            modelBuilder.Configurations.Add(new CC_FetchTrace_EventMap());
            modelBuilder.Configurations.Add(new CC_ManagementGroupMap());
            modelBuilder.Configurations.Add(new CC_MGMemberMap());
            modelBuilder.Configurations.Add(new CC_MGServerMap());
            modelBuilder.Configurations.Add(new CC_MonitoringPolicyMap());
            modelBuilder.Configurations.Add(new CC_MPCCMPMappingMap());
            modelBuilder.Configurations.Add(new CC_OCDeletedMGMemberMap());
            modelBuilder.Configurations.Add(new CC_OCMPToDeleteMap());
            modelBuilder.Configurations.Add(new CC_ParameterMap());
            modelBuilder.Configurations.Add(new CC_RefreshTimeMap());
            modelBuilder.Configurations.Add(new CC_SGServerObjectMap());
            modelBuilder.Configurations.Add(new CC_SrvEventJobCountMap());
            modelBuilder.Configurations.Add(new CC_TempTxtFillerMap());
            modelBuilder.Configurations.Add(new CC_ViewCCSG_ModtimeMap());
            modelBuilder.Configurations.Add(new CC_ViewWithServerMembershipChangeMap());
            modelBuilder.Configurations.Add(new CCSMV_ServerForTreeMap());
            modelBuilder.Configurations.Add(new ComponentMap());
            modelBuilder.Configurations.Add(new CustomActionScheduleMap());
            modelBuilder.Configurations.Add(new DatumMap());
            modelBuilder.Configurations.Add(new DataHeaderMap());
            modelBuilder.Configurations.Add(new DataLogonMap());
            modelBuilder.Configurations.Add(new DataSourceMap());
            modelBuilder.Configurations.Add(new DeletedMachJobMap());
            modelBuilder.Configurations.Add(new DeletedObjectMap());
            modelBuilder.Configurations.Add(new DiscoveryChecksumMap());
            modelBuilder.Configurations.Add(new EventMap());
            modelBuilder.Configurations.Add(new EventDetailMap());
            modelBuilder.Configurations.Add(new EventDetailActionMap());
            modelBuilder.Configurations.Add(new EventHistoryMap());
            modelBuilder.Configurations.Add(new EventLockMap());
            modelBuilder.Configurations.Add(new EventTransitionMap());
            modelBuilder.Configurations.Add(new GlobalPrefMap());
            modelBuilder.Configurations.Add(new iconMap());
            modelBuilder.Configurations.Add(new JobMap());
            modelBuilder.Configurations.Add(new JobErrorCountMap());
            modelBuilder.Configurations.Add(new JobHistoryMap());
            modelBuilder.Configurations.Add(new JobObjectMap());
            modelBuilder.Configurations.Add(new KPWMap());
            modelBuilder.Configurations.Add(new KMap());
            modelBuilder.Configurations.Add(new KS_ObjectTypeMap());
            modelBuilder.Configurations.Add(new KSHistoryMap());
            modelBuilder.Configurations.Add(new KSScriptMap());
            modelBuilder.Configurations.Add(new KSStringDefMap());
            modelBuilder.Configurations.Add(new licensekeyMap());
            modelBuilder.Configurations.Add(new licensemappingMap());
            modelBuilder.Configurations.Add(new licensesqlMap());
            modelBuilder.Configurations.Add(new licensesumMap());
            modelBuilder.Configurations.Add(new licensesumBundleMap());
            modelBuilder.Configurations.Add(new LogonMap());
            modelBuilder.Configurations.Add(new machineinfoMap());
            modelBuilder.Configurations.Add(new MachineMntHistoryMap());
            modelBuilder.Configurations.Add(new MCVersLangMap());
            modelBuilder.Configurations.Add(new modtimeMap());
            modelBuilder.Configurations.Add(new MonitoringPolicyMap());
            modelBuilder.Configurations.Add(new MPropertyMap());
            modelBuilder.Configurations.Add(new MPropertyEntityTypeMap());
            modelBuilder.Configurations.Add(new MPropertyLastSyncMap());
            modelBuilder.Configurations.Add(new MPropertyValueBinaryMap());
            modelBuilder.Configurations.Add(new MPropertyValueDatetimeMap());
            modelBuilder.Configurations.Add(new MPropertyValueFloatMap());
            modelBuilder.Configurations.Add(new MPropertyValueIntMap());
            modelBuilder.Configurations.Add(new MPropertyValueStringMap());
            modelBuilder.Configurations.Add(new MPropertyValueTextMap());
            modelBuilder.Configurations.Add(new MPropertyValueTypeMap());
            modelBuilder.Configurations.Add(new MSDesignationMap());
            modelBuilder.Configurations.Add(new MSStatuMap());
            modelBuilder.Configurations.Add(new ndNewObjMap());
            modelBuilder.Configurations.Add(new ObjectMap());
            modelBuilder.Configurations.Add(new ObjectTypeMap());
            modelBuilder.Configurations.Add(new ObjectType20Map());
            modelBuilder.Configurations.Add(new ParameterOverrideMap());
            modelBuilder.Configurations.Add(new ParentJobPropertyMap());
            modelBuilder.Configurations.Add(new ParentJobScriptMap());
            modelBuilder.Configurations.Add(new PortalJobSummaryMap());
            modelBuilder.Configurations.Add(new PreferenceMap());
            modelBuilder.Configurations.Add(new PropMap());
            modelBuilder.Configurations.Add(new QDW_ArchiveDataMap());
            modelBuilder.Configurations.Add(new QDW_DTSTrackingMap());
            modelBuilder.Configurations.Add(new QDW_Map_TypeLeafLevelMap());
            modelBuilder.Configurations.Add(new QDW_Map_TypeObjectAppMap());
            modelBuilder.Configurations.Add(new QDW_ObjectMap());
            modelBuilder.Configurations.Add(new QDW_ObjectPropertyMap());
            modelBuilder.Configurations.Add(new QDW_ServerGroupTableMap());
            modelBuilder.Configurations.Add(new QDW_VKSObjectAppMap());
            modelBuilder.Configurations.Add(new QDW_VKSObjectTypeMap());
            modelBuilder.Configurations.Add(new QLogonoffHistoryMap());
            modelBuilder.Configurations.Add(new QueryMap());
            modelBuilder.Configurations.Add(new REMachineFactMap());
            modelBuilder.Configurations.Add(new rpInfoGroupMap());
            modelBuilder.Configurations.Add(new rpObjectDispNameMap());
            modelBuilder.Configurations.Add(new RuleMap());
            modelBuilder.Configurations.Add(new SExRightMap());
            modelBuilder.Configurations.Add(new SiteMap());
            modelBuilder.Configurations.Add(new SRoleMap());
            modelBuilder.Configurations.Add(new SRoleKMap());
            modelBuilder.Configurations.Add(new SRoleRightMap());
            modelBuilder.Configurations.Add(new SRoleViewMap());
            modelBuilder.Configurations.Add(new SspMap());
            modelBuilder.Configurations.Add(new StyleMap());
            modelBuilder.Configurations.Add(new SUserMap());
            modelBuilder.Configurations.Add(new SUserLookupMap());
            modelBuilder.Configurations.Add(new SUserRoleMap());
            modelBuilder.Configurations.Add(new TextPtMap());
            modelBuilder.Configurations.Add(new timezoneMap());
            modelBuilder.Configurations.Add(new tmp_actionsMap());
            modelBuilder.Configurations.Add(new tmp_MonitoringPolicyMap());
            modelBuilder.Configurations.Add(new tmp_rootmachMap());
            modelBuilder.Configurations.Add(new tmp_ViewHierarchyMap());
            modelBuilder.Configurations.Add(new tmp_WebAncestorGroupsMap());
            modelBuilder.Configurations.Add(new tmp_WebChildrenEventMap());
            modelBuilder.Configurations.Add(new tmp_WebChildrenJobMap());
            modelBuilder.Configurations.Add(new tmp_WebParentEventMap());
            modelBuilder.Configurations.Add(new tmp_WebParentEvent2Map());
            modelBuilder.Configurations.Add(new tmp_WebParentJobMap());
            modelBuilder.Configurations.Add(new tmp_WebParentJob2Map());
            modelBuilder.Configurations.Add(new tmpJobObjMap());
            modelBuilder.Configurations.Add(new tmpMatchingObjListMap());
            modelBuilder.Configurations.Add(new TmpObjMap());
            modelBuilder.Configurations.Add(new TmpSJIMap());
            modelBuilder.Configurations.Add(new VersionMap());
            modelBuilder.Configurations.Add(new ViewHierarchyMap());
            modelBuilder.Configurations.Add(new ViewMap());
            modelBuilder.Configurations.Add(new ViewServerObjectMap());
            modelBuilder.Configurations.Add(new VirtualJobMap());
            modelBuilder.Configurations.Add(new VirtualKMap());
            modelBuilder.Configurations.Add(new WebRunningJobForViewMap());
            modelBuilder.Configurations.Add(new ObjectPropMap());
            modelBuilder.Configurations.Add(new PortalMasterEventSummaryMap());
            modelBuilder.Configurations.Add(new PortalSeverityEventSummaryMap());
            modelBuilder.Configurations.Add(new VDailyAverageDataMap());
            modelBuilder.Configurations.Add(new vDataMap());
            modelBuilder.Configurations.Add(new vData2Map());
            modelBuilder.Configurations.Add(new vDataHeaderMap());
            modelBuilder.Configurations.Add(new vDataHeaderXMLMap());
            modelBuilder.Configurations.Add(new vEventMap());
            modelBuilder.Configurations.Add(new VHourlyAverageDataMap());
            modelBuilder.Configurations.Add(new VMonthlyAverageDataMap());
            modelBuilder.Configurations.Add(new vtimezoneMap());
            modelBuilder.Configurations.Add(new vViewServerMap());
            modelBuilder.Configurations.Add(new vwVirtualKSReconciledMap());
        }
    }
}
