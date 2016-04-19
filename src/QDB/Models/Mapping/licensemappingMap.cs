using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class licensemappingMap : EntityTypeConfiguration<licensemapping>
    {
        public licensemappingMap()
        {
            // Primary Key
            this.HasKey(t => t.id);

            // Properties
            this.Property(t => t.id)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.String1)
                .HasMaxLength(128);

            this.Property(t => t.String2)
                .HasMaxLength(128);

            this.Property(t => t.String3)
                .HasMaxLength(128);

            this.Property(t => t.String4)
                .HasMaxLength(128);

            this.Property(t => t.String5)
                .HasMaxLength(128);

            this.Property(t => t.String6)
                .HasMaxLength(128);

            this.Property(t => t.String7)
                .HasMaxLength(128);

            this.Property(t => t.String8)
                .HasMaxLength(128);

            // Table & Column Mappings
            this.ToTable("licensemapping");
            this.Property(t => t.id).HasColumnName("id");
            this.Property(t => t.String1).HasColumnName("String1");
            this.Property(t => t.String2).HasColumnName("String2");
            this.Property(t => t.String3).HasColumnName("String3");
            this.Property(t => t.String4).HasColumnName("String4");
            this.Property(t => t.String5).HasColumnName("String5");
            this.Property(t => t.String6).HasColumnName("String6");
            this.Property(t => t.String7).HasColumnName("String7");
            this.Property(t => t.String8).HasColumnName("String8");
        }
    }
}
