using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class TmpObjMap : EntityTypeConfiguration<TmpObj>
    {
        public TmpObjMap()
        {
            // Primary Key
            this.HasKey(t => new { t.objid, t.lev, t.spid });

            // Properties
            this.Property(t => t.objid)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.lev)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.spid)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("TmpObjS");
            this.Property(t => t.objid).HasColumnName("objid");
            this.Property(t => t.lev).HasColumnName("lev");
            this.Property(t => t.spid).HasColumnName("spid");
            this.Property(t => t.srvobjid).HasColumnName("srvobjid");
        }
    }
}
