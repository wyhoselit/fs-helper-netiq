using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class licensesumMap : EntityTypeConfiguration<licensesum>
    {
        public licensesumMap()
        {
            // Primary Key
            this.HasKey(t => t.id);

            // Properties
            this.Property(t => t.id)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.viewname)
                .HasMaxLength(20);

            this.Property(t => t.displayname)
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("licensesum");
            this.Property(t => t.id).HasColumnName("id");
            this.Property(t => t.qty).HasColumnName("qty");
            this.Property(t => t.expiration).HasColumnName("expiration");
            this.Property(t => t.viewname).HasColumnName("viewname");
            this.Property(t => t.displayname).HasColumnName("displayname");
            this.Property(t => t.status).HasColumnName("status");
        }
    }
}
