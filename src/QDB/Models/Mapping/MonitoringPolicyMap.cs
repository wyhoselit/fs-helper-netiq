using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class MonitoringPolicyMap : EntityTypeConfiguration<MonitoringPolicy>
    {
        public MonitoringPolicyMap()
        {
            // Primary Key
            this.HasKey(t => t.MonitoringPolicyID);

            // Properties
            this.Property(t => t.CreateUserID)
                .IsRequired()
                .HasMaxLength(85);

            // Table & Column Mappings
            this.ToTable("MonitoringPolicy");
            this.Property(t => t.MonitoringPolicyID).HasColumnName("MonitoringPolicyID");
            this.Property(t => t.ViewID).HasColumnName("ViewID");
            this.Property(t => t.ObjID).HasColumnName("ObjID");
            this.Property(t => t.VirtualKSID).HasColumnName("VirtualKSID");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
            this.Property(t => t.VHModificationTime).HasColumnName("VHModificationTime");
            this.Property(t => t.KSModificationTime).HasColumnName("KSModificationTime");
            this.Property(t => t.NumberOfRetry).HasColumnName("NumberOfRetry");
            this.Property(t => t.CreateUserID).HasColumnName("CreateUserID");
        }
    }
}
