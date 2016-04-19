using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class rpObjectDispNameMap : EntityTypeConfiguration<rpObjectDispName>
    {
        public rpObjectDispNameMap()
        {
            // Primary Key
            this.HasKey(t => new { t.ObjTypeQDBName, t.ObjTypeDisplayName, t.ComponentName });

            // Properties
            this.Property(t => t.ObjTypeQDBName)
                .IsRequired()
                .HasMaxLength(40);

            this.Property(t => t.ObjTypeDisplayName)
                .IsRequired()
                .HasMaxLength(40);

            this.Property(t => t.ComponentName)
                .IsRequired()
                .HasMaxLength(128);

            // Table & Column Mappings
            this.ToTable("rpObjectDispName");
            this.Property(t => t.ObjTypeQDBName).HasColumnName("ObjTypeQDBName");
            this.Property(t => t.ObjTypeDisplayName).HasColumnName("ObjTypeDisplayName");
            this.Property(t => t.ComponentName).HasColumnName("ComponentName");
        }
    }
}
