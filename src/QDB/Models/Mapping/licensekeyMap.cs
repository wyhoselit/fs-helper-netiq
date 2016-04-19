using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class licensekeyMap : EntityTypeConfiguration<licensekey>
    {
        public licensekeyMap()
        {
            // Primary Key
            this.HasKey(t => t.lid);

            // Properties
            this.Property(t => t.lickey)
                .IsRequired()
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("licensekey");
            this.Property(t => t.lid).HasColumnName("lid");
            this.Property(t => t.lickey).HasColumnName("lickey");
            this.Property(t => t.submittime).HasColumnName("submittime");
            this.Property(t => t.status).HasColumnName("status");
        }
    }
}
