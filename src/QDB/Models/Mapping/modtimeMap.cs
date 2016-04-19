using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class modtimeMap : EntityTypeConfiguration<modtime>
    {
        public modtimeMap()
        {
            // Primary Key
            this.HasKey(t => t.tabid);

            // Properties
            this.Property(t => t.tabid)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("modtime");
            this.Property(t => t.tabid).HasColumnName("tabid");
            this.Property(t => t.ins_upt).HasColumnName("ins_upt");
            this.Property(t => t.del).HasColumnName("del");
            this.Property(t => t.id).HasColumnName("id");
        }
    }
}
