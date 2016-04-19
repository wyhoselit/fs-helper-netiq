using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class CC_MPCCMPMappingMap : EntityTypeConfiguration<CC_MPCCMPMapping>
    {
        public CC_MPCCMPMappingMap()
        {
            // Primary Key
            this.HasKey(t => new { t.CCMPID, t.MemberID, t.MonitoringPolicyID });

            // Properties
            this.Property(t => t.CCMPID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.MemberID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.MonitoringPolicyID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.ReservedVarchar1)
                .HasMaxLength(50);

            // Table & Column Mappings
            this.ToTable("CC_MPCCMPMapping");
            this.Property(t => t.CCMPID).HasColumnName("CCMPID");
            this.Property(t => t.MemberID).HasColumnName("MemberID");
            this.Property(t => t.MonitoringPolicyID).HasColumnName("MonitoringPolicyID");
            this.Property(t => t.ReservedInteger1).HasColumnName("ReservedInteger1");
            this.Property(t => t.ReservedVarchar1).HasColumnName("ReservedVarchar1");

            // Relationships
            this.HasRequired(t => t.MonitoringPolicy)
                .WithMany(t => t.CC_MPCCMPMapping)
                .HasForeignKey(d => d.MonitoringPolicyID);

        }
    }
}
