using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class licensesqlMap : EntityTypeConfiguration<licensesql>
    {
        public licensesqlMap()
        {
            // Primary Key
            this.HasKey(t => new { t.viewname, t.sql });

            // Properties
            this.Property(t => t.viewname)
                .IsRequired()
                .HasMaxLength(20);

            this.Property(t => t.sql)
                .IsRequired()
                .HasMaxLength(1000);

            // Table & Column Mappings
            this.ToTable("licensesql");
            this.Property(t => t.viewname).HasColumnName("viewname");
            this.Property(t => t.sql).HasColumnName("sql");
        }
    }
}
