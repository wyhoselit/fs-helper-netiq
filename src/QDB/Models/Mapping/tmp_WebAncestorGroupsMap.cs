using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class tmp_WebAncestorGroupsMap : EntityTypeConfiguration<tmp_WebAncestorGroups>
    {
        public tmp_WebAncestorGroupsMap()
        {
            // Primary Key
            this.HasKey(t => new { t.ObjID, t.ModificationTime, t.AncestorID });

            // Properties
            this.Property(t => t.ObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.ModificationTime)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("tmp_WebAncestorGroups");
            this.Property(t => t.ObjID).HasColumnName("ObjID");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
            this.Property(t => t.AncestorID).HasColumnName("AncestorID");
        }
    }
}
