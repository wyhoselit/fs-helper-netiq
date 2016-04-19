using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class QDW_Map_TypeObjectAppMap : EntityTypeConfiguration<QDW_Map_TypeObjectApp>
    {
        public QDW_Map_TypeObjectAppMap()
        {
            // Primary Key
            this.HasKey(t => new { t.ParentTypeName, t.TypeName });

            // Properties
            this.Property(t => t.ParentTypeName)
                .IsRequired()
                .HasMaxLength(255);

            this.Property(t => t.TypeName)
                .IsRequired()
                .HasMaxLength(255);

            this.Property(t => t.ApplicationLevel)
                .HasMaxLength(255);

            this.Property(t => t.LeafLevel)
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("QDW_Map_TypeObjectApp");
            this.Property(t => t.ParentTypeName).HasColumnName("ParentTypeName");
            this.Property(t => t.TypeName).HasColumnName("TypeName");
            this.Property(t => t.ApplicationLevel).HasColumnName("ApplicationLevel");
            this.Property(t => t.LeafLevel).HasColumnName("LeafLevel");
        }
    }
}
