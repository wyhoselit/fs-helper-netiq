using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class VersionMap : EntityTypeConfiguration<Version>
    {
        public VersionMap()
        {
            // Primary Key
            this.HasKey(t => new { t.MachineName, t.Component });

            // Properties
            this.Property(t => t.MachineName)
                .IsRequired()
                .HasMaxLength(128);

            this.Property(t => t.Component)
                .IsRequired()
                .HasMaxLength(20);

            this.Property(t => t.Version1)
                .IsRequired()
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("Version");
            this.Property(t => t.MachineName).HasColumnName("MachineName");
            this.Property(t => t.Component).HasColumnName("Component");
            this.Property(t => t.Version1).HasColumnName("Version");
        }
    }
}
