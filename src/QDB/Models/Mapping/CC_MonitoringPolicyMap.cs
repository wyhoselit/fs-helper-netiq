using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class CC_MonitoringPolicyMap : EntityTypeConfiguration<CC_MonitoringPolicy>
    {
        public CC_MonitoringPolicyMap()
        {
            // Primary Key
            this.HasKey(t => new { t.CCMPID, t.LocalMGID, t.IsDeleted });

            // Properties
            this.Property(t => t.CCMPID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.Identity);

            this.Property(t => t.LocalMGID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.KSGName)
                .HasMaxLength(256);

            this.Property(t => t.IsDeleted)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.ReservedVarchar1)
                .HasMaxLength(50);

            // Table & Column Mappings
            this.ToTable("CC_MonitoringPolicy");
            this.Property(t => t.CCMPID).HasColumnName("CCMPID");
            this.Property(t => t.LocalMGID).HasColumnName("LocalMGID");
            this.Property(t => t.KSGName).HasColumnName("KSGName");
            this.Property(t => t.IsDeleted).HasColumnName("IsDeleted");
            this.Property(t => t.NumberOfRetry).HasColumnName("NumberOfRetry");
            this.Property(t => t.KeepExistingJob).HasColumnName("KeepExistingJob");
            this.Property(t => t.KSGChecksum).HasColumnName("KSGChecksum");
            this.Property(t => t.ReservedInteger1).HasColumnName("ReservedInteger1");
            this.Property(t => t.ReservedVarchar1).HasColumnName("ReservedVarchar1");

            // Relationships
            this.HasRequired(t => t.CC_ManagementGroup)
                .WithMany(t => t.CC_MonitoringPolicy)
                .HasForeignKey(d => d.LocalMGID);

        }
    }
}
