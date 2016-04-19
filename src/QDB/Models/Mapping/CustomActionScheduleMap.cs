using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class CustomActionScheduleMap : EntityTypeConfiguration<CustomActionSchedule>
    {
        public CustomActionScheduleMap()
        {
            // Primary Key
            this.HasKey(t => new { t.id, t.name });

            // Properties
            this.Property(t => t.id)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.name)
                .IsRequired()
                .HasMaxLength(128);

            // Table & Column Mappings
            this.ToTable("CustomActionSchedule");
            this.Property(t => t.id).HasColumnName("id");
            this.Property(t => t.name).HasColumnName("name");
            this.Property(t => t.val0).HasColumnName("val0");
            this.Property(t => t.val1).HasColumnName("val1");
            this.Property(t => t.val2).HasColumnName("val2");
            this.Property(t => t.val3).HasColumnName("val3");
            this.Property(t => t.val4).HasColumnName("val4");
            this.Property(t => t.val5).HasColumnName("val5");
            this.Property(t => t.val6).HasColumnName("val6");
        }
    }
}
