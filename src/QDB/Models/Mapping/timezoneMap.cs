using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class timezoneMap : EntityTypeConfiguration<timezone>
    {
        public timezoneMap()
        {
            // Primary Key
            this.HasKey(t => t.id);

            // Properties
            // Table & Column Mappings
            this.ToTable("timezone");
            this.Property(t => t.id).HasColumnName("id");
            this.Property(t => t.objid).HasColumnName("objid");
            this.Property(t => t.time).HasColumnName("time");
            this.Property(t => t.bias).HasColumnName("bias");
            this.Property(t => t.activebias).HasColumnName("activebias");
            this.Property(t => t.mt).HasColumnName("mt");

            // Relationships
            this.HasRequired(t => t.Object)
                .WithMany(t => t.timezones)
                .HasForeignKey(d => d.objid);

        }
    }
}
