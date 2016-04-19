using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class vtimezoneMap : EntityTypeConfiguration<vtimezone>
    {
        public vtimezoneMap()
        {
            // Primary Key
            this.HasKey(t => new { t.id, t.objid, t.time, t.bias, t.activebias, t.mt });

            // Properties
            this.Property(t => t.id)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.objid)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.time)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.bias)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.activebias)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.mt)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("vtimezone");
            this.Property(t => t.id).HasColumnName("id");
            this.Property(t => t.objid).HasColumnName("objid");
            this.Property(t => t.time).HasColumnName("time");
            this.Property(t => t.bias).HasColumnName("bias");
            this.Property(t => t.activebias).HasColumnName("activebias");
            this.Property(t => t.mt).HasColumnName("mt");
        }
    }
}
