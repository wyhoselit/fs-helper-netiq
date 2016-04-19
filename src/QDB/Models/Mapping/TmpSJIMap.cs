using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class TmpSJIMap : EntityTypeConfiguration<TmpSJI>
    {
        public TmpSJIMap()
        {
            // Primary Key
            this.HasKey(t => t.spid);

            // Properties
            this.Property(t => t.spid)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("TmpSJI");
            this.Property(t => t.spid).HasColumnName("spid");
            this.Property(t => t.kpp).HasColumnName("kpp");
        }
    }
}
