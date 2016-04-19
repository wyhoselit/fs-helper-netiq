using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class VirtualJobMap : EntityTypeConfiguration<VirtualJob>
    {
        public VirtualJobMap()
        {
            // Primary Key
            this.HasKey(t => t.VirtualJobID);

            // Properties
            this.Property(t => t.Name)
                .IsRequired()
                .HasMaxLength(256);

            this.Property(t => t.CreateUserID)
                .IsRequired()
                .HasMaxLength(85);

            // Table & Column Mappings
            this.ToTable("VirtualJob");
            this.Property(t => t.VirtualJobID).HasColumnName("VirtualJobID");
            this.Property(t => t.Name).HasColumnName("Name");
            this.Property(t => t.Status).HasColumnName("Status");
            this.Property(t => t.ObjectGroupID).HasColumnName("ObjectGroupID");
            this.Property(t => t.CreateUserID).HasColumnName("CreateUserID");
            this.Property(t => t.CreationTime).HasColumnName("CreationTime");
            this.Property(t => t.VirtualJobXMLPt).HasColumnName("VirtualJobXMLPt");
            this.Property(t => t.VirtualKSID).HasColumnName("VirtualKSID");
            this.Property(t => t.MonitoringPolicyID).HasColumnName("MonitoringPolicyID");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
        }
    }
}
