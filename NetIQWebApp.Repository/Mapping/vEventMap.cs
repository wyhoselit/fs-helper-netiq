using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;
using NetIQWebAPP.Models;
using System.ComponentModel.DataAnnotations.Schema;

namespace NetIQWebAPP.Repository.Mapping
{
    public class vEventMap : EntityTypeConfiguration<vEvent>
    {
        public vEventMap()
        {
            // Primary Key
            this.HasKey(t => new { t.EventID, t.Status, t.SeverityOrder, t.MachineName, t.MachineObjID, t.RawStatus, t.RawSeverity, t.Occurrence, t.RootSrvObjID, t.ModificationTime, t.LastOccurTime, t.FirstOccurTime });

            // Properties
            this.Property(t => t.EventID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.ModKSName)
                .HasMaxLength(128);

            this.Property(t => t.Status)
                .IsRequired()
                .HasMaxLength(12);

            this.Property(t => t.Severity)
                .HasMaxLength(20);

            this.Property(t => t.SeverityOrder)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.MachineName)
                .IsRequired()
                .HasMaxLength(128);

            this.Property(t => t.ServerName)
                .HasMaxLength(128);

            this.Property(t => t.ObjectName)
                .HasMaxLength(128);

            this.Property(t => t.ShortEventMessage)
                .HasMaxLength(255);

            this.Property(t => t.Comment)
                .HasMaxLength(255);

            this.Property(t => t.UserAcknowledged)
                .HasMaxLength(255);

            this.Property(t => t.RawKSName)
                .HasMaxLength(256);

            this.Property(t => t.MachineObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.RawStatus)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.RawSeverity)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.Occurrence)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.RootSrvObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.ModificationTime)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.LastOccurTime)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.FirstOccurTime)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.TypeObjName)
                .HasMaxLength(169);

            this.Property(t => t.AckUserID)
                .HasMaxLength(85);

            // Table & Column Mappings
            this.ToTable("vEvent");
            this.Property(t => t.EventID).HasColumnName("EventID");
            this.Property(t => t.ParentEventID).HasColumnName("ParentEventID");
            this.Property(t => t.JobID).HasColumnName("JobID");
            this.Property(t => t.ModKSName).HasColumnName("ModKSName");
            this.Property(t => t.Status).HasColumnName("Status");
            this.Property(t => t.Severity).HasColumnName("Severity");
            this.Property(t => t.SeverityOrder).HasColumnName("SeverityOrder");
            this.Property(t => t.MachineName).HasColumnName("MachineName");
            this.Property(t => t.ServerName).HasColumnName("ServerName");
            this.Property(t => t.ObjectName).HasColumnName("ObjectName");
            this.Property(t => t.LastOccurrenceTime).HasColumnName("LastOccurrenceTime");
            this.Property(t => t.FirstOccurrenceTime).HasColumnName("FirstOccurrenceTime");
            this.Property(t => t.LastUTCTime).HasColumnName("LastUTCTime");
            this.Property(t => t.FirstUTCTime).HasColumnName("FirstUTCTime");
            this.Property(t => t.LastOccurrenceSec).HasColumnName("LastOccurrenceSec");
            this.Property(t => t.FirstOccurrenceSec).HasColumnName("FirstOccurrenceSec");
            this.Property(t => t.ShortEventMessage).HasColumnName("ShortEventMessage");
            this.Property(t => t.LongEventMessage).HasColumnName("LongEventMessage");
            this.Property(t => t.Comment).HasColumnName("Comment");
            this.Property(t => t.AcknowledgeTime).HasColumnName("AcknowledgeTime");
            this.Property(t => t.UserAcknowledged).HasColumnName("UserAcknowledged");
            this.Property(t => t.RawKSName).HasColumnName("RawKSName");
            this.Property(t => t.MachineObjID).HasColumnName("MachineObjID");
            this.Property(t => t.RawStatus).HasColumnName("RawStatus");
            this.Property(t => t.ObjID).HasColumnName("ObjID");
            this.Property(t => t.RawSeverity).HasColumnName("RawSeverity");
            this.Property(t => t.ChildComment).HasColumnName("ChildComment");
            this.Property(t => t.Occurrence).HasColumnName("Occurrence");
            this.Property(t => t.RootSrvObjID).HasColumnName("RootSrvObjID");
            this.Property(t => t.IconID).HasColumnName("IconID");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
            this.Property(t => t.QDW_Flag).HasColumnName("QDW_Flag");
            this.Property(t => t.LastOccurTime).HasColumnName("LastOccurTime");
            this.Property(t => t.DropKPObjID).HasColumnName("DropKPObjID");
            this.Property(t => t.FirstOccurTime).HasColumnName("FirstOccurTime");
            this.Property(t => t.TypeObjName).HasColumnName("TypeObjName");
            this.Property(t => t.AckTime).HasColumnName("AckTime");
            this.Property(t => t.AckUserID).HasColumnName("AckUserID");
        }
    }
}