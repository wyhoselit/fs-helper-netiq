using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class VirtualKMap : EntityTypeConfiguration<VirtualK>
    {
        public VirtualKMap()
        {
            // Primary Key
            this.HasKey(t => t.VirtualKSID);

            // Properties
            this.Property(t => t.Name)
                .IsRequired()
                .HasMaxLength(256);

            this.Property(t => t.CreateUserID)
                .IsRequired()
                .HasMaxLength(85);

            this.Property(t => t.Comment)
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("VirtualKS");
            this.Property(t => t.VirtualKSID).HasColumnName("VirtualKSID");
            this.Property(t => t.Name).HasColumnName("Name");
            this.Property(t => t.ParentVKSID).HasColumnName("ParentVKSID");
            this.Property(t => t.VersID).HasColumnName("VersID");
            this.Property(t => t.LangID).HasColumnName("LangID");
            this.Property(t => t.Status).HasColumnName("Status");
            this.Property(t => t.Platform).HasColumnName("Platform");
            this.Property(t => t.CreateTime).HasColumnName("CreateTime");
            this.Property(t => t.CreateUserID).HasColumnName("CreateUserID");
            this.Property(t => t.Comment).HasColumnName("Comment");
            this.Property(t => t.IconID).HasColumnName("IconID");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
            this.Property(t => t.IsKSBAG).HasColumnName("IsKSBAG");
            this.Property(t => t.IsKSBAGMEMBER).HasColumnName("IsKSBAGMEMBER");
        }
    }
}
