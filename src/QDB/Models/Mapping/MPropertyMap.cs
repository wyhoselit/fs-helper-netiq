using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class MPropertyMap : EntityTypeConfiguration<MProperty>
    {
        public MPropertyMap()
        {
            // Primary Key
            this.HasKey(t => t.PropID);

            // Properties
            this.Property(t => t.PropUName)
                .IsRequired()
                .HasMaxLength(40);

            this.Property(t => t.PropName)
                .IsRequired()
                .HasMaxLength(40);

            this.Property(t => t.PropDesc)
                .HasMaxLength(200);

            this.Property(t => t.PropValidation)
                .HasMaxLength(2500);

            this.Property(t => t.RowStamp)
                .IsRequired()
                .IsFixedLength()
                .HasMaxLength(8)
                .IsRowVersion();

            this.Property(t => t.Reserved2)
                .HasMaxLength(300);

            // Table & Column Mappings
            this.ToTable("MProperty");
            this.Property(t => t.PropID).HasColumnName("PropID");
            this.Property(t => t.PropUName).HasColumnName("PropUName");
            this.Property(t => t.PropName).HasColumnName("PropName");
            this.Property(t => t.PropDesc).HasColumnName("PropDesc");
            this.Property(t => t.PropEntityType).HasColumnName("PropEntityType");
            this.Property(t => t.PropValueType).HasColumnName("PropValueType");
            this.Property(t => t.Status).HasColumnName("Status");
            this.Property(t => t.PropValidation).HasColumnName("PropValidation");
            this.Property(t => t.ModTime).HasColumnName("ModTime");
            this.Property(t => t.RowStamp).HasColumnName("RowStamp");
            this.Property(t => t.Reserved1).HasColumnName("Reserved1");
            this.Property(t => t.Reserved2).HasColumnName("Reserved2");

            // Relationships
            this.HasRequired(t => t.MPropertyEntityType)
                .WithMany(t => t.MProperties)
                .HasForeignKey(d => d.PropEntityType);
            this.HasRequired(t => t.MPropertyValueType)
                .WithMany(t => t.MProperties)
                .HasForeignKey(d => d.PropValueType);

        }
    }
}
