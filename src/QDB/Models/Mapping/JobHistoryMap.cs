using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class JobHistoryMap : EntityTypeConfiguration<JobHistory>
    {
        public JobHistoryMap()
        {
            // Primary Key
            this.HasKey(t => t.JHID);

            // Properties
            this.Property(t => t.KSName)
                .HasMaxLength(256);

            this.Property(t => t.Operation)
                .HasMaxLength(40);

            this.Property(t => t.UserID)
                .IsRequired()
                .HasMaxLength(85);

            this.Property(t => t.BuildID)
                .HasMaxLength(20);

            this.Property(t => t.MachineName)
                .HasMaxLength(128);

            this.Property(t => t.ReservedVarchar)
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("JobHistory");
            this.Property(t => t.JHID).HasColumnName("JHID");
            this.Property(t => t.JobID).HasColumnName("JobID");
            this.Property(t => t.KSName).HasColumnName("KSName");
            this.Property(t => t.Status).HasColumnName("Status");
            this.Property(t => t.LogTime).HasColumnName("LogTime");
            this.Property(t => t.Operation).HasColumnName("Operation");
            this.Property(t => t.UserID).HasColumnName("UserID");
            this.Property(t => t.VersID).HasColumnName("VersID");
            this.Property(t => t.BuildID).HasColumnName("BuildID");
            this.Property(t => t.SourceID).HasColumnName("SourceID");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
            this.Property(t => t.MachineName).HasColumnName("MachineName");
            this.Property(t => t.ReservedInteger1).HasColumnName("ReservedInteger1");
            this.Property(t => t.ReservedVarchar).HasColumnName("ReservedVarchar");
        }
    }
}
