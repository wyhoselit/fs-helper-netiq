using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class JobMap : EntityTypeConfiguration<Job>
    {
        public JobMap()
        {
            // Primary Key
            this.HasKey(t => t.JobID);

            // Properties
            this.Property(t => t.KSName)
                .IsRequired()
                .HasMaxLength(256);

            this.Property(t => t.SubmitUserID)
                .HasMaxLength(85);

            this.Property(t => t.StopUserID)
                .HasMaxLength(85);

            this.Property(t => t.PauseUserID)
                .HasMaxLength(85);

            this.Property(t => t.RestartUserID)
                .HasMaxLength(85);

            this.Property(t => t.BuildID)
                .HasMaxLength(20);

            this.Property(t => t.ReservedVarchar1)
                .HasMaxLength(255);

            this.Property(t => t.DisplayAs)
                .HasMaxLength(256);

            // Table & Column Mappings
            this.ToTable("Job");
            this.Property(t => t.JobID).HasColumnName("JobID");
            this.Property(t => t.KSName).HasColumnName("KSName");
            this.Property(t => t.ParentJobID).HasColumnName("ParentJobID");
            this.Property(t => t.VirtualJobID).HasColumnName("VirtualJobID");
            this.Property(t => t.VersID).HasColumnName("VersID");
            this.Property(t => t.LangID).HasColumnName("LangID");
            this.Property(t => t.OrigViewID).HasColumnName("OrigViewID");
            this.Property(t => t.Status).HasColumnName("Status");
            this.Property(t => t.MachineObjID).HasColumnName("MachineObjID");
            this.Property(t => t.DropKPObjID).HasColumnName("DropKPObjID");
            this.Property(t => t.SubmitUserID).HasColumnName("SubmitUserID");
            this.Property(t => t.SubmitTime).HasColumnName("SubmitTime");
            this.Property(t => t.StopUserID).HasColumnName("StopUserID");
            this.Property(t => t.StopTime).HasColumnName("StopTime");
            this.Property(t => t.PauseUserID).HasColumnName("PauseUserID");
            this.Property(t => t.PauseTime).HasColumnName("PauseTime");
            this.Property(t => t.RestartUserID).HasColumnName("RestartUserID");
            this.Property(t => t.RestartTime).HasColumnName("RestartTime");
            this.Property(t => t.MCPauseTime).HasColumnName("MCPauseTime");
            this.Property(t => t.LastRunTime).HasColumnName("LastRunTime");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
            this.Property(t => t.ChildCount).HasColumnName("ChildCount");
            this.Property(t => t.ChildRunningCount).HasColumnName("ChildRunningCount");
            this.Property(t => t.ChildOpenCount).HasColumnName("ChildOpenCount");
            this.Property(t => t.ChildStopCount).HasColumnName("ChildStopCount");
            this.Property(t => t.ChildErrorCount).HasColumnName("ChildErrorCount");
            this.Property(t => t.IconID).HasColumnName("IconID");
            this.Property(t => t.SourceID).HasColumnName("SourceID");
            this.Property(t => t.BuildID).HasColumnName("BuildID");
            this.Property(t => t.PropID).HasColumnName("PropID");
            this.Property(t => t.QDW_Flag).HasColumnName("QDW_Flag");
            this.Property(t => t.ReservedInteger1).HasColumnName("ReservedInteger1");
            this.Property(t => t.ReservedInteger2).HasColumnName("ReservedInteger2");
            this.Property(t => t.ReservedVarchar1).HasColumnName("ReservedVarchar1");
            this.Property(t => t.MasterJobID).HasColumnName("MasterJobID");
            this.Property(t => t.NodeID).HasColumnName("NodeID");
            this.Property(t => t.DisplayAs).HasColumnName("DisplayAs");

            // Relationships
            this.HasOptional(t => t.Prop)
                .WithMany(t => t.Jobs)
                .HasForeignKey(d => d.PropID);

        }
    }
}
